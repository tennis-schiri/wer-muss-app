// Source fingerprint MW-WMA-2026-8d573e4b
(() => {
'use strict';
const byId=id=>document.getElementById(id), modes=[...document.querySelectorAll('[data-mode]')];
const ranges={quick:[5000,15000],normal:[15000,45000],suspense:[30000,90000]};
const action=byId('gw-action'),stage=byId('gw-stage'),title=byId('gw-title'),status=byId('gw-status'),sound=byId('gw-sound'),vibrate=byId('gw-vibrate');
let mode='normal',running=false,timer=null,ticks=null,audio=null;
function beep(freq,duration=.065){if(!sound.checked||!audio||audio.state!=='running')return;try{const o=audio.createOscillator(),g=audio.createGain(),now=audio.currentTime;o.frequency.value=freq;g.gain.setValueAtTime(.055,now);g.gain.exponentialRampToValueAtTime(.001,now+duration);o.connect(g);g.connect(audio.destination);o.start(now);o.stop(now+duration);}catch(_){}}
function buzz(pattern){if(vibrate.checked)try{navigator.vibrate?.(pattern)}catch(_){}}
function clear(){clearTimeout(timer);clearInterval(ticks);timer=ticks=null;running=false;modes.forEach(b=>b.disabled=false);stage.classList.remove('running');try{navigator.vibrate?.(0)}catch(_){}}
function cancel(){if(!running)return;clear();title.textContent='GIB WEITER!';status.textContent='Runde abgebrochen.';action.textContent='START!';}
function finish(){if(!running)return;clear();stage.classList.add('lost');title.textContent='KNALL!';status.textContent='Du hast verloren!';action.textContent='NOCHMAL!';beep(95,.45);buzz([100,50,180]);}
function start(){if(running)return;try{const C=window.AudioContext||window.webkitAudioContext;if(sound.checked&&C){audio ||= new C();audio.resume().catch(()=>{});}}catch(_){}const [min,max]=ranges[mode],duration=min+Math.floor(Math.random()*(max-min+1));running=true;modes.forEach(b=>b.disabled=true);stage.classList.remove('lost');stage.classList.add('running');title.textContent='SCHNELL WEITER!';status.textContent='Die Zeit läuft …';action.textContent='ABBRECHEN';timer=setTimeout(finish,duration);ticks=setInterval(()=>{beep(520);if(Math.random()<.2)buzz(45);},850);}
modes.forEach(b=>b.addEventListener('click',()=>{if(running)return;mode=b.dataset.mode;modes.forEach(x=>{x.classList.toggle('active',x===b);x.setAttribute('aria-pressed',String(x===b));});}));
action.addEventListener('click',()=>running?cancel():start());
document.addEventListener('visibilitychange',()=>{if(document.hidden)cancel();});
window.addEventListener('pagehide',cancel);
byId('restart-app').addEventListener('click',()=>{cancel();window.location.reload();});
})();
