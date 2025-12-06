// public/assets/js/app.js
// simple sidebar toggle for small screens
function toggleSidebar() {
   const s = document.getElementById("sidebar");
   if (!s) return;
   if (s.classList.contains("-translate-x-0")) s.classList.remove("-translate-x-0");
   else s.classList.add("-translate-x-0");
}
