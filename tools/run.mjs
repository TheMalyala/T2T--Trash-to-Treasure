import {spawn} from 'node:child_process'
import {resolve,delimiter} from 'node:path'
import {existsSync,readFileSync} from 'node:fs'
import {serverDir} from './setup.mjs'
const env=process.env
if(existsSync('.tools/dart-sdk/bin/dart.exe')){
 env.PUB_CACHE=resolve('.tools/pub-cache')
 env.PATH=[resolve('.tools/dart-sdk/bin'),resolve('.tools/flutter/bin'),resolve('.tools/pub-cache/bin'),env.PATH].join(delimiter)
}
const [action='api',mode='development']=process.argv.slice(2)
if(!['development','test'].includes(mode))throw Error('Local launcher only')
env.T2T_PROXY_KEY=readFileSync('infra/.env','utf8').match(/^T2T_PROXY_KEY=(\w+)/m)[1]
env.T2T_MODE=mode
env.T2T_DEMO='true'
const scripts={api:['run','bin/main.dart'],reset:['run','bin/reset.dart'],unit:['test'],lint:['analyze'],install:['pub','get','--enforce-lockfile'],worker:['run','bin/worker.dart']}
if(!Object.hasOwn(scripts,action))throw Error('Unknown task')
const child=spawn('dart',scripts[action],{cwd:serverDir,env,stdio:'inherit'})
child.on('exit',code=>process.exitCode=code??1)
for(const s of ['SIGTERM','SIGINT'])process.on(s,()=>child.kill(s))
