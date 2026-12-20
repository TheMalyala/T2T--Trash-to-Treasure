import assert from 'node:assert/strict'
import {randomUUID} from 'node:crypto'
import {readFileSync} from 'node:fs'
import {execFileSync} from 'node:child_process'
const header={'x-t2t-local':readFileSync('infra/.env','utf8').match(/^T2T_PROXY_KEY=(\w+)/m)[1]}
const url='http://127.0.0.1:8192/api/'
function sql(statement){
 return execFileSync('docker',['compose','-f','infra/compose.yaml','exec','-T', 'test','psql','-v','ON_ERROR_STOP=1','-Atq','-U','postgres','-d','t2t_test','-c',statement],{encoding:'utf8'}).trim()
}
assert.equal(sql('select current_database()'),'t2t_test')
async function actor(role){
 const session=await fetch(url+'demo',{method:'POST',headers:{...header,'Idempotency-Key':randomUUID()},body:JSON.stringify({role})})
 const headers={...header,Authorization:'Bearer '+(await session.json()).token}
 return async(data,key=randomUUID(),status=200)=>{
 const r=await fetch(url+'command',{method:'POST',headers:{...headers,'Idempotency-Key':key},body:JSON.stringify(data)})
 const b=await r.json()
 if(status)assert.equal(r.status,status,JSON.stringify(b))
 return {...b,http:r.status}
 }
}
const a=await actor('buyer'),b=await actor('buyer2')
const plan=(code='P01')=>({action:'propose',code,revision:Number(sql("select revision from t2t_listing where code='"+code+"'"))})
const hold=p=>({action:'reserve',code:p.resource_id,revision:1})
const cancel=p=>({action:'cancel',code:p.resource_id,revision:2})
const before=()=>sql("select string_agg(code||':'||held,',' order by code) from t2t_listing where code in ('A','B','C','P01')")
const empty='A:0,B:0,C:0,P01:0'
assert.equal(before(),empty)
const stale=await a(plan())
sql("UPDATE t2t_listing SET revision=revision+1 WHERE code='C'")
await a(hold(stale),undefined,409)
assert.equal(before(),empty)
console.log('PASS stale C leaves demand, A, B and C untouched')
const p=await a(plan())
const key=randomUUID()
const receipt=await a(hold(p),key)
assert.deepEqual(await a(hold(p),key),receipt)
await a(cancel(p),key,409)
await b(cancel(p),undefined,404)
assert.equal(before(),'A:100000,B:150000,C:250000,P01:500000')
await a(cancel(p))
await a(cancel(p),undefined,409)
assert.equal(before(),empty)
console.log('PASS 500000 g once, replay, conflict, scoped cancel and one release')
const code=randomUUID()
sql(`INSERT INTO t2t_listing(code,owner,direction,form,grams,grade,area,state,reason,policy,"validUntil",revision)
VALUES ('${code}','race-seller','offer','HDPE',100000,'C','Madhapur','Eligible','REVIEWED','pilot-1','2026-12-26',1)`)
try{
 const draft={action:'request',area:'Madhapur',grams:100000,grade:'C',form:'HDPE'}
 const buyers=[a,b]
 const plans=await Promise.all(buyers.map(async act=>act(plan((await act(draft)).resource_id))))
 const outcomes=await Promise.all(buyers.map((act,i)=>act(hold(plans[i]),undefined,0)))
 assert.deepEqual(outcomes.map(r=>r.http).sort(),[200,409])
 assert.equal(sql(`SELECT held FROM t2t_listing WHERE code='${code}'`),'100000')
 const i=outcomes.findIndex(r=>r.http===200)
 await buyers[i](cancel(plans[i]))
 assert.equal(sql(`SELECT held FROM t2t_listing WHERE code='${code}'`),'0')
 console.log('PASS two organisations competing for final 100000 g: 200 + 409')
}finally{sql(`UPDATE t2t_listing SET state='Block', revision=revision+1 WHERE code='${code}' AND held=0`)}
assert.equal(sql('SELECT available FROM t2t_capacity'),'1000000')
const exp=await a(plan())
await a(hold(exp))
assert.match(exp.resource_id,/^[a-f0-9-]{36}$/)
sql(`UPDATE t2t_plan SET expires=now()-interval '1 second' WHERE code='${exp.resource_id}'`)
for(let i=0;i<2;i++)execFileSync(process.execPath,['tools/run.mjs','worker','test'],{env:{...process.env,T2T_ONCE:'true'},stdio:'inherit'})
assert.equal(before(),empty)
assert.equal(sql("SELECT available FROM t2t_capacity"),'1000000')
assert.equal(sql(`SELECT state FROM t2t_plan WHERE code='${exp.resource_id}'`),'Expired')
console.log('PASS expiry releases exactly once')
const pool=randomUUID()
const demand=randomUUID()
try{
sql(`INSERT INTO t2t_listing(code,owner,direction,form,grams,grade,area,state,reason,policy,"validUntil",revision)
 SELECT '${pool}-'||i,'supplier-'||i,'offer','Wood boards',10000,'C','Madhapur','Eligible','REVIEWED','pilot-1','2026-12-26',1 FROM generate_series(1,16) i;
 INSERT INTO t2t_listing(code,owner,direction,form,grams,grade,area,state,reason,policy,"validUntil",revision)
 VALUES ('${demand}','org-buyer','request','Wood boards',155000,'C','Madhapur','Eligible','REQUESTED','pilot-1','2026-12-26',1)`)
const large=await a(plan(demand))
await a(hold(large))
assert.equal(sql(`SELECT sum(held) FROM t2t_listing WHERE code LIKE '${pool}-%'`),'155000')
await a(cancel(large))
console.log('PASS 16-lot solver through Serverpod with 155000 g partial final allocation')
}finally{sql(`UPDATE t2t_listing SET state='Block',revision=revision+1 WHERE (code LIKE '${pool}-%' OR code='${demand}') AND held=0`)}
