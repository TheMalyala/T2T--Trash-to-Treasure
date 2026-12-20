import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import pg from 'pg';

const __dirname = path.dirname(fileURLToPath(import.meta.url));

function loadLocalEnvFile(filePath) {
  const out = {};
  if (!fs.existsSync(filePath)) return out;
  for (const line of fs.readFileSync(filePath, 'utf8').split(/\r?\n/)) {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith('#')) continue;
    const eq = trimmed.indexOf('=');
    if (eq === -1) continue;
    out[trimmed.slice(0, eq).trim()] = trimmed.slice(eq + 1).trim();
  }
  return out;
}

const localEnv = loadLocalEnvFile(path.join(__dirname, '.env'));
const infraEnv = loadLocalEnvFile(path.join(__dirname, '..', 'infra', '.env'));

const host = process.env.PGHOST || localEnv.PGHOST || '127.0.0.1';
const port = Number(process.env.PGPORT || localEnv.PGPORT || (infraEnv.RELOOP_DEMO_PASSWORD || infraEnv.T2T_DEMO_PASSWORD ? 55432 : 5432));
const user = process.env.PGUSER || localEnv.PGUSER || 'postgres';
const database = process.env.PGDATABASE || localEnv.PGDATABASE || 't2t_app';
const password =
  process.env.PGPASSWORD ||
  localEnv.PGPASSWORD ||
  infraEnv.RELOOP_DEMO_PASSWORD ||
  infraEnv.T2T_DEMO_PASSWORD ||
  '';

export const pool = process.env.DATABASE_URL || localEnv.DATABASE_URL
  ? new pg.Pool({ connectionString: process.env.DATABASE_URL || localEnv.DATABASE_URL })
  : new pg.Pool({ host, port, user, database, password });

export const query = (text, params) => pool.query(text, params);

export async function logEvent(eventType, entityType, entityId, referenceCode, description, payload = {}, actorUserId = 1) {
  const res = await query(
    `INSERT INTO t2t_app_evidence_events (event_type, actor_user_id, entity_type, entity_id, reference_code, description, payload)
     VALUES ($1, $2, $3, $4, $5, $6, $7::jsonb)
     RETURNING id, event_type, actor_user_id, entity_type, entity_id, reference_code, description, payload, created_at`,
    [eventType, actorUserId, entityType, entityId ?? null, referenceCode ?? null, description, JSON.stringify(payload)],
  );
  return res.rows[0];
}

export async function applySchema() {
  const sql = fs.readFileSync(path.join(__dirname, 'schema.sql'), 'utf8');
  await query(sql);
}

export function getGeminiKey() {
  const webEnv = loadLocalEnvFile(path.join(__dirname, '..', 'reloop-command-ui', '.env.local'));
  return process.env.GEMINI_API_KEY || localEnv.GEMINI_API_KEY || webEnv.GEMINI_API_KEY || '';
}
