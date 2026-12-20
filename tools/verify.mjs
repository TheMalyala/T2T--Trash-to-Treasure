import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {randomUUID} from 'node:crypto'
import {execFileSync} from 'node:child_process'
const test=process.argv[2]==='test'
const host='http://127.0.0.1:'+(test?'8192':'8092')+'/api/'
const key=readFileSync('infra/.env','utf8').match(/^T2T_PROXY_KEY=(\w+)/m)[1]
const headers={'x-t2t-local':key,'Content-Type':'application/json'}
const db=test?'test':'demo'
function sql(statement){
 return execFileSync('docker',['compose','-f','infra/compose.yaml','exec','-T',db,'psql','-At','-U','postgres','-d','t2t_'+db,'-c',statement],{encoding:'utf8'}).trim()
}
assert.equal((await fetch(host+'health')).status,404)
assert.equal((await fetch(host+'health',{headers})).status,200)
const id=randomUUID()
const post=(role)=>fetch(host+'demo',{method:'POST',headers:{...headers,'Idempotency-Key':id},body:JSON.stringify({role})})
const responses=await Promise.all([post('buyer'),post('buyer')])
for(const r of responses)assert.equal(r.status,200)
const [a,b]=await Promise.all(responses.map(r=>r.json()))
assert.deepEqual(a,b)
assert.equal((await post('driver')).status,409)
assert.match(a.event_id,/^[a-f0-9-]{36}$/)
const check=()=>assert.equal(sql(`SELECT count(*) FROM t2t_event e JOIN t2t_outbox o ON e."eventKey"=o."eventKey" JOIN t2t_receipt r ON r."requestKey"='${id}' WHERE e."eventKey"='${a.event_id}'`),'1')
check()
console.log('PASS',db,'concurrent retries, 409 and one receipt/event/outbox row')
if(process.argv.includes('--restart-demo')){
 assert.equal(db,'demo')
 execFileSync('docker',['compose','-f','infra/compose.yaml','restart','demo'],{stdio:'inherit'})
 for(let i=0;i<45;i++){
  await new Promise(r=>setTimeout(r,1000))
  if(await fetch(host+'health',{headers}).then(r=>r.ok).catch(()=>false))break
 }
 check()
 assert.deepEqual(await (await post('buyer')).json(),a)
 console.log('PASS demo database restart preserved session receipt')
}
const identity=await fetch(host+'session',{headers:{...headers,Authorization:'Bearer '+a.token}})
assert.equal((await identity.json()).role,'buyer')
console.log('PASS persisted identity')
