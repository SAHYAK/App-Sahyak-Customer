// File size gate (Coding_Standards.md §7): fails when a source file is over its limit, so the standard is enforced
// by ci instead of remembered. Copy this file and size-ceilings.json into a code repo's scripts/ and run it in ci.
//
//   node scripts/check-size.mjs            check (exit 1 on a file over its limit)
//   node scripts/check-size.mjs --update   lower each ceiling to the file's current size (after a split)
//
// Limits: UI / style files 400 lines, everything else 200 (services, logic). A file that is already over its limit
// is listed in size-ceilings.json with its current length: it may shrink, never grow (a ratchet). A new file
// starts under the limit. Raise a ceiling only with the founder's OK, written next to it in the JSON.
import { execSync } from 'node:child_process'
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')
const CEILINGS = path.join(path.dirname(fileURLToPath(import.meta.url)), 'size-ceilings.json')
const config = JSON.parse(fs.readFileSync(CEILINGS, 'utf8'))
const ui = new RegExp(config.uiPattern ?? '\\.(tsx|jsx|vue|svelte|css|scss|dart)$')
const source = new RegExp(config.sourcePattern ?? '\\.(ts|tsx|js|jsx|mjs|mts|vue|svelte|css|scss|py|dart|go|rs|kt|swift)$')
const skip = (config.skip ?? []).map((p) => new RegExp(p))
const limitOf = (f) => (ui.test(f) ? config.uiLimit ?? 400 : config.otherLimit ?? 200)

// the repo's own tracked files only (no node_modules, builds or ignored files)
// (with new files not yet committed: a new file must start under its limit, not escape the check until its commit)
const files = execSync('git ls-files --cached --others --exclude-standard', { cwd: ROOT, encoding: 'utf8', maxBuffer: 256 * 1024 * 1024 })
  .split('\n')
  .filter((f) => f && source.test(f) && !skip.some((r) => r.test(f)) && !f.endsWith('.d.ts'))
const lines = (f) => {
  const text = fs.readFileSync(path.join(ROOT, f), 'utf8')
  return text ? text.split(/\r?\n/).length - (text.endsWith('\n') ? 1 : 0) : 0
}

const ceilings = config.ceilings ?? {}
const over = []
const next = {}
for (const f of files) {
  const n = lines(f)
  const cap = Math.max(limitOf(f), ceilings[f]?.lines ?? 0)
  if (n > cap) over.push(`${f}: ${n} lines (limit ${cap})`)
  if (n > limitOf(f)) next[f] = { lines: Math.min(n, ceilings[f]?.lines ?? n), ...(ceilings[f]?.note ? { note: ceilings[f].note } : {}) }
}

if (process.argv.includes('--update')) {
  config.ceilings = Object.fromEntries(Object.entries(next).sort(([a], [b]) => a.localeCompare(b)))
  fs.writeFileSync(CEILINGS, `${JSON.stringify(config, null, 2)}\n`)
  console.log(`size ceilings written: ${Object.keys(next).length} files over the limit`)
  process.exit(0)
}
const gone = Object.keys(ceilings).filter((f) => !(f in next))
if (over.length) {
  console.log(`FAIL  ${over.length} file(s) over their size limit (Coding_Standards.md §7): split them, don't raise the limit`)
  for (const o of over) console.log(`  ${o}`)
  process.exit(1)
}
console.log(`PASS  file sizes: ${files.length} files, ${Object.keys(next).length} on a ceiling${gone.length ? ` (${gone.length} back under the limit: run --update)` : ''}`)
