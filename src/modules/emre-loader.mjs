"use strict";

// EmRE read loader: assembles one employee record (all viewer tabs) and
// employee search from the imported DBHOST data. Pure queries over the
// NABU pool handle passed in by the controller; no writes.

const MONTHS = ['January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'];

function isoDate(v) {
    if (!v) return '';
    const d = v instanceof Date ? v : new Date(v);
    if (Number.isNaN(d.getTime())) return String(v).slice(0, 10);
    const p = (n) => String(n).padStart(2, '0');
    return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())}`;
}

function fmtLong(v) {
    const s = isoDate(v);
    if (!s) return '';
    const [y, m, d] = s.split('-').map(Number);
    return `${MONTHS[m - 1]} ${d}, ${y}`;
}

function fmtShort(v) {
    const s = isoDate(v);
    if (!s) return '';
    const [y, m, d] = s.split('-');
    return `${m}/${d}/${y}`;
}

function fmtYear(v) {
    const s = isoDate(v);
    return s ? s.slice(0, 4) : '';
}

function trimNum(v) {
    if (v === null || v === undefined || v === '') return '';
    const n = Number(v);
    return Number.isNaN(n) ? String(v) : String(n);
}

function money(v) {
    if (v === null || v === undefined || v === '') return '';
    const n = Number(v);
    return Number.isNaN(n) ? String(v) : `₱ ${n.toLocaleString('en-PH', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;
}

const BLOOD = { 0: 'Unknown/Not specified', 1: 'A+', 2: 'B+', 3: 'AB+', 4: 'O+', 5: 'A-', 6: 'B-', 7: 'AB-', 8: 'O-' };
const SEX = { 0: 'Not specified', 1: 'Male', 2: 'Female' };
const CIVIL = { 0: 'Not specified', 1: 'Single', 2: 'Married', 3: 'Divorced', 4: 'Widow/Widower' };

async function q(db, sql, params = []) {
    const [rows] = await db.query(sql, params);
    return rows || [];
}

/** Load the full viewer record for one employee; null when empno unknown. */
export async function loadEmployeeRecord(db, empno) {
    if (!db || !empno) return null;
    const [emp] = await q(db,
        `SELECT e.empno, e.personId, e.start_date, e.assumption_date,
                e.last_promotion_date, e.last_step_increment_date, e.in_regular_payroll,
                p.given_name, p.middle_name, p.family_name, p.spouse_name, p.ext_name,
                p.birthday, p.birthplace, p.age, p.present_addressId, p.permanent_addressId,
                p.sex, p.civil_status, p.height, p.weight, p.blood_type
           FROM Employee e JOIN Person p ON p.personId = e.personId
          WHERE e.empno = ?`, [empno]);
    if (!emp) return null;

    const incumbencies = await q(db,
        `SELECT i.incumbencyId, i.plantilla_item_number, i.positionId, i.designationId,
                i.org_unit_name,
                i.employment_status, i.salaryId, i.hr_action, i.start_date, i.end_date,
                i.mode_of_separation, i.remarks,
                pos.position_title AS position_title,
                tplPos.position_title AS plantilla_position_title,
                dpos.position_title AS designation_title,
                (SELECT w.position_title FROM Work_Experience w
                   JOIN Employee e2 ON e2.personId = w.personId
                  WHERE e2.empno = i.empno AND w.start_date = i.start_date
                  ORDER BY w.work_expId LIMIT 1) AS work_title,
                sal.grade, sal.step, sal.amount, ss.salary_tag,
                es.name AS employment_status_name,
                ha.name AS hr_action_name, ms.name AS separation_name,
                org1.org_name AS org_name, org1.org_type AS org_type, sch1.implementing_unit AS org_iu,
                org2.org_name AS subunit_name,
                org3.org_name AS pos_org_name, org3.org_type AS pos_org_type, sch2.implementing_unit AS pos_org_iu,
                pl.orgId AS plantilla_org_id, pos.orgId AS pos_org_id
           FROM Incumbency i
           LEFT JOIN Plantilla_Item pl ON pl.plantilla_item_number = i.plantilla_item_number
           LEFT JOIN Position tplPos ON tplPos.positionId = pl.position_templateId
           LEFT JOIN Position pos ON pos.positionId = COALESCE(i.positionId, pl.position_templateId)
           LEFT JOIN Designation dsg ON dsg.designationId = i.designationId
           LEFT JOIN Position dpos ON dpos.positionId = dsg.position_templateId
           LEFT JOIN Organization org1 ON org1.orgId = pl.orgId
           LEFT JOIN Organization org2 ON org2.orgId = pl.org_subunitId
           LEFT JOIN Organization org3 ON org3.orgId = pos.orgId
           LEFT JOIN School sch1 ON sch1.orgId = pl.orgId
           LEFT JOIN School sch2 ON sch2.orgId = pos.orgId
           LEFT JOIN Salary sal ON sal.salaryId = i.salaryId
           LEFT JOIN Salary_Schedule ss ON ss.salary_scheduleId = sal.salary_scheduleId
           LEFT JOIN ENUM_Emp_Status es ON es.employment_status = i.employment_status
           LEFT JOIN ENUM_HR_Action ha ON ha.hr_action = i.hr_action
           LEFT JOIN ENUM_HR_Action ms ON ms.hr_action = i.mode_of_separation
          WHERE i.empno = ?
          ORDER BY i.start_date ASC, i.incumbencyId ASC`, [empno]);

    // Station = overseeing implementing unit: IU school -> itself; non-IU
    // school or division sub-unit -> SDO main office; DepEd/Region/external
    // -> itself. Plantilla-less historical rows use org_unit_name.
    const [sdoRow] = await q(db, 'SELECT org_name FROM Organization WHERE orgId = 3 LIMIT 1');
    const sdoName = sdoRow?.org_name || 'Schools Division Office of Sto. Tomas City';
    const stationOf = (i) => {
        if (!i.plantilla_item_number && i.org_unit_name) return i.org_unit_name;
        const src = i.plantilla_item_number
            ? { id: i.plantilla_org_id, type: i.org_type, iu: i.org_iu, name: i.subunit_name || i.org_name }
            : { id: i.pos_org_id, type: i.pos_org_type, iu: i.pos_org_iu, name: i.pos_org_name };
        if (!src.name) return i.org_unit_name || '';
        if (Number(src.iu) === 1) return src.name;
        if (Number(src.type) === 4) return sdoName;
        if (src.id === 1 || src.id === 2) return src.name;
        if ([3, 4, 5, 6].includes(Number(src.id))) return sdoName;
        return src.name;
    };
    const resolved = incumbencies.map((i) => ({
        ...i,
        positionTitle: i.position_title || i.plantilla_position_title || i.designation_title || i.work_title || '',
        officeUnit: stationOf(i),
        parentOfficeUnit: i.subunit_name || i.org_name || i.org_unit_name || i.pos_org_name || '',
    }));
    const currentList = resolved.filter((i) => !i.end_date);
    const current = currentList.find((i) => i.plantilla_item_number) || currentList[0] || null;
    const latest = current || resolved[resolved.length - 1] || null;

    // Designations held via designation incumbencies (incl. current secondary rows).
    const designationRows = await q(db,
        `SELECT DISTINCT d.designationId, d.position_templateId, d.oic, d.acting,
                d.parenthetical, d.concurrent, d.supervisor,
                pos.position_title AS designation_title
           FROM Incumbency i
           JOIN Designation d ON d.designationId = i.designationId
           LEFT JOIN Position pos ON pos.positionId = d.position_templateId
          WHERE i.empno = ? ORDER BY d.designationId`, [empno]);

    // Job duties for the displayed position; TORs per designation.
    let duties = [];
    let torsByDesignation = {};
    const displayPositionId = current
        ? (current.positionId || null)
        : null;
    // Resolve the plantilla position id when the row only carries a plantilla item.
    let jobPositionId = displayPositionId;
    let jobPositionTitle = latest?.positionTitle || '';
    let jobPositionRemarks = '';
    if (latest) {
        const [pp] = await q(db, 'SELECT positionId, position_title, remarks FROM Position WHERE position_title = ? ORDER BY positionId LIMIT 1', [latest.positionTitle]);
        if (pp) { jobPositionId = pp.positionId; jobPositionTitle = pp.position_title; jobPositionRemarks = pp.remarks || ''; }
    }
    if (jobPositionId) {
        duties = (await q(db,
            `SELECT d.duty, d.ppst_indicator, kr.kra AS kra_name,
                    dom.name AS ppst_domain_name
               FROM Job_Description jd
               JOIN Duty d ON d.dutyId = jd.dutyId
               LEFT JOIN KRA_Domain kr ON kr.kraId = d.kraId
               LEFT JOIN ENUM_PPST_Indicator ind ON ind.ppst_indicator = d.ppst_indicator
               LEFT JOIN ENUM_PPST_Strand st ON st.ppst_strand = ind.ppst_strand
               LEFT JOIN ENUM_PPST_Domain dom ON dom.ppst_domain = st.ppst_domain
              WHERE jd.positionId = ? ORDER BY jd.effective_date DESC, d.dutyId`, [jobPositionId]))
            .map((d) => ({ domain: d.kra_name || d.ppst_domain_name || '', duty: d.duty }));
    }
    for (const des of designationRows) {
        torsByDesignation[des.designationId] = (await q(db,
            `SELECT d.duty FROM Term_of_Reference t JOIN Duty d ON d.dutyId = t.dutyId
              WHERE t.designationId = ? ORDER BY t.effective_date DESC, d.dutyId`, [des.designationId]))
            .map((d) => d.duty);
    }

    // Addresses (present / permanent / birthplace are Address ids on Person).
    const addrIds = [...new Set([emp.present_addressId, emp.permanent_addressId, emp.birthplace].filter(Boolean))];
    let addrById = {};
    if (addrIds.length) {
        const rows = await q(db,
            `SELECT a.addressId, a.address, l.location_name FROM Address a
              LEFT JOIN Location l ON l.locationId = a.locationId
             WHERE a.addressId IN (${addrIds.map(() => '?').join(',')})`, addrIds);
        addrById = Object.fromEntries(rows.map((r) => [r.addressId, r.address]));
    }

    const identRows = await q(db,
        `SELECT i.id, i.id_type, i.issued, i.expired, t.name AS type_name
           FROM Identification i LEFT JOIN ENUM_ID_Type t ON t.id_type = i.id_type
          WHERE i.personId = ? ORDER BY i.id_type`, [emp.personId]);
    const ident = { UMID: '', 'Pag-IBIG': '', PhilHealth: '', PhilSys: '', TIN: '' };
    const byType = { 3: 'UMID', 8: 'Pag-IBIG', 7: 'PhilHealth', 2: 'PhilSys', 6: 'TIN' };
    for (const r of identRows) {
        const k = byType[Number(r.id_type)];
        if (k) ident[k] = r.id;
    }

    const citizenshipRows = await q(db,
        `SELECT l.location_name FROM Citizenship c JOIN Location l ON l.locationId = c.countryId
          WHERE c.personId = ?`, [emp.personId]);
    const disabilityRows = await q(db,
        `SELECT t.name FROM Disability d JOIN ENUM_Disability_Type t ON t.disability_type = d.disability_type
          WHERE d.personId = ?`, [emp.personId]);

    const education = (await q(db,
        `SELECT ed.educ_level, lvl.name AS level_name, ed.program_name, ed.school_name,
                ed.start_date, ed.level_completed, yl.name AS level_completed_name,
                ed.unit_earned, ed.graduation_date, ed.remarks
           FROM Education ed
           LEFT JOIN ENUM_Educ_Level lvl ON lvl.educ_level = ed.educ_level
           LEFT JOIN ENUM_Year_Level_Completed yl ON yl.level_completed = ed.level_completed
          WHERE ed.personId = ? ORDER BY ed.start_date ASC`, [emp.personId]))
        .map((r) => ({
            level: r.level_name || '',
            school: r.school_name || '',
            program: r.program_name || '',
            from: fmtShort(r.start_date),
            to: fmtShort(r.graduation_date),
            highest: r.graduation_date ? '' : [r.level_completed_name, r.unit_earned ? `${r.unit_earned} units` : ''].filter(Boolean).join(' — '),
            yearGraduated: fmtYear(r.graduation_date),
            honors: r.remarks || '',
        }));

    const training = (await q(db,
        `SELECT t.training_title, t.start_date, t.end_date, t.duration, u.name AS unit_name,
                tt.name AS type_name, o.org_name AS provider_name, t.cpd_units_earned
           FROM Training t
           LEFT JOIN Organization o ON o.orgId = t.training_providerId
           LEFT JOIN ENUM_Training_Type tt ON tt.training_type = t.training_type
           LEFT JOIN ENUM_Time_Unit u ON u.time_unit = t.time_unit
          WHERE t.personId = ? ORDER BY t.start_date DESC`, [emp.personId]))
        .map((r) => ({
            title: r.training_title || '',
            from: fmtShort(r.start_date),
            to: fmtShort(r.end_date),
            hours: r.duration === null || r.duration === undefined ? '' : `${trimNum(r.duration)}${r.unit_name ? ` ${r.unit_name}` : ''}${r.cpd_units_earned ? ` (${trimNum(r.cpd_units_earned)} CPD units)` : ''}`,
            type: r.type_name || '',
            provider: r.provider_name || '',
        }));

    const work = (await q(db,
        `SELECT w.position_title, w.start_date, w.end_date, w.employment_status,
                es.name AS status_name, o.org_name AS employer_name, o.org_type AS employer_org_type
           FROM Work_Experience w
           LEFT JOIN Organization o ON o.orgId = w.employerId
           LEFT JOIN ENUM_Emp_Status es ON es.employment_status = w.employment_status
          WHERE w.personId = ? ORDER BY w.start_date DESC`, [emp.personId]))
        .map((r) => ({
            from: fmtShort(r.start_date),
            to: fmtShort(r.end_date),
            position: r.position_title || '',
            employer: r.employer_name || '',
            status: r.status_name || '',
            govt: r.employer_org_type === null || r.employer_org_type === undefined ? '' : (Number(r.employer_org_type) === 0 ? 'N' : 'Y'),
        }));

    const eligibility = (await q(db,
        `SELECT el.eligibility_type, t.name AS type_name, t.abbrev, el.rating,
                el.date_conferred, el.place_conferred, el.license_num, el.license_expiration, el.is_csepr
           FROM Eligibility el
           LEFT JOIN ENUM_Eligibility_Type t ON t.eligibility_type = el.eligibility_type
          WHERE el.personId = ? ORDER BY el.date_conferred DESC`, [emp.personId]))
        .map((r) => ({
            type: [r.type_name, r.abbrev && r.type_name !== r.abbrev ? `(${r.abbrev})` : ''].filter(Boolean).join(' '),
            rating: r.rating === null || r.rating === undefined ? '' : trimNum(r.rating),
            conferred: fmtShort(r.date_conferred),
            place: r.place_conferred || '',
            licenseNum: r.license_num || '',
            licenseUntil: fmtShort(r.license_expiration),
        }));

    const service = resolved.map((i) => ({
        from: fmtShort(i.start_date),
        to: fmtShort(i.end_date),
        position: i.positionTitle,
        office: i.officeUnit,
        status: i.employment_status_name || '',
        action: [i.hr_action_name, i.end_date && i.separation_name ? `Separation: ${i.separation_name}` : ''].filter(Boolean).join(' — '),
    }));

    const awards = (await q(db,
        `SELECT a.award_name, o.org_name AS sponsor_name, t.name AS type_name, a.date_awarded
           FROM Award a
           LEFT JOIN Organization o ON o.orgId = a.sponsorId
           LEFT JOIN ENUM_Award_Type t ON t.award_type = a.award_type
          WHERE a.personId = ? ORDER BY a.date_awarded DESC`, [emp.personId]))
        .map((r) => ({ name: r.award_name || '', sponsor: r.sponsor_name || '', type: r.type_name || '', date: fmtShort(r.date_awarded) }));

    const voluntary = (await q(db,
        `SELECT v.nature_of_work, v.start_date, v.end_date, v.number_of_hours,
                o.org_name AS org_name, a.address AS org_address
           FROM Voluntary_Work v
           JOIN Organization o ON o.orgId = v.orgId
           LEFT JOIN Address a ON a.addressId = o.addressId
          WHERE v.personId = ? ORDER BY v.start_date DESC`, [emp.personId]))
        .map((r) => ({
            org: [r.org_name, r.org_address].filter(Boolean).join(' — '),
            from: fmtShort(r.start_date),
            to: fmtShort(r.end_date),
            hours: trimNum(r.number_of_hours),
            nature: r.nature_of_work || '',
        }));

    const phones = await q(db, 'SELECT phone_number, phone_type FROM Phone_Number WHERE personId = ? ORDER BY phone_number', [emp.personId]);
    const emails = await q(db, 'SELECT email_address FROM Email_Address WHERE personId = ? ORDER BY email_address', [emp.personId]);

    const fullNameMiddle = [emp.given_name, emp.middle_name].filter(Boolean).join(' ');
    const displayName = emp.family_name ? `${emp.family_name}, ${fullNameMiddle}`.trim() : fullNameMiddle;
    let statusText = '';
    if (latest) {
        if (current && latest === current) {
            statusText = `${(latest.employment_status_name || '').toUpperCase()} since ${fmtLong(latest.start_date)}`;
        } else {
            statusText = `SEPARATED — ${latest.separation_name || 'separated'} effective ${fmtLong(latest.end_date)}`;
        }
    }
    const designationTitles = designationRows.map((d) => d.designation_title).filter(Boolean);

    return {
        empno: emp.empno,
        photo_fpath: null,
        summary: {
            name: displayName,
            position: latest?.positionTitle || '',
            officeUnit: latest?.parentOfficeUnit || '',
            empno: emp.empno,
            salaryGradeStep: latest && latest.grade ? `${latest.grade}-${latest.step}` : '',
            salaryAmount: latest ? money(latest.amount) : '',
            employmentStatus: statusText,
            designations: designationTitles.join(', ') || 'NONE',
        },
        job: {
            position: jobPositionTitle,
            officeUnit: latest?.parentOfficeUnit || '',
            description: jobPositionRemarks || '',
            duties,
            designation: designationRows.length ? {
                title: designationTitles.join(', '),
                officeUnit: latest?.parentOfficeUnit || '',
                concurrent: designationRows.some((d) => Number(d.concurrent) === 1) ? 'Yes' : 'No',
                description: '',
                tors: designationRows.flatMap((d) => torsByDesignation[d.designationId] || []),
            } : null,
        },
        personal: {
            familyName: emp.family_name || '',
            givenName: emp.given_name || '',
            extName: emp.ext_name || '',
            middleName: emp.middle_name || '',
            age: emp.age ?? '',
            birthday: fmtLong(emp.birthday),
            birthplace: addrById[emp.birthplace] || '',
            sex: SEX[Number(emp.sex)] || '',
            civil: CIVIL[Number(emp.civil_status)] || '',
            height: trimNum(emp.height),
            weight: trimNum(emp.weight),
            blood: BLOOD[Number(emp.blood_type)] || '',
            ident,
            spouseName: emp.spouse_name || '',
            citizenship: citizenshipRows.map((r) => r.location_name).filter(Boolean).join(', '),
            disability: disabilityRows.map((r) => r.name).filter(Boolean).join(', '),
            phones: phones.map((r) => r.phone_number),
            emails: emails.map((r) => r.email_address),
        },
        education,
        training,
        work,
        eligibility,
        service,
        awards,
        voluntary,
    };
}

/** Employee-only search with optional filters; returns { total, rows }. */
export async function searchEmployees(db, filters = {}) {
    if (!db) return { total: 0, rows: [] };
    const queryText = String(filters.q || '').trim();
    const orgId = Number(filters.orgId) || 0;
    const positionId = Number(filters.positionId) || 0;
    const status = filters.status === undefined || filters.status === null || filters.status === '' ? null : Number(filters.status);
    const limit = Math.min(Math.max(Number(filters.limit) || 25, 1), 500);
    const offset = Math.max(Number(filters.offset) || 0, 0);

    const where = [];
    const params = [];
    if (queryText) {
        where.push('(e.empno LIKE ? OR p.given_name LIKE ? OR p.middle_name LIKE ? OR p.family_name LIKE ? OR i.org_unit_name LIKE ?)');
        params.push(`%${queryText}%`, `%${queryText}%`, `%${queryText}%`, `%${queryText}%`, `%${queryText}%`);
    }
    if (orgId) { where.push('COALESCE(pl.orgId, pos.orgId) = ?'); params.push(orgId); }
    if (positionId) { where.push('COALESCE(i.positionId, pl.position_templateId) = ?'); params.push(positionId); }
    if (status !== null && !Number.isNaN(status)) { where.push('i.employment_status = ?'); params.push(status); }
    const whereSql = where.length ? `WHERE ${where.join(' AND ')}` : '';

    const baseFrom = `FROM Employee e
        JOIN Person p ON p.personId = e.personId
        LEFT JOIN Incumbency i ON i.incumbencyId = (
            SELECT incumbencyId FROM Incumbency
             WHERE empno = e.empno AND end_date IS NULL
             ORDER BY (plantilla_item_number IS NOT NULL) DESC, start_date DESC LIMIT 1)
        LEFT JOIN Plantilla_Item pl ON pl.plantilla_item_number = i.plantilla_item_number
        LEFT JOIN Position pos ON pos.positionId = COALESCE(i.positionId, pl.position_templateId)
        LEFT JOIN Organization org ON org.orgId = COALESCE(pl.org_subunitId, pl.orgId, pos.orgId)
        LEFT JOIN ENUM_Emp_Status es ON es.employment_status = i.employment_status`;
    const [countRows] = await db.query(`SELECT COUNT(*) AS n ${baseFrom} ${whereSql}`, params);
    const total = Number(countRows?.[0]?.n || 0);
    const rows = await q(db,
        `SELECT e.empno, p.given_name, p.middle_name, p.family_name,
                pos.position_title AS position_title, org.org_name AS org_name,
                es.name AS status_name ${baseFrom} ${whereSql}
          ORDER BY p.family_name ASC, p.given_name ASC, e.empno ASC
          LIMIT ${limit} OFFSET ${offset}`, params);
    return { total, rows };
}
