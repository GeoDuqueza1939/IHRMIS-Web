import 'dotenv/config'; // loads src/.env if present; real env vars take precedence
import path from 'path';

const config = {
    name: 'Integrated Human Resource Management Information System',
    shortname: 'IHRMIS',

    host: process.env.IHRMIS_HOST || 'localhost',

    rootDir: path.dirname(import.meta.dirname),

    baseDir: process.env.IHRMIS_BASE_DIR || '/ihrmis', // Base path URL for the application, e.g., '/ihrmis' if hosted under a subdirectory; should not include the protocol and domain/hostname; no need to end in a slash

    ports: {
        local_http: Number(process.env.IHRMIS_LOCAL_HTTP_PORT) || 3000,
        local_https: Number(process.env.IHRMIS_LOCAL_HTTPS_PORT) || 8443,
    },

    tls: {
        securePath: process.env.IHRMIS_SECURE_PATH ||
            (process.platform === 'win32'
                ? 'C:\\ProgramData\\IHRMIS\\TLS'
                : '/etc/ihrmis/tls'
            ),
    },

    logs: {
        dir: process.env.IHRMIS_LOG_DIR || path.join(path.dirname(import.meta.dirname), 'logs'),
        filename: process.env.IHRMIS_LOG_FILENAME || 'system-%DATE%.log',
        datePattern: process.env.IHRMIS_LOG_DATEPATTERN || 'YYYY-MM-DD',
        maxSize: process.env.IHRMIS_LOG_MAXSIZE || '20m',
        maxFiles: process.env.IHRMIS_LOG_MAXFILES || '14d',
        zippedArchive: true,
        level: process.env.IHRMIS_LOG_LEVEL || 'info',
    },

    mysql: {
        host: process.env.IHRMIS_MYSQL_HOST || 'localhost',
        port: Number(process.env.IHRMIS_MYSQL_PORT) || 3306,
        user: process.env.IHRMIS_MYSQL_USER,
        password: process.env.IHRMIS_MYSQL_PASSWORD,
        database: process.env.IHRMIS_MYSQL_DATABASE || 'IHRMIS', // model schema name (case-sensitive on Linux)
        waitForConnections: true,
        connectionLimit: Number(process.env.IHRMIS_MYSQL_CONNECTION_LIMIT) || 10,
        queueLimit: 0,
        healthCheckMs: Number(process.env.IHRMIS_DB_HEALTHCHECK_MS ?? 30000), // 0 disables periodic DBHOST health logging
    },

    janus: {
        depedDomain: process.env.IHRMIS_DEPED_DOMAIN || 'deped.gov.ph',
        maxAltLogins: Number(process.env.IHRMIS_MAX_ALT_LOGINS) || 3, // primary + up to 3 alt local emails
        sessionSecret: process.env.IHRMIS_SESSION_SECRET || '', // required in production; dev fallback is logged at boot
        sessionMaxAgeMs: Number(process.env.IHRMIS_SESSION_MAX_AGE_MS) || 12 * 60 * 60 * 1000,
        persistentSessionMaxAgeMs: Number(process.env.IHRMIS_PERSISTENT_SESSION_MAX_AGE_MS) || (30 * 24 * 60 * 60 * 1000),
        lockoutThreshold: Number(process.env.IHRMIS_LOCKOUT_THRESHOLD) || 5,
        lockoutMinutes: Number(process.env.IHRMIS_LOCKOUT_MINUTES) || 15,
    },

    storage: {
        // Unified THOTH configuration. Local and remote storage are mutually
        // exclusive deployment modes; remote drivers share one FILEHOST
        // identity (host/user/password/key) and one parent/share layout.
        mode: process.env.IHRMIS_STORAGE_MODE || 'local', // local|remote (explicit; local is the dev default)
        driverOrder: String(process.env.IHRMIS_STORAGE_DRIVER_ORDER || 'smb,sftp,ssh')
            .split(',').map((s) => s.trim().toLowerCase()).filter(Boolean),
        repositoryId: process.env.IHRMIS_STORAGE_REPOSITORY_ID || 'FILEHOST_PRIMARY',
        host: process.env.IHRMIS_STORAGE_HOST || '',
        username: process.env.IHRMIS_STORAGE_USERNAME || 'ihrmis-filehost',
        password: process.env.IHRMIS_STORAGE_PASSWORD || '',
        keyPath: process.env.IHRMIS_STORAGE_KEY_PATH || '',
        sshHostFingerprint: process.env.IHRMIS_STORAGE_SSH_HOST_FINGERPRINT || '',
        parent: process.env.IHRMIS_STORAGE_PARENT || path.join(path.dirname(import.meta.dirname), 'storage'),
        share: process.env.IHRMIS_STORAGE_SHARE || 'resources',
        localRoot: process.env.IHRMIS_STORAGE_LOCAL_ROOT || '', // explicit local override; empty => parent/share
        smbPort: Number(process.env.IHRMIS_STORAGE_SMB_PORT) || 445,
        sftpPort: Number(process.env.IHRMIS_STORAGE_SFTP_PORT) || 22,
        sshPort: Number(process.env.IHRMIS_STORAGE_SSH_PORT) || 22,
        domain: process.env.IHRMIS_STORAGE_DOMAIN || '',
        sftpRoot: process.env.IHRMIS_STORAGE_SFTP_ROOT || '', // optional per-driver override
        sshRoot: process.env.IHRMIS_STORAGE_SSH_ROOT || '',
        maxUploadBytes: Number(process.env.IHRMIS_MAX_UPLOAD_BYTES) || (25 * 1024 * 1024),
        webAllowedHosts: String(process.env.IHRMIS_WEB_RESOURCE_ALLOWED_HOSTS || '').split(',').map((s) => s.trim().toLowerCase()).filter(Boolean),
    },

    framing: {
        // Which responses may be embedded in same-origin IFRAMEs. Helmet
        // defaults everything to frame-ancestors 'none'; matching requests
        // are relaxed to 'self' (see ihrmis.mjs).
        //   mode: 'allowlist' (default; only frameAllow prefixes) |
        //         'all' (development: every view frameable for previews)
        mode: process.env.IHRMIS_FRAME_MODE || 'allowlist',
        // Comma-separated URL path prefixes, e.g. "/ihrmis/test/,/ihrmis/emre/"
        allow: String(process.env.IHRMIS_FRAME_ALLOW || `${process.env.IHRMIS_BASE_DIR || '/ihrmis'}/test/`)
            .split(',').map((s) => s.trim()).filter(Boolean),
    },

    oidc: {
        google: {
            clientId: process.env.IHRMIS_GOOGLE_CLIENT_ID || '',
            clientSecret: process.env.IHRMIS_GOOGLE_CLIENT_SECRET || '',
            hd: process.env.IHRMIS_GOOGLE_HD || 'deped.gov.ph',
        },
        ms365: {
            clientId: process.env.IHRMIS_MS_CLIENT_ID || '',
            clientSecret: process.env.IHRMIS_MS_CLIENT_SECRET || '',
            tenant: process.env.IHRMIS_MS_TENANT || 'common',
        },
    },

    smtp: {
        host: process.env.IHRMIS_SMTP_HOST || '',
        port: Number(process.env.IHRMIS_SMTP_PORT) || 587,
        user: process.env.IHRMIS_SMTP_USER || '',
        password: process.env.IHRMIS_SMTP_PASSWORD || '',
        from: process.env.IHRMIS_SMTP_FROM || 'IHRMIS <no-reply@deped.gov.ph>',
    },
};

export default config;