// Source fingerprint MW-WMA-2026-8d573e4b | Copyright (c) 2026 Michael Wiedeck.
'use strict';
// Deterministic release tests of the REAL Punktlandung! game controller.
// Tests finger hold/release, early loss, decimal targets and announced random times.
const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');
const vm=require('node:vm');

const root=path.resolve(__dirname,'..');
const source=fs.readFileSync(path.join(root,'assets/mini-apps.js'),'utf8');
const page=fs.readFileSync(path.join(root,'apps/punktlandung/index.html'),'utf8');
assert.match(page,/id="target-display"/);
assert.match(page,/id="random-target"/);
assert.match(page,/id="next-random"/);
assert.match(page,/id="main-action"/);
assert.match(page,/inputmode="decimal"/);
assert.match(fs.readFileSync(path.join(root,'assets/mini-apps.css'),'utf8'),/touch-action:none/);

function newGame(randoms=[.2,.25,.3]){
  let now=0,frameId=0,randomIndex=0;
  const elements=new Map(), listeners=new Map(), scheduled=new Map(), stored=new Map();
  function el(id,dataset={}){
    if(elements.has(id))return elements.get(id);
    const node={
      id,dataset,textContent:'',value:'',checked:false,hidden:false,disabled:false,
      attributes:{},classes:new Set(),events:new Map(),
      classList:{
        toggle(name,yes){if(yes)node.classes.add(name);else node.classes.delete(name)},
        remove(name){node.classes.delete(name)},
        add(name){node.classes.add(name)},
        contains(name){return node.classes.has(name)}
      },
      setAttribute(name,value){node.attributes[name]=String(value)},
      addEventListener(name,fn){const xs=node.events.get(name)||[];xs.push(fn);node.events.set(name,xs)},
      focus(){node.focused=true},blur(){node.dispatch('blur')},
      setPointerCapture(id){node.pointerId=id},
      dispatch(name,details={}){
        for(const fn of node.events.get(name)||[])fn({
          pointerId:1,button:0,target:node,preventDefault(){},...details
        });
      }
    };
    elements.set(id,node);
    return node;
  }
  [
    'main-action','clock','best','difference','blind','custom-target','custom-target-row',
    'random-target','next-random','target-display','status','restart-app'
  ].forEach(x=>el(x));
  const options=[5,10,15].map(t=>el('preset'+t,{target:String(t)}));
  const document={
    body:{dataset:{game:'punktlandung'}},hidden:false,
    getElementById:id=>elements.get(id)||null,
    querySelectorAll:query=>query==='[data-target]'?options:[],
    addEventListener(name,fn){const xs=listeners.get(name)||[];xs.push(fn);listeners.set(name,xs)},
    fire(name,details={}){
      for(const fn of listeners.get(name)||[])fn({
        preventDefault(){},...details
      });
    }
  };
  const windowListeners=new Map();
  const window={
    location:{reload(){}},
    addEventListener(name,fn){const xs=windowListeners.get(name)||[];xs.push(fn);windowListeners.set(name,xs)},
    fire(name){for(const fn of windowListeners.get(name)||[])fn()}
  };
  const math=Object.create(Math);
  math.random=()=>randoms[Math.min(randomIndex++,randoms.length-1)];
  vm.runInNewContext(source,{
    document,window,Math:math,
    localStorage:{
      getItem:key=>stored.get(key)??null,
      setItem:(key,value)=>stored.set(key,String(value))
    },
    performance:{now:()=>now},
    requestAnimationFrame:fn=>{scheduled.set(++frameId,fn);return frameId},
    cancelAnimationFrame:id=>scheduled.delete(id),
  });

  function advance(ms){now+=ms;}
  function press(){el('main-action').dispatch('pointerdown');}
  function release(){el('main-action').dispatch('pointerup');}
  return{el,options,document,window,stored,advance,press,release};
}

