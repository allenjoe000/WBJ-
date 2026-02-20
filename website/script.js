/* ===== Shared JS for WBJ Ministries ===== */

// ── Navbar scroll effect ──
window.addEventListener('scroll', () => {
  document.querySelector('.navbar')?.classList.toggle('scrolled', window.scrollY > 60);
});

// ── Mobile hamburger toggle ──
document.addEventListener('DOMContentLoaded', () => {
  const hamburger = document.querySelector('.hamburger');
  const navLinks = document.querySelector('.nav-links');
  if (hamburger && navLinks) {
    hamburger.addEventListener('click', () => navLinks.classList.toggle('open'));
    navLinks.querySelectorAll('a').forEach(link =>
      link.addEventListener('click', () => navLinks.classList.remove('open'))
    );
  }

  // ── Mark active nav link ──
  const page = location.pathname.split('/').pop() || 'index.html';
  document.querySelectorAll('.nav-links a').forEach(a => {
    if (a.getAttribute('href') === page) a.classList.add('active');
  });

  // ── Scroll fade-up animation ──
  const observer = new IntersectionObserver(entries => {
    entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('visible'); });
  }, { threshold: 0.12 });
  document.querySelectorAll('.fade-up').forEach(el => observer.observe(el));
});

// ── Video Modal ──
function openVideo(videoId) {
  const overlay = document.getElementById('videoModal');
  const iframe = document.getElementById('videoFrame');
  if (!overlay || !iframe) return;
  iframe.src = `https://www.youtube.com/embed/${videoId}?autoplay=1&rel=0`;
  overlay.classList.add('active');
  document.body.style.overflow = 'hidden';
}

function closeVideo() {
  const overlay = document.getElementById('videoModal');
  const iframe = document.getElementById('videoFrame');
  if (!overlay || !iframe) return;
  iframe.src = '';
  overlay.classList.remove('active');
  document.body.style.overflow = '';
}

// Close modal on overlay click
document.addEventListener('click', e => {
  if (e.target.classList.contains('modal-overlay')) closeVideo();
});

// Close modal on Escape
document.addEventListener('keydown', e => { if (e.key === 'Escape') closeVideo(); });
