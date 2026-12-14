/* Komponen navigasi bawah bersama untuk seluruh halaman peserta */
(()=>{
 const items=[
  {id:"home",label:"Beranda",href:"./dashboard.html",icon:'<path d="m3 10 9-7 9 7"/><path d="M5 9v11h14V9M9 20v-6h6v6"/>'},
  {id:"tryout",label:"Tryout",href:"./simulasi.html",icon:'<rect x="5" y="3" width="14" height="18" rx="2"/><path d="M9 7h6M9 11h6M9 15h2"/><path d="m14 15 1.5 1.5L19 13"/>'},
  {id:"stats",label:"Statistik",href:"./statistik.html",icon:'<path d="M4 20V10M10 20V4M16 20v-7M22 20H2"/>'},
  {id:"settings",label:"Pengaturan",href:"./settings.html",icon:'<path d="M12 8.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 0 0 0-7Z"/><path d="m19.4 15 .1.1 1.4 1.1-1.4 2.4-1.7-.5a7.8 7.8 0 0 1-1.4.8l-.3 1.8h-2.8l-.3-1.8a7.8 7.8 0 0 1-1.4-.8l-1.7.5-1.4-2.4 1.4-1.1a7.4 7.4 0 0 1 0-1.8l-1.4-1.1 1.4-2.4 1.7.5a7.8 7.8 0 0 1 1.4-.8l.3-1.8h2.8l.3 1.8a7.8 7.8 0 0 1 1.4.8l1.7-.5 1.4 2.4-1.4 1.1a7.4 7.4 0 0 1 0 1.8Z"/>'}
  ,{id:"profile",label:"Profil",href:"./profile.html",icon:'<circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/>'}
 ];
 const path=location.pathname.toLowerCase();
 const active=path.endsWith("/simulasi.html")?"tryout":path.endsWith("/statistik.html")?"stats":path.endsWith("/settings.html")?"settings":path.endsWith("/profile.html")?"profile":"home";
 const nav=document.createElement("nav");nav.className="bs-bottom-nav";nav.setAttribute("aria-label","Navigasi utama");
 nav.innerHTML=items.map(x=>'<a href="'+x.href+'"'+(x.id===active?' aria-current="page" class="active"':'')+'><svg viewBox="0 0 24 24" aria-hidden="true">'+x.icon+'</svg><span>'+x.label+'</span></a>').join("");
 document.body.appendChild(nav);
})();