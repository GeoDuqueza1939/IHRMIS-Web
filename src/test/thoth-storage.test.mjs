import assert from 'node:assert/strict';
import fs from 'fs';
import os from 'os';
import path from 'path';
import { describe, it, before, after } from 'node:test';
import { createThothDriver, generateStorageKey, sanitizeDownloadFilename } from '../modules/thoth.mjs';

describe('storage key helpers', () => {
    it('generates sharded random keys', () => {
        const a = generateStorageKey();
        const b = generateStorageKey();
        assert.match(a, /^[0-9a-f]{2}\/[0-9a-f]{2}\/[0-9a-f]{64}\.bin$/);
        assert.notEqual(a, b);
        assert.equal(a.split('/').length, 3);
    });
    it('sanitizes download filenames', () => {
        assert.equal(sanitizeDownloadFilename('My Report: Q1/Q2?', 'pdf'), 'My Report Q1 Q2.pdf');
        assert.equal(sanitizeDownloadFilename('  ', ''), 'resource');
        assert.equal(sanitizeDownloadFilename(null, '.docx'), 'resource.docx');
    });
});

describe('local storage driver', () => {
    let root;
    let driver;
    let stagingKey;
    let finalKey;
    let localFile;

    before(async () => {
        root = fs.mkdtempSync(path.join(os.tmpdir(), 'seshat-test-'));
        driver = await createThothDriver('local', { rootDir: root });
        localFile = path.join(root, 'source.txt');
        fs.writeFileSync(localFile, 'hello seshat\n');
    });

    after(async () => {
        fs.rmSync(root, { recursive: true, force: true });
    });

    it('stages, promotes, reads back, verifies and deletes', async () => {
        const staged = await driver.putStaged(localFile);
        stagingKey = staged.stagingKey;
        assert.match(stagingKey, /^staging\/[0-9a-f]{48}\.tmp$/);
        assert.equal(staged.size, 13);
        assert.equal(await driver.exists(stagingKey), true);
        finalKey = await driver.promote(stagingKey);
        assert.match(finalKey, /^[0-9a-f]{2}\/[0-9a-f]{2}\/[0-9a-f]{64}\.bin$/);
        assert.equal(await driver.exists(stagingKey), false);
        assert.equal(await driver.exists(finalKey), true);
        const st = await driver.stat(finalKey);
        assert.equal(st.size, 13);
        const chunks = [];
        for await (const chunk of driver.openReadStream(finalKey)) chunks.push(chunk);
        assert.equal(Buffer.concat(chunks).toString(), 'hello seshat\n');
        assert.equal(await driver.verify(finalKey, 'not-the-hash'), false);
        const cryptoHash = await driver.verify(finalKey, null);
        assert.equal(cryptoHash, true);
        await driver.delete(finalKey);
        assert.equal(await driver.exists(finalKey), false);
    });

    it('supports ranged reads', async () => {
        const staged = await driver.putStaged(localFile);
        const key = await driver.promote(staged.stagingKey);
        const chunks = [];
        for await (const chunk of driver.openReadStream(key, { start: 6, end: 11 })) chunks.push(chunk);
        assert.equal(Buffer.concat(chunks).toString(), 'seshat');
        await driver.delete(key);
    });

    it('rejects keys escaping the storage root', async () => {
        await assert.rejects(() => driver.stat('../outside.txt'));
    });
});

describe('smb driver construction', () => {
    it('constructs from separate host/share with full-stream reads', async () => {
        const smb = await createThothDriver('smb', {
            host: '127.0.0.1',
            port: 445,
            share: 'ihrmis-resources',
            username: 'ihrmis-filehost',
            password: 'test-password',
        });
        assert.equal(smb.backend, 'smb');
        assert.equal(smb.capabilities.rangeReads, false);
        // No network probe here: live SMB is verified via filehost-check
        // against FILEHOST (libsmbclient teardown after refused
        // connections can crash a naturally-exiting test process).
    });
});
