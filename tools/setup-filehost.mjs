#!/usr/bin/env node
"use strict";

/**
 * setup-filehost.mjs — prepares a FILEHOST machine for IHRMIS SESHAT/THOTH.
 *
 * Run it ON the FILEHOST itself, as root (Linux) or elevated Administrator
 * (Windows):   sudo node setup-filehost.mjs        (Linux)
 *               node setup-filehost.mjs             (Windows, elevated)
 *
 * It prompts for username, password, parent directory and share name, plus
 * an optional reachable hostname (default: this machine's hostname); opens
 * SSH/SFTP (TCP 22) and SMB (TCP 445) firewall ports; creates
 * the service user and share directory; creates an SMB share (Windows) and
 * prints the smb.conf block to add (Linux); generates an Ed25519 key pair
 * in the current directory and installs only the public key for the new
 * user; and prints the SSH/SMB configuration changes to apply manually.
 * It never edits /etc/samba/smb.conf or sshd_config, never overwrites an
 * existing user/key/share, and never logs the password.
 * WARNING: never commit the generated private key (id_thoth).
 */

import { spawn } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { pathToFileURL } from 'node:url';

const SSH_PORT = 22;
const SMB_PORT = 445;
const KEY_STEM = 'id_thoth';

/** Error type for expected setup failures (clean message, exit code 1). */
class SetupError extends Error {}

/** Prints a section heading. */
function section(title) {
    console.log(`\n=== ${title} ===`);
}

/** Prints an informational progress line. */
function info(message) {
    console.log(`[setup-filehost] ${message}`);
}

/** Prints a warning line. */
function warn(message) {
    console.warn(`[setup-filehost] WARNING: ${message}`);
}

/** Returns the last `max` characters of text for error messages. */
function tailText(text, max = 2000) {
    const s = String(text || '').trim();
    return s.length > max ? `...${s.slice(-max)}` : s;
}

/** Runs a command without a shell; resolves/rejects with captured output. */
function runCommand(cmd, args = [], options = {}) {
    const { input = null, env = null, allowFailure = false, timeoutMs = 120000 } = options;
    return new Promise((resolve, reject) => {
        const child = spawn(cmd, args, {
            shell: false,
            windowsHide: true,
            env: env ? { ...process.env, ...env } : process.env,
        });
        let stdout = '';
        let stderr = '';
        let settled = false;
        const timer = setTimeout(() => {
            if (settled) return;
            settled = true;
            try { child.kill('SIGKILL'); } catch { /* ignore */ }
            reject(new Error(`command timed out after ${timeoutMs}ms: ${cmd} ${args.join(' ')}`));
        }, timeoutMs);
        child.stdout.on('data', (d) => { stdout += d.toString(); if (stdout.length > 2000000) stdout = stdout.slice(-1000000); });
        child.stderr.on('data', (d) => { stderr += d.toString(); if (stderr.length > 2000000) stderr = stderr.slice(-1000000); });
        child.on('error', (err) => {
            if (settled) return;
            settled = true;
            clearTimeout(timer);
            if (err.code === 'ENOENT') reject(new Error(`command not found: ${cmd}`));
            else reject(err);
        });
        child.on('close', (code) => {
            if (settled) return;
            settled = true;
            clearTimeout(timer);
            const result = { code, stdout, stderr };
            if (code === 0 || allowFailure) resolve(result);
            else reject(new Error(`${cmd} ${args.join(' ')} failed (exit ${code}): ${tailText(stderr || stdout)}`));
        });
        if (input != null) {
            child.stdin.on('error', () => {});
            child.stdin.end(input);
        } else {
            child.stdin.end();
        }
    });
}

/** Runs a command and resolves with its result even on non-zero exit. */
function runMaybe(cmd, args = [], options = {}) {
    return runCommand(cmd, args, { ...options, allowFailure: true });
}

/** Synchronously reports whether a binary is findable on PATH (or in extra candidates). */
function binaryExists(name, extraCandidates = []) {
    const candidates = [...extraCandidates];
    if (name.includes('/') || name.includes('\\')) {
        candidates.unshift(name);
    } else {
        const dirs = (process.env.PATH || '').split(path.delimiter).filter(Boolean);
        const exts = process.platform === 'win32'
            ? ['', ...String(process.env.PATHEXT || '.EXE;.CMD;.BAT').split(';').filter(Boolean)]
            : [''];
        for (const dir of dirs) {
            for (const ext of exts) candidates.push(path.join(dir, name + ext));
        }
    }
    return candidates.some((candidate) => {
        try {
            fs.accessSync(candidate, process.platform === 'win32' ? fs.constants.F_OK : fs.constants.X_OK);
            return fs.statSync(candidate).isFile();
        } catch {
            return false;
        }
    });
}

/** Reads a password from the TTY without echoing it. */
function readMaskedPassword(prompt) {
    return new Promise((resolve, reject) => {
        if (!process.stdin.isTTY) {
            reject(new SetupError('Password prompt requires an interactive terminal. Run the script interactively on FILEHOST.'));
            return;
        }
        let value = '';
        let settled = false;
        const wasRaw = Boolean(process.stdin.isRaw);
        process.stdout.write(prompt);
        try {
            process.stdin.setRawMode(true);
        } catch {
            reject(new SetupError('Could not enable raw terminal mode for the password prompt.'));
            return;
        }
        process.stdin.resume();
        const cleanup = () => {
            process.stdin.off('data', onData);
            try { process.stdin.setRawMode(wasRaw); } catch { /* ignore */ }
        };
        const finish = (fn, arg) => {
            if (settled) return;
            settled = true;
            cleanup();
            fn(arg);
        };
        const onData = (chunk) => {
            for (const ch of chunk.toString('utf8')) {
                if (ch === '\r' || ch === '\n') {
                    process.stdout.write('\n');
                    finish(resolve, value);
                    return;
                }
                if (ch === '\u0003') {
                    process.stdout.write('\n');
                    finish(reject, new SetupError('Aborted by user.'));
                    return;
                }
                if (ch === '\u007f' || ch === '\b') {
                    value = Array.from(value).slice(0, -1).join('');
                    process.stdout.write('\b \b');
                } else if (ch >= ' ') {
                    value += ch;
                    process.stdout.write('*');
                }
            }
        };
        process.stdin.on('data', onData);
        process.stdin.once('end', () => finish(reject, new SetupError('Input ended before the password was entered.')));
    });
}

/**
 * Interactive line prompter with a small line buffer, so both a real TTY
 * and piped dry-run input work. Password prompts switch to raw mode and
 * are excluded from the line buffer.
 */
class Prompter {
    #buffer = '';
    #lines = [];
    #waiters = [];
    #ended = false;
    #passwordActive = false;
    #dataHandler = null;
    #endHandler = null;

    /** Starts buffering stdin lines. */
    constructor() {
        this.#dataHandler = (chunk) => {
            if (this.#passwordActive) return;
            this.#buffer += chunk.toString('utf8');
            this.#extractLines();
        };
        this.#endHandler = () => {
            this.#ended = true;
            if (this.#buffer.length) {
                const line = this.#buffer.replace(/\r$/, '');
                this.#buffer = '';
                this.#pushLine(line);
            }
            const pending = this.#waiters.splice(0);
            for (const waiter of pending) waiter.reject(new SetupError('Input ended before all answers were provided.'));
        };
        process.stdin.on('data', this.#dataHandler);
        process.stdin.on('end', this.#endHandler);
        process.stdin.resume();
    }

    /** Moves complete lines from the chunk buffer into the queue/waiters. */
    #extractLines() {
        let index = this.#buffer.indexOf('\n');
        while (index >= 0) {
            const line = this.#buffer.slice(0, index).replace(/\r$/, '');
            this.#buffer = this.#buffer.slice(index + 1);
            this.#pushLine(line);
            index = this.#buffer.indexOf('\n');
        }
    }

