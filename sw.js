const CACHE_NAME = 'eggnovel-v7.0.0';
const STATIC_ASSETS = [
  './assets/icon-192.png',
  './assets/icon-512.png',
  './assets/bg-rain.jpg',
  './assets/bg-ink.jpg',
  './assets/bg-cassette.jpg'
];
const CORE_ASSETS = ['./', './index.html', './manifest.json', ...STATIC_ASSETS];

self.addEventListener('install', (e) => {
  e.waitUntil(caches.open(CACHE_NAME).then((c) => c.addAll(CORE_ASSETS)));
  self.skipWaiting();
});
self.addEventListener('activate', (e) => {
  e.waitUntil(caches.keys().then((ks) => Promise.all(ks.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))));
  self.clients.claim();
});
self.addEventListener('fetch', (e) => {
  const url = new URL(e.request.url);
  if (url.origin !== self.location.origin) return;
  if (url.pathname.includes('/assets/')) {
    e.respondWith(
      caches.match(e.request).then((cached) => cached || fetch(e.request).then((res) => {
        if (res && res.status === 200) {
          const cl = res.clone();
          caches.open(CACHE_NAME).then((c) => c.put(e.request, cl));
        }
        return res;
      }))
    );
    return;
  }
  e.respondWith(
    fetch(e.request).then((res) => {
      if (res && res.status === 200) {
        const cl = res.clone();
        caches.open(CACHE_NAME).then((c) => c.put(e.request, cl));
      }
      return res;
    }).catch(() => caches.match(e.request))
  );
});
