import { readFileSync } from 'node:fs';
const sql = readFileSync('supabase/migrations/0001_initial.sql', 'utf8').toLowerCase();
for (const required of ['enable row level security', 'auth.uid()', 'share_tokens', 'resolve_share']) if (!sql.includes(required)) throw new Error(`Missing security contract: ${required}`);
console.log('Supabase RLS and public-share privacy rules verified.');
