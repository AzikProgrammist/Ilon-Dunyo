// Yangi versiya chiqarsangiz, CACHE raqamini oshiring
const CACHE="ilon-dunyosi-v2.6.0";
const FILES=["./","index.html","supabase.js","manifest.webmanifest","icon-180.png","icon-192.png","icon-512.png","icon-maskable-512.png"];
self.addEventListener("install",e=>e.waitUntil(caches.open(CACHE).then(c=>c.addAll(FILES)).then(()=>self.skipWaiting())));
self.addEventListener("activate",e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n.startsWith("ilon-dunyosi-")&&n!==CACHE).map(n=>caches.delete(n)))).then(()=>self.clients.claim())));
self.addEventListener("fetch",e=>{const r=e.request,u=new URL(r.url);
 // Supabase so‘rovlari va audio (range) keshlanmaydi
 if(r.method!=="GET"||r.headers.has("range")||u.pathname.endsWith(".mp3")||u.origin!==location.origin)return;
 // Avval tarmoq, internet bo‘lmasa kesh
 e.respondWith(fetch(r).then(res=>{if(res.ok){const cp=res.clone();caches.open(CACHE).then(c=>c.put(r,cp))}return res}).catch(()=>caches.match(r,{ignoreSearch:true}).then(m=>m||(r.mode==="navigate"?caches.match("index.html"):Response.error()))));
});
