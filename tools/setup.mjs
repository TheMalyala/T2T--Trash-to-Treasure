import {randomBytes} from 'node:crypto'
import {appendFileSync,readdirSync,existsSync,writeFileSync,readFileSync,mkdirSync} from 'node:fs'
export const serverDir=readdirSync('.').find(name=>name.endsWith('_server')&&existsSync(name+'/pubspec.yaml'))
if(!serverDir)throw Error('Serverpod project missing')
const secret=()=>randomBytes(32).toString('hex')
if(!existsSync('infra/.env'))writeFileSync('infra/.env', ['DEMO','TEST'].map(k=>'T2T_'+k+'_PASSWORD='+secret()).join('\n')+'\n',{mode:0o600,flag:'wx'})
const values=Object.fromEntries(readFileSync('infra/.env','utf8').trim().split(/\r?\n/).map(s=>s.split('=')))
for(const suffix of ['DEMO_PASSWORD','TEST_PASSWORD','PROXY_KEY']){
 const key='T2T_'+suffix
 const previous=Object.keys(values).find(k=>k.endsWith('_'+suffix))
 if(!values[key]&&previous){values[key]=values[previous];appendFileSync('infra/.env','\n'+key+'='+values[key]+'\n')}
}
mkdirSync(serverDir+'/config',{recursive:true})
const f=serverDir+'/config/passwords.yaml'
if(!existsSync(f))writeFileSync(f,['development','test'].map(m=>m+':\n  database: "'+values['T2T_'+(m==='test'?'TEST':'DEMO')+'_PASSWORD']+'"\n  serviceSecret: "'+secret()+'"\n').join(''),{mode:0o600,flag:'wx'})
if(!readFileSync('infra/.env','utf8').includes('T2T_PROXY_KEY=')) {const {appendFileSync}=await import('node:fs');appendFileSync('infra/.env','T2T_PROXY_KEY='+secret()+'\n')}
