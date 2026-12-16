/* Komponen navigasi bawah bersama untuk seluruh halaman peserta */
(()=>{
 const items=[
  {id:"home",label:"Beranda",href:"./dashboard.html",icon:'<path d="m3 10 9-7 9 7"/><path d="M5 9v11h14V9M9 20v-6h6v6"/>'},
  {id:"tryout",label:"Tryout",href:"./simulasi.html",icon:'<rect x="5" y="3" width="14" height="18" rx="2"/><path d="M9 7h6M9 11h6M9 15h2"/><path d="m14 15 1.5 1.5L19 13"/>'},
  {id:"stats",label:"Statistik",href:"./statistik.html",icon:'<path d="M4 20V10M10 20V4M16 20v-7M22 20H2"/>'},
  {id:"account",label:"Akun",href:"./profile.html",icon:'<circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/>'}
 ];
 const path=location.pathname.toLowerCase();
 const next=new URLSearchParams(location.search).get("next")||"";
 const active=path.endsWith("/simulasi.html")|| (path.endsWith("/peserta.html")&&next.includes("simulasi.html"))?"tryout":path.endsWith("/statistik.html")||(path.endsWith("/peserta.html")&&next.includes("statistik.html"))?"stats":(path.endsWith("/settings.html")||path.endsWith("/profile.html")||(path.endsWith("/peserta.html")&&(next.includes("profile.html")||next.includes("settings.html"))))?"account":"home";
 const nav=document.createElement("nav");nav.className="bs-bottom-nav";nav.setAttribute("aria-label","Navigasi utama");
 nav.innerHTML=items.map(x=>'<a href="'+x.href+'"'+(x.id===active?' aria-current="page" class="active"':'')+'><svg viewBox="0 0 24 24" aria-hidden="true">'+x.icon+'</svg><span>'+x.label+'</span></a>').join("");
 document.body.appendChild(nav);
})();