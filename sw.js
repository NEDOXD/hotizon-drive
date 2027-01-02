// newest version when online, saved copy when offline
const CACHE='drive-v1',KEEP=/\.(html|js|mjs|json|webmanifest|png|jpg|glb|gltf|bin|hdr|wasm|woff2)$/i;
self.addEventListener('install',()=>self.skipWaiting());
self.addEventListener('activate',e=>e.waitUntil(clients.claim()));
self.addEventListener('fetch',e=>{const r=e.request,u=new URL(r.url);
if(r.method!=='GET'||!(r.mode==='navigate'||KEEP.test(u.pathname))||/youtube|googleapis\.com\/youtube/.test(u.href))return;
const key=r.mode==='navigate'?u.origin+u.pathname:r;
e.respondWith(fetch(r).then(res=>{if(res.ok){const copy=res.clone();e.waitUntil(caches.open(CACHE).then(c=>c.put(key,copy)))}return res}).catch(()=>caches.match(key).then(x=>x||Response.error())))});