// Start defaults and the previously available fixed times remain intact.
{
  const g=newGame();
  assert.equal(g.el('target-display').textContent,'10,0 s');
  assert.equal(g.options[1].attributes['aria-pressed'],'true');
  g.press();g.advance(9000);g.release();
  assert.equal(g.el('difference').textContent,'VERLOREN');
  assert.match(g.el('status').textContent,/Zu früh/);
  assert.equal(g.el('best').textContent,'–');
  assert.equal(g.stored.size,0,'Early releases must never store a record');
  assert.equal(g.el('main-action').disabled,false,'Fixed mode must allow retry');
  g.press();g.advance(10010);g.release();
  assert.equal(g.el('difference').textContent,'0,01 s');
  assert.equal(g.el('best').textContent,'0,01 s');
  assert.ok(g.stored.has('wm-mini-punktlandung-10'));
  g.options[0].dispatch('click');
  assert.equal(g.el('target-display').textContent,'5,0 s');
  g.options[2].dispatch('click');
  assert.equal(g.el('target-display').textContent,'15,0 s');
}

// Exactly one decimal in the target, regardless of DE/EN decimal input.
{
  const g=newGame();
  g.el('custom-target').value='7,5';
  g.el('custom-target').dispatch('input');
  assert.equal(g.el('target-display').textContent,'7,5 s');
  g.press();g.advance(7500);g.release();
  assert.equal(g.el('difference').textContent,'0,00 s');
  assert.equal(g.el('best').textContent,'0,00 s','A perfect best of zero must be retained');
  g.press();g.advance(7100);g.release();
  assert.equal(g.el('difference').textContent,'VERLOREN');
  assert.equal(g.el('best').textContent,'0,00 s','Loss must never overwrite perfect best');
  g.el('custom-target').value='7,55';
  g.el('custom-target').dispatch('input');
  assert.equal(g.el('main-action').disabled,true,'More than one decimal must be rejected');
  g.el('custom-target').value='7.5';
  g.el('custom-target').dispatch('input');
  assert.equal(g.el('main-action').disabled,false,'Dot must also work as separator');
}

// Random time is announced in advance, each tenth is in inclusive range 3.0..15.0.
{
  const g=newGame([0,.5,.999,.999]);
  g.el('random-target').dispatch('click');
  assert.equal(g.el('target-display').textContent,'3,0 s');
  g.press();g.advance(2500);g.release();
  assert.equal(g.el('difference').textContent,'VERLOREN');
  assert.equal(g.el('target-display').textContent,'3,0 s','Result must not reroll automatically');
  assert.equal(g.el('next-random').hidden,false);
  assert.equal(g.el('main-action').disabled,true);
  g.el('next-random').dispatch('click');
  assert.equal(g.el('target-display').textContent,'9,0 s');
  assert.equal(g.el('next-random').hidden,true);
  g.press();g.advance(9080);g.release();
  assert.equal(g.el('difference').textContent,'0,08 s');
  assert.equal(g.el('best').textContent,'0,08 s','Random mode keeps its own best');
  assert.ok(g.stored.has('wm-mini-punktlandung-zufall'));
  g.el('next-random').dispatch('click');
  assert.equal(g.el('target-display').textContent,'15,0 s');
  assert.equal(g.el('best').textContent,'0,08 s','Best persists across random targets');
}

// Interrupted gestures (e.g. phone call) also lose; keyboard hold and release work.
{
  const g=newGame();
  g.press();g.advance(11000);g.el('main-action').dispatch('pointercancel');
  assert.equal(g.el('difference').textContent,'VERLOREN');
  assert.equal(g.stored.size,0);
  g.document.fire('keydown',{code:'Space',target:g.el('main-action'),repeat:false});
  g.advance(10000);
  g.document.fire('keyup',{code:'Space'});
  assert.equal(g.el('difference').textContent,'0,00 s');
}
console.log('Punktlandung!: press/release, early loss, records, custom decimals, random pre-announcement and keyboard passed.');
