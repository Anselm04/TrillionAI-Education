import {createServer} from 'node:http';
import {tracks} from './catalog.js';
export function makeServer(){return createServer((req,res)=>{
res.setHeader('Content-Type','application/json; charset=utf-8');
res.setHeader('X-Content-Type-Options','nosniff');
res.setHeader('Cache-Control','no-store');
const path=req.url?.split('?')[0];
if(req.method==='GET' && path==='/health'){res.end(JSON.stringify({status:'ok',readiness:'foundation',identity:false,tutor:false}));return;}
if(req.method==='GET' && path==='/v1/catalog'){res.end(JSON.stringify({tracks}));return;}
res.statusCode=404;res.end(JSON.stringify({error:'not_found'}));
});}
if(process.argv[1] && new URL(import.meta.url).pathname===process.argv[1])makeServer().listen(Number(process.env.PORT||8080),'127.0.0.1');