    /** Delivers a line to a waiting question or queues it. */
    #pushLine(line) {
        const waiter = this.#waiters.shift();
        if (waiter) waiter.resolve(line);
        else this.#lines.push(line);
    }

    /** Asks a plain-text question and returns the trimmed answer. */
    async ask(question) {
        process.stdout.write(question);
        if (this.#lines.length) return this.#lines.shift().trim();
        if (this.#ended) throw new SetupError('Input ended before all answers were provided.');
        const line = await new Promise((resolve, reject) => this.#waiters.push({ resolve, reject }));
        return line.trim();
    }

    /** Asks a masked password question using raw terminal mode. */
    async askPassword(question) {
        this.#passwordActive = true;
        try {
            return await readMaskedPassword(question);
        } finally {
            this.#passwordActive = false;
            process.stdin.resume();
        }
    }

    /** Stops buffering stdin. */
    close() {
        process.stdin.off('data', this.#dataHandler);
        process.stdin.off('end', this.#endHandler);
        process.stdin.pause();
    }
}

/** Validates a hostname or IPv4 address for FILEHOST. */
function validateHostname(value) {
    if (/^[0-9.]+$/.test(value)) {
        const parts = value.split('.');
        const ok = parts.length === 4 && parts.every((p) => /^(\d{1,3})$/.test(p) && Number(p) <= 255);
        return ok || 'Enter a valid IPv4 address or hostname.';
    }
    const ok = /^(?=.{1,253}$)[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*$/.test(value);
    return ok || 'Enter a valid hostname (letters, digits, hyphens, dots) or an IPv4 address.';
}

/** Validates the service username for the current platform. */
function validateUsername(value) {
    if (process.platform === 'win32') {
        if (!value || value.length > 20) return 'Windows account names must be 1-20 characters.';
        if (/["\/\\[\]:;=,+*?<>\@]/.test(value)) return 'Username contains a character Windows forbids in account names.';
        if (value.trim() !== value || value.endsWith('.') || value === '.' || value === '..') return 'Username must not start/end with a space or end with a dot.';
        return true;
    }
    return /^[a-z_][a-z0-9_-]{0,31}$/.test(value)
        || 'Linux username must match ^[a-z_][a-z0-9_-]{0,31}$ (lowercase, start with letter or underscore).';
}

/** Validates the SMB share name (also the shared directory name). */
function validateShareName(value) {
    if (!value || value.length > 80) return 'Share name must be 1-80 characters.';
    if (/[/\\]/.test(value)) return 'Share name must be a single name, without path separators.';
    if (/["\[\]:;=,+*?<>\u0000-\u001f]/.test(value)) return 'Share name contains a character SMB forbids.';
    if (value.trim() !== value || value.endsWith('.') || value === '.' || value === '..') return 'Share name must not start/end with a space or be "." or "..".';
    const base = value.split('.')[0].toUpperCase();
    if (/^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])$/.test(base)) return `Share name "${value}" is a reserved Windows device name.`;
    return true;
}

/** Validates the parent directory path (absolute, local to FILEHOST). */
function validateParentDirectory(value) {
    if (process.platform === 'win32') {
        if (!/^[A-Za-z]:[\\/]/.test(value)) return 'Enter a local absolute Windows path such as D:\\srv (not a UNC path).';
        if (/["<>|?*]/.test(value)) return 'Path contains a character Windows forbids.';
        return true;
    }
    if (!path.isAbsolute(value)) return 'Enter an absolute POSIX path such as /srv (tilde is not expanded).';
    return true;
}

/** Trims trailing path separators, keeping a filesystem root intact. */
function trimTrailingSeparators(value) {
    let result = value;
    const root = path.parse(result).root;
    while (result.length > root.length && (result.endsWith('/') || (process.platform === 'win32' && result.endsWith('\\')))) {
        result = result.slice(0, -1);
    }
    return result;
}

/** Asks a validated question, retrying up to 5 times (Enter accepts defaultValue when given). */
async function askValidated(prompter, label, validator, { defaultValue = null } = {}) {
    const suffix = defaultValue ? ` [${defaultValue}]` : '';
    for (let attempt = 0; attempt < 5; attempt += 1) {
        const answer = await prompter.ask(`${label}${suffix}: `);
        if (!answer && defaultValue != null) return defaultValue;
        const verdict = validator(answer);
        if (verdict === true) return answer;
        warn(verdict);
    }
    throw new SetupError(`Too many invalid attempts for: ${label}`);
}

/** Asks for the password twice and returns it on match (min length 8). */
async function collectPassword(prompter) {
    for (let attempt = 0; attempt < 3; attempt += 1) {
        const first = await prompter.askPassword('Password for the new FILEHOST user: ');
        if (first.length < 8) {
            warn('Password must be at least 8 characters; please try again.');
            continue;
        }
        const second = await prompter.askPassword('Confirm password: ');
        if (first !== second) {
            warn('Passwords do not match; please try again.');
            continue;
        }
        if (first.length < 12) warn('Shorter than 12 characters — a longer passphrase is recommended for a service account.');
        return first;
    }
    throw new SetupError('Password entry failed after 3 attempts.');
}

/** Parses command-line flags (--help, --dry-run). */
function parseArgs(argv) {
    const options = { help: false, dryRun: false };
    for (const arg of argv) {
        if (arg === '--help' || arg === '-h') options.help = true;
        else if (arg === '--dry-run') options.dryRun = true;
        else throw new SetupError(`Unknown argument "${arg}". Usage: node setup-filehost.mjs [--dry-run]`);
    }
    return options;
}

/** Prints usage text. */
function printUsage() {
    console.log([
        'Usage: node setup-filehost.mjs [--dry-run]',
        '',
        'Run ON the FILEHOST as root (Linux) or elevated Administrator (Windows).',
        'Prompts for username, password, parent directory and share name, plus an optional',
        'hostname (defaults to the local hostname), then sets up the THOTH FILEHOST user,',
        'folders, firewall ports and SSH key.',
        'The SSH key pair is generated in the current directory (id_thoth / id_thoth.pub).',
        'smb.conf and sshd_config are NOT edited; required settings are printed at the end.',
        '--dry-run  Print the planned actions without changing the system (password not asked).',
    ].join('\n'));
}

/** Collects the five setup inputs from the admin. */
async function collectInputs(prompter) {
    const defaultHostname = os.hostname() || null;
    const hostname = await askValidated(prompter, 'FILEHOST hostname (as WEBHOST will reach it; Enter accepts the local hostname)', validateHostname, { defaultValue: defaultHostname });
    const username = await askValidated(prompter, 'Service username to create', validateUsername);
    const parentRaw = await askValidated(prompter, 'Parent directory of the shared directory', validateParentDirectory);
    const shareName = await askValidated(prompter, 'Shared directory name (also the SMB share name)', validateShareName);
    const parentDir = trimTrailingSeparators(parentRaw);
    return {
        hostname,
        username,
        parentDir,
        shareName,
        sharePath: path.join(parentDir, shareName),
        keyPrivatePath: path.join(process.cwd(), KEY_STEM),
        keyPublicPath: path.join(process.cwd(), `${KEY_STEM}.pub`),
        password: null,
    };
}

/** Reports whether the script runs elevated (Administrator on Windows). */
async function isWindowsAdmin() {
    const script = [
        '$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())',
        'if ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { "true" } else { "false" }',
    ].join('\n');
    const result = await runPowerShellMaybe(script);
    return result.stdout.trim().toLowerCase() === 'true';
}

/** Asserts elevation (warns instead of failing in dry-run mode). */
async function assertElevated(dryRun) {
    if (process.platform === 'win32') {
        if (!(await isWindowsAdmin())) {
            const message = 'This script must run in an elevated (Administrator) PowerShell.';
            if (dryRun) warn(`${message} Continuing dry-run checks only.`);
            else throw new SetupError(message);
        }
        return;
    }
    if (typeof process.geteuid === 'function' && process.geteuid() !== 0) {
        const message = 'This script must run as root: sudo node setup-filehost.mjs';
        if (dryRun) warn(`${message} Continuing dry-run checks only.`);
        else throw new SetupError(message);
    }
}

/** Runs a PowerShell script via -Command, merging extra environment values. */
async function runPowerShell(script, env = {}) {
    return runCommand('powershell.exe', ['-NoProfile', '-NonInteractive', '-ExecutionPolicy', 'Bypass', '-Command', script], { env });
}

/** Runs a PowerShell script and resolves with its result even on failure. */
async function runPowerShellMaybe(script, env = {}) {
    return runCommand('powershell.exe', ['-NoProfile', '-NonInteractive', '-ExecutionPolicy', 'Bypass', '-Command', script], { env, allowFailure: true });
}

/** Runs a PowerShell boolean probe; resolves true/false, or null when unknown. */
async function runPowerShellBool(script, env = {}) {
    const result = await runPowerShellMaybe(script, env);
    if (result.code !== 0) return null;
    const out = result.stdout.trim().toLowerCase();
    if (out === 'true') return true;
    if (out === 'false') return false;
    return null;
}

/** Parses /etc/os-release into a lower-cased key/value map. */
function readOsRelease() {
    try {
        const map = {};
        for (const line of fs.readFileSync('/etc/os-release', 'utf8').split(/\r?\n/)) {
            const match = /^([A-Za-z_]+)=\"?(.*?)\"?$/.exec(line.trim());
            if (match) map[match[1].toLowerCase()] = match[2].toLowerCase();
        }
        return map;
    } catch {
        return {};
    }
}

/** Returns the package-manager install hint for missing Linux services. */
function linuxInstallHint(osRelease) {
    const id = osRelease.id || '';
    const like = osRelease.id_like || '';
    if (['debian', 'ubuntu', 'linuxmint', 'pop'].includes(id) || like.includes('debian')) {
        return 'Install with:\n  sudo apt update && sudo apt install -y samba openssh-server openssh-client';
    }
    if (['rhel', 'centos', 'fedora', 'rocky', 'almalinux', 'ol'].includes(id) || like.includes('rhel') || like.includes('fedora')) {
        return 'Install with:\n  sudo dnf install -y samba openssh-server openssh-clients';
    }
    if (id === 'arch' || like.includes('arch')) {
        return 'Install with:\n  sudo pacman -S samba openssh';
    }
    return 'Install the Samba server and OpenSSH server/client with your distribution\'s package manager, then re-run.';
}

/** Returns the first systemd unit from candidates that exists, else null. */
async function detectSystemdUnit(candidates) {
    if (!binaryExists('systemctl')) return null;
    for (const unit of candidates) {
        const result = await runMaybe('systemctl', ['cat', `${unit}.service`], { timeoutMs: 15000 });
        if (result.code === 0) return unit;
    }
    return null;
}

/** Detects the active Linux firewall manager ('firewalld' | 'ufw' | null). */
async function detectLinuxFirewall() {
    if (binaryExists('firewall-cmd') && binaryExists('systemctl')) {
        const result = await runMaybe('systemctl', ['is-active', 'firewalld'], { timeoutMs: 15000 });
        if (result.code === 0 && result.stdout.trim() === 'active') return 'firewalld';
    }
    if (binaryExists('ufw')) {
        const result = await runMaybe('ufw', ['status'], { timeoutMs: 15000 });
        if (/Status:\s*active/i.test(result.stdout)) return 'ufw';
    }
    return null;
}

/** Reports whether a Linux account exists. */
async function linuxUserExists(username) {
    const result = await runMaybe('id', ['-u', username], { timeoutMs: 15000 });
    return result.code === 0;
}

/** Reports whether a Samba passdb account already exists (via pdbedit). */
async function linuxSambaUserExists(username) {
    if (!binaryExists('pdbedit')) return false;
    const result = await runMaybe('pdbedit', ['-L'], { timeoutMs: 30000 });
    if (result.code !== 0) return false;
    return result.stdout.split(/\r?\n/).some((line) => line.split(':')[0].trim() === username);
}

/** Reports whether smb.conf already defines a share with this name. */
function linuxShareDefinedInConfig(shareName) {
    try {
        const text = fs.readFileSync('/etc/samba/smb.conf', 'utf8');
        const wanted = shareName.trim().toLowerCase();
        return [...text.matchAll(/^\s*\[\s*([^\]]+?)\s*\]/gm)].some((m) => m[1].trim().toLowerCase() === wanted);
    } catch {
        return false;
    }
}

/** Reports whether the Windows OpenSSH Server is installed (true/false/null=unknown). */
async function windowsOpenSshServerInstalled() {
    const script = String.raw`
$svc = Get-Service -Name sshd -ErrorAction SilentlyContinue
if ($svc) { 'true'; exit }
try {
    $cap = Get-WindowsCapability -Online -Name 'OpenSSH.Server~~~~0.0.1.0' -ErrorAction Stop
    if ($cap -and $cap.State -eq 'Installed') { 'true' } else { 'false' }
} catch { 'false' }
`.trim();
    return runPowerShellBool(script);
}

/** Reports whether a Windows local user exists (null when unknown). */
async function windowsLocalUserExists(username) {
    const script = "if (Get-LocalUser -Name $env:IHRMIS_SETUP_USERNAME -ErrorAction SilentlyContinue) { 'true' } else { 'false' }";
    return runPowerShellBool(script, { IHRMIS_SETUP_USERNAME: username });
}

/** Reports whether a Windows SMB share with this name exists (null when unknown). */
async function windowsShareExists(shareName) {
    const script = "if (Get-SmbShare -Name $env:IHRMIS_SETUP_SHARE -ErrorAction SilentlyContinue) { 'true' } else { 'false' }";
    return runPowerShellBool(script, { IHRMIS_SETUP_SHARE: shareName });
}

/** Collects preflight conflicts and throws before any change when refusal is required. */
async function preflight(inputs, dryRun) {
    const context = { osRelease: {}, firewallKind: null, sshUnit: null, smbUnit: null };
    const conflicts = [];

    if (fs.existsSync(inputs.keyPrivatePath)) conflicts.push(`SSH private key already exists: ${inputs.keyPrivatePath}`);
    if (fs.existsSync(inputs.keyPublicPath)) conflicts.push(`SSH public key already exists: ${inputs.keyPublicPath}`);
    if (fs.existsSync(inputs.sharePath)) conflicts.push(`Shared directory already exists: ${inputs.sharePath}`);

    const actualHostname = os.hostname();
    if (actualHostname && actualHostname.split('.')[0].toLowerCase() !== inputs.hostname.split('.')[0].toLowerCase()) {
        warn(`Entered hostname "${inputs.hostname}" differs from this machine's hostname "${actualHostname}". Continuing — WEBHOST may reach FILEHOST by that name.`);
    }

    if (process.platform === 'win32') {
        await preflightWindows(inputs, context, conflicts, dryRun);
    } else {
        await preflightLinux(inputs, context, conflicts);
    }

    if (conflicts.length) {
        throw new SetupError(`Refusing to overwrite existing setup. Already present:\n${conflicts.map((c) => `  - ${c}`).join('\n')}\nNo changes were made.`);
    }
    return context;
}

/** Windows preflight: required tools/services present, user/share absent. */
async function preflightWindows(inputs, context, conflicts, dryRun) {
    if (!binaryExists('ssh-keygen.exe') && !binaryExists('ssh-keygen')) {
        throw new SetupError([
            'Required tool missing: OpenSSH client (ssh-keygen).',
            'Install with (elevated PowerShell):',
            "  Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0",
            'No changes were made.',
        ].join('\n'));
    }
    const installed = await windowsOpenSshServerInstalled();
    if (installed === false || (installed === null && !dryRun)) {
        throw new SetupError([
            'Required service missing: OpenSSH Server (sshd) is not installed.',
            'Install with (elevated PowerShell), then re-run this script:',
            "  Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0",
            'No changes were made.',
        ].join('\n'));
    }
    if (installed === null) warn('Could not verify the OpenSSH Server installation (dry-run); it must be present before a real run.');
    const userExists = await windowsLocalUserExists(inputs.username);
    if (userExists === true) conflicts.push(`Windows user already exists: ${inputs.username}`);
    else if (userExists === null && !dryRun) warn('Could not verify whether the Windows user exists.');
    const shareExists = await windowsShareExists(inputs.shareName);
    if (shareExists === true) conflicts.push(`SMB share already exists: ${inputs.shareName}`);
    else if (shareExists === null && !dryRun) warn('Could not verify whether the SMB share exists.');
}

/** Linux preflight: required tools/services present, user/share absent. */
async function preflightLinux(inputs, context, conflicts) {
    context.osRelease = readOsRelease();
    const missing = [];
    if (!binaryExists('ssh-keygen')) missing.push('OpenSSH client (ssh-keygen)');
    if (!binaryExists('useradd')) missing.push('shadow-utils (useradd)');
    if (!binaryExists('chpasswd')) missing.push('shadow-utils (chpasswd)');
    if (!binaryExists('smbpasswd') || !binaryExists('smbd', ['/usr/sbin/smbd', '/usr/bin/smbd'])) missing.push('Samba server (smbd / smbpasswd)');
    if (!binaryExists('sshd', ['/usr/sbin/sshd', '/usr/bin/sshd'])) missing.push('OpenSSH server (sshd)');
    if (missing.length) {
        throw new SetupError([
            `Required service/tool missing: ${missing.join(', ')}.`,
            linuxInstallHint(context.osRelease),
            'No changes were made.',
        ].join('\n'));
    }

    if (await linuxUserExists(inputs.username)) conflicts.push(`Linux user already exists: ${inputs.username}`);
    if (await linuxSambaUserExists(inputs.username)) conflicts.push(`Samba account already exists: ${inputs.username}`);
    if (linuxShareDefinedInConfig(inputs.shareName)) conflicts.push(`Share "${inputs.shareName}" is already defined in /etc/samba/smb.conf`);

    context.firewallKind = await detectLinuxFirewall();
    if (!context.firewallKind) {
        warn('No active firewalld/ufw detected. Ports will NOT be opened automatically; manual commands are printed at the end.');
    }
    context.sshUnit = await detectSystemdUnit(['sshd', 'ssh']);
    context.smbUnit = await detectSystemdUnit(['smbd', 'smb']);
    if (!context.sshUnit) warn('No systemd SSH unit detected (sshd/ssh); the service will not be started automatically.');
    if (!context.smbUnit) warn('No systemd Samba unit detected (smbd/smb); the service will not be started automatically.');
}

/** Returns the ssh-keygen executable name for this platform. */
function sshKeygenCommand() {
    if (process.platform === 'win32') return binaryExists('ssh-keygen.exe') ? 'ssh-keygen.exe' : 'ssh-keygen';
    return 'ssh-keygen';
}

/** Restricts the generated private key to the invoking admin on Windows (ACL). */
async function restrictWindowsPrivateKeyAcl(privatePath) {
    const script = String.raw`
$ErrorActionPreference = 'Stop'
$path = $env:IHRMIS_SETUP_KEY_PATH
$account = $env:USERNAME
& icacls $path /inheritance:r | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'icacls (inheritance) failed for the private key' }
$grant = $account + ':F'
& icacls $path /grant:r $grant 'SYSTEM:F' | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'icacls (grant) failed for the private key' }
`.trim();
    await runPowerShell(script, { IHRMIS_SETUP_KEY_PATH: privatePath });
}

/** Generates the Ed25519 key pair in the current directory; returns the fingerprint line. */
async function generateKeyPair(inputs) {
    const keygen = sshKeygenCommand();
    await runCommand(keygen, [
        '-t', 'ed25519', '-a', '64',
        '-f', inputs.keyPrivatePath,
        '-C', `ihrmis-${inputs.hostname}-${inputs.username}`,
        '-N', '',
    ]);
    if (process.platform !== 'win32') {
        try { fs.chmodSync(inputs.keyPrivatePath, 0o600); } catch { /* ssh-keygen already sets 0600 */ }
        try { fs.chmodSync(inputs.keyPublicPath, 0o644); } catch { /* non-fatal */ }
    } else {
        await restrictWindowsPrivateKeyAcl(inputs.keyPrivatePath).catch((err) => {
            warn(`Could not tighten private-key ACL (${err.message}); restrict it manually before copying it to WEBHOST.`);
        });
    }
    const fingerprint = await runCommand(keygen, ['-lf', inputs.keyPublicPath]);
    return fingerprint.stdout.trim().split(/\s+/).slice(0, 2).join(' ');
}

/** Opens TCP 22/445 in firewalld or ufw on Linux; returns whether rules were applied. */
async function applyLinuxFirewall(kind) {
    if (kind === 'firewalld') {
        for (const port of [SSH_PORT, SMB_PORT]) {
            await runCommand('firewall-cmd', ['--permanent', `--add-port=${port}/tcp`]);
        }
        await runCommand('firewall-cmd', ['--reload']);
        const listed = await runCommand('firewall-cmd', ['--list-ports']);
        info(`firewalld ports now include SSH/SFTP and SMB: ${listed.stdout.trim()}`);
        return true;
    }
    if (kind === 'ufw') {
        await runCommand('ufw', ['allow', `${SSH_PORT}/tcp`, 'comment', 'IHRMIS SSH/SFTP']);
        await runCommand('ufw', ['allow', `${SMB_PORT}/tcp`, 'comment', 'IHRMIS SMB']);
        const status = await runCommand('ufw', ['status']);
        info(!status.stdout.includes(`${SSH_PORT}/tcp`) || !status.stdout.includes(`${SMB_PORT}/tcp`)
            ? 'ufw rules added; verify with: sudo ufw status'
            : 'ufw allows TCP 22 and 445.');
        return true;
    }
    warn(`No active firewalld/ufw found — open TCP ${SSH_PORT} (SSH/SFTP) and TCP ${SMB_PORT} (SMB) manually (see instructions).`);
    return false;
}

/** Creates one Windows Defender Firewall inbound rule when absent. */
async function applyWindowsFirewallRule(displayName, port) {
    const script = String.raw`
$ErrorActionPreference = 'Stop'
$name = $env:IHRMIS_SETUP_RULE_NAME
$port = [int]$env:IHRMIS_SETUP_PORT
if (-not (Get-NetFirewallRule -DisplayName $name -ErrorAction SilentlyContinue)) {
    New-NetFirewallRule -DisplayName $name -Direction Inbound -Action Allow -Protocol TCP -LocalPort $port -Profile Any -Enabled True | Out-Null
}
`.trim();
    await runPowerShell(script, { IHRMIS_SETUP_RULE_NAME: displayName, IHRMIS_SETUP_PORT: String(port) });
}

/** Returns uid/gid/home for a Linux user from getent. */
async function linuxUserInfo(username) {
    const result = await runMaybe('getent', ['passwd', username], { timeoutMs: 15000 });
    const fields = result.code === 0 ? result.stdout.trim().split(':') : [];
    return {
        uid: Number(fields[2]),
        gid: Number(fields[3]),
        home: fields[5] || `/home/${username}`,
    };
}

/** Installs the public key line into the Linux user's authorized_keys. */
async function installLinuxAuthorizedKey(inputs, userInfo) {
    const sshDir = path.join(userInfo.home, '.ssh');
    const authKeysPath = path.join(sshDir, 'authorized_keys');
    fs.mkdirSync(sshDir, { recursive: true, mode: 0o700 });
    fs.chownSync(sshDir, userInfo.uid, userInfo.gid);
    fs.chmodSync(sshDir, 0o700);
    const pubkey = fs.readFileSync(inputs.keyPublicPath, 'utf8').trim();
    const existing = fs.existsSync(authKeysPath) ? fs.readFileSync(authKeysPath, 'utf8') : '';
    if (!existing.split(/\r?\n/).map((l) => l.trim()).includes(pubkey)) {
        const prefix = existing && !existing.endsWith('\n') ? '\n' : '';
        fs.appendFileSync(authKeysPath, `${prefix}${pubkey}\n`, { mode: 0o600 });
    }
    fs.chownSync(authKeysPath, userInfo.uid, userInfo.gid);
    fs.chmodSync(authKeysPath, 0o600);
    return authKeysPath;
}

/** Tests (as the service user) a shell test flag on a path; null when untestable. */
async function linuxUserTest(username, flag, targetPath) {
    if (binaryExists('runuser')) {
        const result = await runMaybe('runuser', ['-u', username, '--', 'test', flag, targetPath], { timeoutMs: 30000 });
        return result.code === 0;
    }
    if (binaryExists('sudo')) {
        const result = await runMaybe('sudo', ['-u', username, 'test', flag, targetPath], { timeoutMs: 30000 });
        return result.code === 0;
    }
    return null;
}

/** Creates the parent/share directories on Linux and verifies user access. */
async function createLinuxShareDirectory(inputs, userInfo) {
    fs.mkdirSync(inputs.parentDir, { recursive: true });
    fs.mkdirSync(inputs.sharePath, { mode: 0o750 });
    fs.chownSync(inputs.sharePath, userInfo.uid, userInfo.gid);
    fs.chmodSync(inputs.sharePath, 0o750);

    const canTraverse = await linuxUserTest(inputs.username, '-x', inputs.parentDir);
    if (canTraverse === false) {
        warn(`User "${inputs.username}" cannot traverse the parent directory; adding execute for others on ${inputs.parentDir} (or set an ACL).`);
        try {
            const mode = fs.statSync(inputs.parentDir).mode;
            fs.chmodSync(inputs.parentDir, mode | 0o001);
        } catch (err) {
            warn(`Could not adjust parent directory permissions (${err.message}).`);
        }
    }

    const canWrite = await linuxUserTest(inputs.username, '-w', inputs.sharePath);
    if (canWrite === false) {
        throw new Error(`User "${inputs.username}" cannot write to ${inputs.sharePath}. Check parent directory permissions/ACLs.`);
    }
    if (binaryExists('runuser')) {
        const probePath = path.join(inputs.sharePath, `.ihrmis-setup-write-test-${process.pid}`);
        await runCommand('runuser', ['-u', inputs.username, '--', 'touch', probePath]);
        await runCommand('runuser', ['-u', inputs.username, '--', 'rm', '-f', probePath]);
        info('Verified the service user can write to the share directory.');
    }
}

/** Enables and starts a systemd unit when detected; warns otherwise. */
async function ensureLinuxService(knownUnit, candidates, label) {
    if (!binaryExists('systemctl')) {
        warn(`systemctl not found; start the ${label} service manually (one of: ${candidates.join(', ')}).`);
        return null;
    }
    const unit = knownUnit || (await detectSystemdUnit(candidates));
    if (!unit) {
        warn(`No systemd unit detected for ${label} (${candidates.join(', ')}); start it manually if installed differently.`);
        return null;
    }
    await runCommand('systemctl', ['enable', '--now', unit]);
    info(`Enabled and started ${label} service: ${unit}`);
    return unit;
}

/** Full Linux setup sequence (after preflight and confirmation). */
async function setupLinux(inputs, context) {
    info('Opening firewall ports for SSH/SFTP (TCP 22) and SMB (TCP 445)…');
    const firewallApplied = await applyLinuxFirewall(context.firewallKind);

    info(`Generating SSH key pair in the current directory: ${inputs.keyPrivatePath}`);
    const fingerprint = await generateKeyPair(inputs);

    info(`Creating Linux user "${inputs.username}"…`);
    await runCommand('useradd', ['-m', '-U', '-s', '/bin/bash', inputs.username]);
    await runCommand('chpasswd', [], { input: `${inputs.username}:${inputs.password}\n` });

    info(`Registering Samba account for "${inputs.username}" (same password)…`);
    await runCommand('smbpasswd', ['-a', '-s', inputs.username], { input: `${inputs.password}\n${inputs.password}\n` });

    const userInfo = await linuxUserInfo(inputs.username);
    const authorizedKeysPath = await installLinuxAuthorizedKey(inputs, userInfo);
    info(`Installed public key into ${authorizedKeysPath}`);

    info(`Creating shared directory ${inputs.sharePath}…`);
    await createLinuxShareDirectory(inputs, userInfo);

    info('Ensuring SSH and SMB services are enabled…');
    const sshUnit = await ensureLinuxService(context.sshUnit, ['sshd', 'ssh'], 'SSH');
    const smbUnit = await ensureLinuxService(context.smbUnit, ['smbd', 'smb'], 'SMB');
    context.sshUnit = sshUnit || context.sshUnit;
    context.smbUnit = smbUnit || context.smbUnit;

    if (binaryExists('sshd', ['/usr/sbin/sshd', '/usr/bin/sshd'])) {
        const sshdPath = fs.existsSync('/usr/sbin/sshd') ? '/usr/sbin/sshd' : 'sshd';
        const check = await runMaybe(sshdPath, ['-t'], { timeoutMs: 30000 });
        if (check.code !== 0) {
            warn(`sshd -t reports a problem: ${tailText(check.stderr || check.stdout, 500)} (fix before relying on SSH; host keys may need: sudo ssh-keygen -A)`);
        }
    }

    return { fingerprint, firewallApplied, authorizedKeysPath, sshUnit, smbUnit };
}

/** Creates the Windows local service user (password passed via environment only). */
async function createWindowsUser(inputs) {
    const script = String.raw`
$ErrorActionPreference = 'Stop'
$name = $env:IHRMIS_SETUP_USERNAME
$plain = $env:IHRMIS_SETUP_PASSWORD
Remove-Item Env:IHRMIS_SETUP_PASSWORD -ErrorAction SilentlyContinue
$secure = ConvertTo-SecureString -String $plain -AsPlainText -Force
$plain = $null
New-LocalUser -Name $name -Password $secure -FullName 'IHRMIS Filehost' -Description 'SESHAT THOTH FILEHOST service account' -PasswordNeverExpires -AccountNeverExpires | Out-Null
`.trim();
    await runPowerShell(script, {
        IHRMIS_SETUP_USERNAME: inputs.username,
        IHRMIS_SETUP_PASSWORD: inputs.password,
    });
}

/** Sets NTFS ACLs: user may traverse the parent; share folder locked to user (+SYSTEM/Admins). */
async function applyWindowsDirectoryAcls(inputs) {
    const script = String.raw`
$ErrorActionPreference = 'Stop'
$user = $env:IHRMIS_SETUP_USERNAME
$parent = $env:IHRMIS_SETUP_PARENT
$sharePath = $env:IHRMIS_SETUP_SHARE_PATH
$grantRx = $user + ':(OI)(CI)RX'
$grantFull = $user + ':(OI)(CI)F'
& icacls $parent /grant $grantRx | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'icacls failed granting parent traversal' }
& icacls $sharePath /inheritance:r | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'icacls failed removing share inheritance' }
& icacls $sharePath /grant:r $grantFull 'SYSTEM:(OI)(CI)F' 'BUILTIN\Administrators:(OI)(CI)F' | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'icacls failed granting share folder access' }
`.trim();
    await runPowerShell(script, {
        IHRMIS_SETUP_USERNAME: inputs.username,
        IHRMIS_SETUP_PARENT: inputs.parentDir,
        IHRMIS_SETUP_SHARE_PATH: inputs.sharePath,
    });
}

/** Installs the public key into the Windows user's .ssh\authorized_keys with strict ACLs. */
async function installWindowsAuthorizedKey(inputs) {
    const systemDrive = process.env.SystemDrive || 'C:';
    const sshDir = path.join(systemDrive, 'Users', inputs.username, '.ssh');
    const authKeysPath = path.join(sshDir, 'authorized_keys');
    fs.mkdirSync(sshDir, { recursive: true });
    const pubkey = fs.readFileSync(inputs.keyPublicPath, 'utf8').trim();
    const existing = fs.existsSync(authKeysPath) ? fs.readFileSync(authKeysPath, 'utf8') : '';
    if (!existing.split(/\r?\n/).map((l) => l.trim()).includes(pubkey)) {
        const prefix = existing && !existing.endsWith('\n') ? '\r\n' : '';
        fs.appendFileSync(authKeysPath, `${prefix}${pubkey}\r\n`);
    }
    const script = String.raw`
$ErrorActionPreference = 'Stop'
$user = $env:IHRMIS_SETUP_USERNAME
$sshDir = $env:IHRMIS_SETUP_SSH_DIR
$authKeys = $env:IHRMIS_SETUP_AUTHKEYS
$acct = New-Object System.Security.Principal.NTAccount($env:COMPUTERNAME, $user)
foreach ($target in @($sshDir, $authKeys)) {
    $acl = Get-Acl -LiteralPath $target
    $acl.SetOwner($acct)
    Set-Acl -LiteralPath $target -AclObject $acl
    & icacls $target /inheritance:r | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "icacls inheritance failed: $target" }
    $grant = $user + ':F'
    & icacls $target /grant:r $grant 'SYSTEM:F' 'BUILTIN\Administrators:F' | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "icacls grant failed: $target" }
}
`.trim();
    await runPowerShell(script, {
        IHRMIS_SETUP_USERNAME: inputs.username,
        IHRMIS_SETUP_SSH_DIR: sshDir,
        IHRMIS_SETUP_AUTHKEYS: authKeysPath,
    });
    return authKeysPath;
}

/** Creates the SMB share granting only the service user full access; returns its ACL list. */
async function createWindowsSmbShare(inputs) {
    const computer = process.env.COMPUTERNAME || os.hostname().split('.')[0];
    const account = `${computer}\\${inputs.username}`;
    const script = String.raw`
$ErrorActionPreference = 'Stop'
$share = $env:IHRMIS_SETUP_SHARE
$sharePath = $env:IHRMIS_SETUP_SHARE_PATH
$acct = $env:IHRMIS_SETUP_ACCOUNT
if (Get-SmbShare -Name $share -ErrorAction SilentlyContinue) { throw "SMB share already exists: $share" }
New-SmbShare -Name $share -Path $sharePath -FullAccess $acct -Description 'IHRMIS FILEHOST resources (SESHAT/THOTH)' | Out-Null
foreach ($name in @('Everyone', 'BUILTIN\Users', 'NT AUTHORITY\Authenticated Users', 'Authenticated Users')) {
    if (Get-SmbShareAccess -Name $share -AccountName $name -ErrorAction SilentlyContinue) {
        Revoke-SmbShareAccess -Name $share -AccountName $name -Force | Out-Null
    }
}
Grant-SmbShareAccess -Name $share -AccountName $acct -AccessRight Full -Force | Out-Null
Get-SmbShareAccess -Name $share | Select-Object AccountName, AccessRight | ConvertTo-Json -Compress
`.trim();
    const result = await runPowerShell(script, {
        IHRMIS_SETUP_SHARE: inputs.shareName,
        IHRMIS_SETUP_SHARE_PATH: inputs.sharePath,
        IHRMIS_SETUP_ACCOUNT: account,
    });
    let access = [];
    try {
        const parsed = JSON.parse(result.stdout.trim().split(/\r?\n/).filter(Boolean).pop() || '[]');
        access = Array.isArray(parsed) ? parsed : [parsed];
    } catch {
        access = [];
    }
    const allowed = new Set([account.toLowerCase(), inputs.username.toLowerCase()]);
    const unexpected = access.filter((entry) => !allowed.has(String(entry.AccountName || '').toLowerCase()));
    if (unexpected.length) {
        throw new Error(`SMB share ACL still grants access beyond "${account}": ${unexpected.map((e) => e.AccountName).join(', ')}. Review with Get-SmbShareAccess.`);
    }
    return access;
}

/** Ensures the Windows sshd and LanmanServer services run automatically. */
async function ensureWindowsServices() {
    const script = String.raw`
$ErrorActionPreference = 'Stop'
foreach ($name in @('sshd', 'LanmanServer')) {
    $svc = Get-Service -Name $name -ErrorAction Stop
    Set-Service -Name $name -StartupType Automatic
    Start-Service -Name $name
}
`.trim();
    await runPowerShell(script);
}

/** Full Windows setup sequence (after preflight and confirmation). */
async function setupWindows(inputs, _context) {
    info('Opening firewall ports for SSH/SFTP (TCP 22) and SMB (TCP 445)…');
    await applyWindowsFirewallRule(`IHRMIS SMB (TCP ${SMB_PORT})`, SMB_PORT);
    await applyWindowsFirewallRule(`IHRMIS SSH/SFTP (TCP ${SSH_PORT})`, SSH_PORT);

    info(`Generating SSH key pair in the current directory: ${inputs.keyPrivatePath}`);
    const fingerprint = await generateKeyPair(inputs);

    info(`Creating Windows user "${inputs.username}"…`);
    await createWindowsUser(inputs);

    info(`Creating shared directory ${inputs.sharePath}…`);
    fs.mkdirSync(inputs.parentDir, { recursive: true });
    fs.mkdirSync(inputs.sharePath);
    await applyWindowsDirectoryAcls(inputs);

    const authorizedKeysPath = await installWindowsAuthorizedKey(inputs);
    info(`Installed public key into ${authorizedKeysPath}`);

    info(`Creating SMB share "${inputs.shareName}" (full access for the service user only)…`);
    const shareAccess = await createWindowsSmbShare(inputs);

    info('Ensuring SSH (sshd) and SMB (LanmanServer) services are running…');
    await ensureWindowsServices();

    return { fingerprint, firewallApplied: true, authorizedKeysPath, shareAccess };
}

/** Shell-quotes a value for display in printed Linux test commands. */
function shellQuoteForDisplay(value) {
    return `'${String(value).replace(/'/g, `'\\''`)}'`;
}

/** Builds the Linux smb.conf share block for manual installation. */
function linuxShareBlock(inputs) {
    return [
        `[${inputs.shareName}]`,
        `    path = ${inputs.sharePath}`,
        '    comment = IHRMIS FILEHOST resources (SESHAT/THOTH)',
        `    valid users = ${inputs.username}`,
        '    guest ok = no',
        '    read only = no',
        '    writable = yes',
        `    force user = ${inputs.username}`,
        `    force group = ${inputs.username}`,
        '    create mask = 0600',
        '    directory mask = 0700',
        '    browseable = yes',
    ].join('\n');
}

/** Prints the manual Linux SMB/SSH configuration steps (script edits neither file). */
function printLinuxInstructions(inputs, context) {
    section('Manual step 1 of 2 — SMB share in /etc/samba/smb.conf (not edited by this script)');
    console.log('Append this block to /etc/samba/smb.conf (create one share only):');
    console.log(`\n${linuxShareBlock(inputs)}\n`);
    console.log([
        'Optional global hardening under [global] (do not disable SMB2; THOTH uses SMB2+):',
        '    map to guest = Never',
        '    usershare allow guests = no',
        '    server min protocol = SMB2',
        '',
        'Apply and restart Samba:',
        '  sudo cp -a /etc/samba/smb.conf "/etc/samba/smb.conf.bak.$(date +%F-%H%M%S)"',
        '  sudo testparm -s',
        `  sudo systemctl enable --now ${context.smbUnit || 'smbd'}   # Debian/Ubuntu: smbd; RHEL family: smb`,
    ].join('\n'));

    section('Manual step 2 of 2 — SSH in /etc/ssh/sshd_config (not edited by this script)');
    console.log([
        'In /etc/ssh/sshd_config, ensure:',
        `    Port ${SSH_PORT}`,
        '    PubkeyAuthentication yes',
        '    AuthorizedKeysFile .ssh/authorized_keys',
        '    PermitRootLogin no',
        '    PasswordAuthentication yes   # TEMPORARY: set to no only after key login from WEBHOST is verified',
        `# Optional lock-down (add every other admin account that must keep SSH access!):`,
        `#    AllowUsers ${inputs.username}`,
        'Ensure exactly one SFTP subsystem line exists (no duplicates):',
        '    Subsystem sftp internal-sftp',
        'Do NOT setshell /usr/sbin/nologin or ForceCommand internal-sftp for this user:',
        'THOTH SSH transport runs shell commands (cat/mv/sha256sum) as this user.',
        '',
        'Apply and restart SSH:',
        '  sudo cp -a /etc/ssh/sshd_config "/etc/ssh/sshd_config.bak.$(date +%F-%H%M%S)"',
        '  sudo /usr/sbin/sshd -t',
        `  sudo systemctl restart ${context.sshUnit || 'sshd'}   # Debian/Ubuntu service name: ssh`,
    ].join('\n'));
}

/** Prints the manual Windows SSH/SMB configuration notes (no config file is edited). */
function printWindowsInstructions(inputs, _context) {
    const programData = process.env.ProgramData || 'C:\\ProgramData';
    const sshdConfig = path.join(programData, 'ssh', 'sshd_config');
    section('Manual step — Windows SSH configuration (not edited by this script)');
    console.log([
        `In ${sshdConfig}, ensure:`,
        `    Port ${SSH_PORT}`,
        '    PubkeyAuthentication yes',
        '    PasswordAuthentication yes   # TEMPORARY: set to no only after key login from WEBHOST is verified',
        `# Optional lock-down (add every other admin account that must keep SSH access!):`,
        `#    AllowUsers ${inputs.username}`,
        'Do NOT add ForceCommand internal-sftp for this user: THOTH SSH transport runs shell commands as this user.',
        '',
        'Apply and restart SSH (elevated PowerShell):',
        `  & "$env:WINDIR\\System32\\OpenSSH\\sshd.exe" -t -f "${sshdConfig}"`,
        '  Restart-Service sshd',
        '',
        'SMB notes:',
        '  The share was created by this script (service user only, Full access).',
        '  Keep SMB1 disabled (default):  Get-SmbServerConfiguration | Select-Object EnableSMB1Protocol  (expect False)',
        '  Verify anytime:                Get-SmbShareAccess -Name "' + inputs.shareName + '"',
    ].join('\n'));
}

/** Prints hardening steps to keep the service account out of desktop login. */
function printDesktopLoginInstructions(inputs) {
    section('Hardening — keep the service account off desktop login');
    if (process.platform === 'win32') {
        console.log([
            `Prevent "${inputs.username}" from signing in at the console or via Remote Desktop,`,
            'without affecting SMB share access or OpenSSH (network logons are a separate right):',
            '',
            '1. Deny interactive logon rights (elevated, via secpol.msc):',
            '   Local Security Policy > Security Settings > Local Policies > User Rights Assignment:',
            `   - "Deny log on locally": add ${inputs.username}`,
            `   - "Deny log on through Remote Desktop Services": add ${inputs.username}`,
            `   Do NOT add the user to "Deny access to this computer from the network" —`,
            '   that would break SMB (and SSH) network logons for the service account.',
            '',
            '2. Hide the account from the Windows sign-in screen (elevated PowerShell):',
            "   $key = 'HKLM:\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Policies\\System\\SpecialAccounts\\UserList'",
            '   New-Item -Path $key -Force | Out-Null',
            `   New-ItemProperty -Path $key -Name "${inputs.username}" -PropertyType DWord -Value 0 -Force | Out-Null`,
            '',
            '3. Test: local/RDP sign-in as the service user must be refused, while SMB share',
            '   access and SSH key login from WEBHOST still work (see filehost-check-full).',
            '   Do not disable the account itself — that would break SMB/SSH authentication.',
        ].join('\n'));
        return;
    }
    console.log([
        `The service account "${inputs.username}" must not appear on, or be usable from, the graphical login screen.`,
        'Hiding it from the display manager does not affect SSH/SMB. Do NOT "fix" this by setting',
        'the shell to /usr/sbin/nologin or /bin/false, locking the password (usermod -L), or expiring',
        'the account (chage -E) — THOTH SSH transport runs shell commands as this user and would break.',
        '',
        'Hide the user from the greeter (pick your display manager):',
        '  GDM (GNOME): create /var/lib/AccountsService/users/' + inputs.username + ' containing:',
        '      [User]',
        '      SystemAccount=true',
        `  SDDM: in /etc/sddm.conf (or /etc/sddm.conf.d/*.conf), under [Users] add:`,
        `      HideUsers=${inputs.username}`,
        '  LightDM/other: use that display manager\'s greeter user-hide/shell-hide option for this user.',
        '',
        'To also actively refuse graphical (and optionally console) logins while keeping SSH working:',
        '  1. In /etc/security/access.conf add:',
        `       - : ${inputs.username} : ALL`,
        '  2. Add "auth required pam_access.so" ONLY to the display-manager PAM file(s)',
        '     (/etc/pam.d/gdm, /etc/pam.d/sddm, /etc/pam.d/lightdm as applicable; add /etc/pam.d/login',
        '     too if console TTY logins should also be refused). Do NOT add it to /etc/pam.d/sshd.',
        '',
        'Test afterwards: the user is absent from the login screen and a graphical sign-in attempt',
        'fails, while SSH key login and SMB access from WEBHOST still work (filehost-check-full).',
    ].join('\n'));
}

/** Prints WEBHOST environment settings and test commands (no secret values). */
function printWebhostNextSteps(inputs) {
    section('WEBHOST (IHRMIS) settings — apply on the web server, not on FILEHOST');
    console.log([
        'Copy the private key securely to WEBHOST, restrict it to the app user (chmod 600),',
        'then set in the WEBHOST environment / ihrmis.sh:',
        '',
        '  IHRMIS_STORAGE_MODE=remote',
        '  IHRMIS_STORAGE_DRIVER_ORDER=smb,sftp,ssh',
        `  IHRMIS_STORAGE_HOST=${inputs.hostname}`,
        `  IHRMIS_STORAGE_USERNAME=${inputs.username}`,
        '  IHRMIS_STORAGE_PASSWORD=<set on WEBHOST only; never printed or stored here>',
        '  IHRMIS_STORAGE_KEY_PATH=<absolute path of id_thoth on WEBHOST>',
        `  IHRMIS_STORAGE_PARENT=${inputs.parentDir.replace(/\\/g, '/')}`,
        `  IHRMIS_STORAGE_SHARE=${inputs.shareName}`,
        `  IHRMIS_STORAGE_SMB_PORT=${SMB_PORT}`,
        `  IHRMIS_STORAGE_SFTP_PORT=${SSH_PORT}`,
        `  IHRMIS_STORAGE_SSH_PORT=${SSH_PORT}`,
        '',
        'Test from WEBHOST before restarting IHRMIS:',
        `  ssh -i <WEBHOST path to id_thoth> ${inputs.username}@${inputs.hostname} whoami`,
    ].join('\n'));
    if (process.platform !== 'win32') {
        console.log(`  smbclient '//${inputs.hostname}/${inputs.shareName}' -U ${shellQuoteForDisplay(inputs.username)}`);
    }
    console.log([
        'Then restart IHRMIS and run the REPL diagnostics:',
        '  filehost-check       (lightweight, no writes)',
        '  filehost-check-full  (isolated write/read/copy/edit/rename/delete exercise)',
        '',
        'Delete the local copy of id_thoth on FILEHOST once WEBHOST has its copy.',
        'NEVER commit id_thoth to git.',
    ].join('\n'));
}

/** Prints manual-cleanup guidance after a mid-setup failure. */
function printCleanupInstructions(inputs) {
    section('Manual cleanup (this script does not delete automatically)');
    if (process.platform === 'win32') {
        console.log([
            `If the user/share were created, remove them (elevated PowerShell) if you want a clean retry:`,
            `  Remove-SmbShare -Name "${inputs.shareName}" -Force -ErrorAction SilentlyContinue`,
            `  Remove-LocalUser -Name "${inputs.username}" -ErrorAction SilentlyContinue`,
            `  # Then review/remove: ${inputs.sharePath}`,
        ].join('\n'));
    } else {
        console.log([
            'If the user/Samba account were created, remove them for a clean retry:',
            `  sudo smbpasswd -x ${inputs.username}`,
            `  sudo userdel -r ${inputs.username}`,
            `  # Then review/remove: ${inputs.sharePath}`,
        ].join('\n'));
    }
    console.log(`Key-pair files, if generated, remain in the current directory: ${inputs.keyPrivatePath} (move or delete them manually).`);
}

/** Prints the collected inputs (never the password) before confirmation. */
function printInputSummary(inputs, dryRun) {
    section(dryRun ? 'Dry run — inputs' : 'Setup summary');
    console.log([
        `  FILEHOST hostname : ${inputs.hostname}`,
        `  Service username  : ${inputs.username}`,
        `  Parent directory  : ${inputs.parentDir}`,
        `  Share name        : ${inputs.shareName}`,
        `  Share path        : ${inputs.sharePath}`,
        `  SMB path          : \\\\${inputs.hostname}\\${inputs.shareName}`,
        `  SSH key pair      : ${inputs.keyPrivatePath} (+ .pub)  [current directory]`,
        `  Firewall ports    : TCP ${SSH_PORT} (SSH/SFTP), TCP ${SMB_PORT} (SMB)`,
        dryRun ? '  Password          : (not asked in dry-run)' : '  Password          : (asked next; kept only in memory, sent via stdin/env to OS tools)',
    ].join('\n'));
}

/** Prints the planned action list for --dry-run. */
function printDryRunPlan(inputs, context) {
    section('Dry run — planned actions (nothing was changed)');
    if (process.platform === 'win32') {
        console.log([
            `1. Firewall: ensure inbound TCP ${SSH_PORT} and TCP ${SMB_PORT} rules (profile Any).`,
            `2. ssh-keygen: create ${inputs.keyPrivatePath} and ${inputs.keyPublicPath} (Ed25519, no passphrase).`,
            `3. New-LocalUser "${inputs.username}" (password via SecureString; never expires; not an administrator).`,
            `4. Create ${inputs.parentDir} (if missing) and ${inputs.sharePath}; NTFS: user Full on share folder (SYSTEM/Admins retained), user RX on parent.`,
            `5. Install the .pub key into C:\\Users\\${inputs.username}\\.ssh\\authorized_keys with restricted ACLs.`,
            `6. New-SmbShare "${inputs.shareName}" -> ${inputs.sharePath}, FullAccess only ${inputs.username}; revoke Everyone/Users.`,
            '7. Enable+start sshd and LanmanServer (Automatic).',
            '8. Print manual sshd_config guidance and WEBHOST settings (below).',
        ].join('\n'));
        printWindowsInstructions(inputs, context);
    } else {
        console.log([
            `1. Firewall (${context.firewallKind || 'manual — none detected'}): open TCP ${SSH_PORT} (SSH/SFTP) and TCP ${SMB_PORT} (SMB).`,
            `2. ssh-keygen: create ${inputs.keyPrivatePath} and ${inputs.keyPublicPath} (Ed25519, no passphrase).`,
            `3. useradd -m -U -s /bin/bash ${inputs.username}; set password via chpasswd (stdin).`,
            `4. smbpasswd -a -s ${inputs.username} (same password via stdin).`,
            `5. Install the .pub key into /home/${inputs.username}/.ssh/authorized_keys (0700/0600).`,
            `6. Create ${inputs.parentDir} (if missing) and ${inputs.sharePath} (0750, owned by ${inputs.username}); verify write access.`,
            `7. Enable+start SSH (${context.sshUnit || 'sshd/ssh'}) and SMB (${context.smbUnit || 'smbd/smb'}) services.`,
            '8. Print the smb.conf block + sshd_config guidance for manual application (below).',
        ].join('\n'));
        printLinuxInstructions(inputs, context);
    }
    printWebhostNextSteps(inputs);
}

/** Prints the final success summary (paired with the manual instructions). */
function printFinalSummary(inputs, result) {
    section('FILEHOST setup complete');
    console.log([
        `  Hostname        : ${inputs.hostname}`,
        `  Service user    : ${inputs.username}`,
        `  Share directory : ${inputs.sharePath}`,
        `  SMB path        : \\\\${inputs.hostname}\\${inputs.shareName}`,
        `  Private key     : ${inputs.keyPrivatePath}  <-- copy securely to WEBHOST, then delete this local copy`,
        `  Public key      : ${inputs.keyPublicPath}`,
        `  Key fingerprint : ${result.fingerprint}`,
        `  Authorized keys : ${result.authorizedKeysPath}`,
        `  Firewall        : ${result.firewallApplied ? `TCP ${SSH_PORT} and TCP ${SMB_PORT} opened` : `manual (TCP ${SSH_PORT}, TCP ${SMB_PORT}) — see below`}`,
    ].join('\n'));
    if (result.shareAccess) {
        console.log(`  SMB share ACL   : ${result.shareAccess.map((e) => `${e.AccountName} (${e.AccessRight})`).join(', ')}`);
    }
    if (process.platform !== 'win32') {
        console.log('  SMB share       : NOT LIVE until the smb.conf block below is added and Samba is restarted.');
    } else {
        console.log('  SMB share       : live now (service user only, Full access).');
    }
    console.log('  SSH/SFTP        : live once the sshd_config notes below are applied/verified.');
}

/** Script entry point. */
async function main(argv = process.argv.slice(2)) {
    const options = parseArgs(argv);
    if (options.help) {
        printUsage();
        return;
    }
    if (!['linux', 'win32'].includes(process.platform)) {
        throw new SetupError(`Unsupported platform "${process.platform}". Run this script on the Linux or Windows FILEHOST itself.`);
    }

    const prompter = new Prompter();
    try {
        const inputs = await collectInputs(prompter);
        await assertElevated(options.dryRun);
        const context = await preflight(inputs, options.dryRun);
        printInputSummary(inputs, options.dryRun);

        if (options.dryRun) {
            printDryRunPlan(inputs, context);
            return;
        }

        const proceed = (await prompter.ask('\nProceed with FILEHOST setup? [y/N]: ')).toLowerCase();
        if (proceed !== 'y' && proceed !== 'yes') {
            info('Aborted by user. No changes were made.');
            return;
        }
        inputs.password = await collectPassword(prompter);

        let result;
        try {
            result = process.platform === 'win32'
                ? await setupWindows(inputs, context)
                : await setupLinux(inputs, context);
        } catch (err) {
            printCleanupInstructions(inputs);
            throw err;
        }

        printFinalSummary(inputs, result);
        printDesktopLoginInstructions(inputs);
        if (process.platform === 'win32') printWindowsInstructions(inputs, context);
        else printLinuxInstructions(inputs, context);
        printWebhostNextSteps(inputs);
    } finally {
        prompter.close();
    }
}

const isMainModule = process.argv[1]
    && import.meta.url === pathToFileURL(path.resolve(process.argv[1])).href;
if (isMainModule) {
    main().catch((err) => {
        console.error(`[setup-filehost] ERROR: ${err.message}`);
        process.exitCode = 1;
    });
}

export {
    SetupError,
    Prompter,
    binaryExists,
    collectInputs,
    linuxShareBlock,
    printDesktopLoginInstructions,
    printCleanupInstructions,
    printDryRunPlan,
    printFinalSummary,
    printInputSummary,
    printLinuxInstructions,
    printUsage,
    printWebhostNextSteps,
    printWindowsInstructions,
    trimTrailingSeparators,
    validateHostname,
    validateParentDirectory,
    validateShareName,
    validateUsername,
};
