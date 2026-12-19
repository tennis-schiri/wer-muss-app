'use strict';
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
const source=fs.readFileSync(require('node:path').join(__dirname,'../assets/gib-weiter.js'),'utf8');
const els=new Map(),listeners={};let scheduled=new Map(),id=0;
function element(name){if(!els.has(name))els.set(name,{dataset:{mode:name},checked:false,disabled:false,textContent:'',classList:{add(){},remove(){},toggle(){}},setAttribute(){},addEventListener(k,f){this[k]=f;}});return els.get(name);}
const modes=['quick','normal','suspense'].map(element),doc={getElementById:element,querySelectorAll:()=>modes,addEventListener(k,f){listeners[k]=f;},hidden:false};
const math=Object.create(Math);math.random=()=>.5;
vm.runInNewContext(source,{document:doc,window:{addEventListener(){},location:{reload(){}}},navigator:{},Math:math,setTimeout(f,d){scheduled.set(++id,{f,d});return id;},clearTimeout(i){scheduled.delete(i);},setInterval(){return ++id;},clearInterval(){}});
for(const [mode,expected] of [['quick',10000],['normal',30000],['suspense',60000]]){element(mode).click();element('gw-action').click();assert.equal(scheduled.size,1);assert.equal([...scheduled.values()][0].d,expected);assert.ok(modes.every(b=>b.disabled));[...scheduled.values()][0].f();assert.equal(element('gw-title').textContent,'KNALL!');assert.equal(scheduled.size,0);}
element('gw-action').click();element('gw-action').click();assert.equal(scheduled.size,0);element('gw-action').click();doc.hidden=true;listeners.visibilitychange();assert.equal(scheduled.size,0);console.log('Gib weiter: three modes, hidden timer, end, restart and cancellation passed.');
