import {test} from 'node:test';
import assert from 'node:assert/strict';
import {tracks} from '../src/catalog.js';
import {makeServer} from '../src/server.js';
test('ten distinct tracks with five levels',()=>{assert.equal(tracks.length,10);assert.equal(new Set(tracks.map(x=>x.id)).size,10);assert.ok(tracks.every(x=>x.levels.length===5));});
test('public catalogue and fail-closed unknown routes',async()=>{const s=makeServer();await new Promise(r=>s.listen(0,'127.0.0.1',r));try{const base='http://127.0.0.1:'+s.address().port;assert.equal((await (await fetch(base+'/v1/catalog')).json()).tracks.length,10);assert.equal((await fetch(base+'/v1/tutor',{method:'POST'})).status,404);assert.equal((await (await fetch(base+'/health')).json()).identity,false);}finally{await new Promise(r=>s.close(r));}});
