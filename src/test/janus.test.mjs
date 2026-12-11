import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import {
    emailLoginWarning,
    isDepEdEmail,
    loadEnumMaps,
    normalizeEmail,
    oAuthProviderId,
    userStatusId,
    userTypeId,
    USER_STATUS,
    USER_TYPE,
} from '../modules/janus.mjs';

describe('normalizeEmail', () => {
    it('trims and lowercases', () => {
        assert.equal(normalizeEmail('  Juan.DelaCruz@DepEd.GOV.ph '), 'juan.delacruz@deped.gov.ph');
    });
    it('tolerates null/undefined/non-strings', () => {
        assert.equal(normalizeEmail(null), '');
        assert.equal(normalizeEmail(undefined), '');
        assert.equal(normalizeEmail(42), '42');
    });
});

describe('isDepEdEmail', () => {
    it('accepts the configured DepEd domain', () => {
        assert.equal(isDepEdEmail('juan@deped.gov.ph'), true);
        assert.equal(isDepEdEmail('Juan@DEPED.GOV.PH'), true);
    });
    it('rejects other domains and subdomains', () => {
        assert.equal(isDepEdEmail('juan@gmail.com'), false);
        assert.equal(isDepEdEmail('juan@sub.deped.gov.ph'), false);
        assert.equal(isDepEdEmail('deped.gov.ph'), false);
    });
});

describe('emailLoginWarning', () => {
    it('blocks DepEd addresses from password sign-in', () => {
        const w = emailLoginWarning('juan@deped.gov.ph');
        assert.match(w, /cannot sign in with email \+ password/);
        assert.match(w, /@deped\.gov\.ph/);
    });
    it('allows non-DepEd addresses', () => {
        assert.equal(emailLoginWarning('juan@example.org'), '');
    });
});

describe('oAuthProviderId', () => {
    it('maps canonical providers (model ENUM_Auth_Provider ids)', () => {
        assert.equal(oAuthProviderId('local'), 1);
        assert.equal(oAuthProviderId('google'), 2);
        assert.equal(oAuthProviderId('ms365'), 3);
    });
    it('accepts Microsoft aliases and any case', () => {
        assert.equal(oAuthProviderId('microsoft365'), 3);
        assert.equal(oAuthProviderId('microsoft_365'), 3);
        assert.equal(oAuthProviderId('Google'), 2);
        assert.equal(oAuthProviderId('MS365'), 3);
    });
    it('throws on unknown providers', () => {
        assert.throws(() => oAuthProviderId('facebook'), /Unknown provider/);
        assert.throws(() => oAuthProviderId(''), /Unknown provider/);
    });
});

describe('userStatusId / userTypeId', () => {
    it('maps statuses to ENUM_User_Status ids', () => {
        assert.equal(userStatusId('active'), 1);
        assert.equal(userStatusId('inactive'), 2);
        assert.equal(userStatusId('separated'), 3);
        assert.equal(userStatusId('unspecified'), 0);
        assert.throws(() => userStatusId('banned'), /Unknown status/);
    });
    it('maps user types to ENUM_User_Type ids', () => {
        assert.equal(userTypeId('external'), 1);
        assert.equal(userTypeId('employee'), 2);
        assert.throws(() => userTypeId('admin'), /Unknown user_type/);
    });
});

describe('loadEnumMaps without a database', () => {
    it('returns the static defaults untouched', async () => {
        const maps = await loadEnumMaps(null);
        assert.deepEqual(maps.USER_STATUS, { ...USER_STATUS });
        assert.deepEqual(maps.USER_TYPE, { ...USER_TYPE });
        assert.equal(maps.OAUTH_PROVIDER.google, 2);
        assert.equal(maps.OAUTH_PROVIDER.ms365, 3);
    });
});
