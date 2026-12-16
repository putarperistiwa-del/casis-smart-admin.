const CACHE_NAME = "bintara-smart-shell-v35";
const CACHE_PREFIX = "bintara-smart-";
const SHELL = [
  "./",
  "./index.html",
  "./dashboard.html",
  "./bottom-nav.css",
  "./app-theme.css",
  "./bottom-nav.js",
  "./belajar.html",
  "./aturan-seleksi.html",
  "./panduan-admin.html",
  "./settings.html",
  "./kebijakan-privasi.html",
  "./ketentuan-penggunaan.html",
  "./profile.html",
  "./statistik.html",
  "./peserta.html",
  "./latihan.html",
  "./simulasi.html",
  "./admin.html",
  "./admin-simulasi.html",
  "./manifest.webmanifest",
  "./icon.svg",
  "./assets/brand/logo-mark.svg",
  "./assets/brand/logo-horizontal.svg",
  "./assets/brand/favicon.svg",
  "./assets/brand/splash-screen.svg",
  "./assets/brand/app-icon-192.svg",
  "./assets/brand/app-icon-512.svg",
  "./assets/brand/avatar-default.svg",
  "./assets/brand/guide-mascot.svg",
  "./assets/rewards/xp-star.svg",
  "./assets/rewards/badge-konsisten.svg",
  "./assets/rewards/badge-akademik.svg",
  "./assets/rewards/badge-disiplin.svg",
  "./assets/rewards/badge-pemula.svg",
  "./assets/icon-academic.svg",
  "./assets/icon-psychology.svg",
  "./assets/icon-physical.svg",
  "./assets/icon-health.svg",
  "./assets/illustrations/academic.svg",
  "./assets/illustrations/psychology.svg",
  "./assets/illustrations/physical.svg",
  "./assets/illustrations/health.svg",
  "./assets/icon-academic.svg",
  "./assets/icon-physical.svg",
  "./assets/icon-psychology.svg",
  "./assets/icon-interview.svg",
  "./assets/icon-health.svg"
];

self.addEventListener("install", event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => cache.addAll(SHELL))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener("activate", event => {
  event.waitUntil(
    caches.keys()
      .then(keys => Promise.all(
        keys
          .filter(key => key.startsWith(CACHE_PREFIX) && key !== CACHE_NAME)
          .map(key => caches.delete(key))
      ))
      .then(() => self.clients.claim())
  );
});

self.addEventListener("fetch", event => {
  const request = event.request;
  if (request.method !== "GET" || new URL(request.url).origin !== self.location.origin) return;

  if (request.mode === "navigate") {
    event.respondWith(
      fetch(request).then(response => {
        if (response.ok && response.type === "basic") {
          const copy = response.clone();
          event.waitUntil(
            caches.open(CACHE_NAME).then(cache => cache.put(request, copy))
          );
        }
        return response;
      }).catch(() =>
        caches.match(request).then(hit => hit || caches.match("./index.html"))
      )
    );
  }
});
