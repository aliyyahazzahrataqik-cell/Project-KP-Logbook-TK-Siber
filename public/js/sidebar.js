/**
 * LABSMART - Labschool Management and Academic Record Technology
 * UNIFIED SIDEBAR & USER SESSION MANAGER
 * Menjamin keseragaman navigasi, ikon lengkap, warna, logo, dan hak akses di seluruh halaman.
 */

(function initMobileNavigation() {
    function setup() {
        const sidebar = document.querySelector('.sidebar');
        if (!sidebar) return;

        // 1. Inject mobile topbar jika belum ada
        if (!document.getElementById('mobile-topbar')) {
            const topbar = document.createElement('header');
            topbar.id = 'mobile-topbar';
            topbar.className = 'mobile-topbar';
            topbar.innerHTML = `
                <div class="mobile-topbar-left">
                    <button type="button" class="mobile-menu-btn" id="mobile-menu-toggle" aria-label="Buka menu navigasi">
                        <i class="fa-solid fa-bars"></i>
                    </button>
                    <div class="mobile-topbar-brand">
                        <img src="/assets/Logo_TK.png" alt="Logo LABSMART" onerror="this.src='https://ui-avatars.com/api/?name=LABSMART&background=18302b&color=fff'">
                        <div class="mobile-topbar-brand-text">
                            <strong>LABSMART</strong>
                            <span id="mobile-topbar-sub">Sistem Sekolah</span>
                        </div>
                    </div>
                </div>
                <div class="mobile-topbar-avatar" id="mobile-topbar-avatar" title="Profil Pengguna">U</div>
            `;
            document.body.insertBefore(topbar, document.body.firstChild);
        }

        // 2. Inject backdrop drawer jika belum ada
        let backdrop = document.getElementById('sidebar-backdrop');
        if (!backdrop) {
            backdrop = document.createElement('div');
            backdrop.id = 'sidebar-backdrop';
            backdrop.className = 'sidebar-backdrop';
            document.body.appendChild(backdrop);
        }

        // 3. Inject tombol tutup di dalam .sidebar-brand jika belum ada
        const brandEl = sidebar.querySelector('.sidebar-brand');
        if (brandEl && !brandEl.querySelector('.sidebar-close-btn')) {
            const closeBtn = document.createElement('button');
            closeBtn.type = 'button';
            closeBtn.className = 'sidebar-close-btn';
            closeBtn.setAttribute('aria-label', 'Tutup menu navigasi');
            closeBtn.innerHTML = '<i class="fa-solid fa-xmark"></i>';
            closeBtn.addEventListener('click', closeDrawer);
            brandEl.appendChild(closeBtn);
        }

        function openDrawer() {
            sidebar.classList.add('mobile-open');
            backdrop.classList.add('active');
            document.body.classList.add('mobile-drawer-open');
        }

        function closeDrawer() {
            sidebar.classList.remove('mobile-open');
            backdrop.classList.remove('active');
            document.body.classList.remove('mobile-drawer-open');
        }

        const toggleBtn = document.getElementById('mobile-menu-toggle');
        if (toggleBtn && !toggleBtn.dataset.bound) {
            toggleBtn.dataset.bound = '1';
            toggleBtn.addEventListener('click', function() {
                if (sidebar.classList.contains('mobile-open')) {
                    closeDrawer();
                } else {
                    openDrawer();
                }
            });
        }

        if (!backdrop.dataset.bound) {
            backdrop.dataset.bound = '1';
            backdrop.addEventListener('click', closeDrawer);
        }

        if (!sidebar.dataset.bound) {
            sidebar.dataset.bound = '1';
            sidebar.addEventListener('click', function(e) {
                if (e.target.closest('.menu-item')) {
                    closeDrawer();
                }
            });
        }

        window.addEventListener('resize', function() {
            if (window.innerWidth > 900) {
                closeDrawer();
            }
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', setup);
    } else {
        setup();
    }
    window.__setupMobileSidebar = setup;
})();

window.renderAppSidebar = async function(activeKey) {
    if (window.__setupMobileSidebar) window.__setupMobileSidebar();
    try {
        const res = await fetch('/api/me', { cache: 'no-store' });
        if (!res.ok) {
            window.location.replace('/login');
            return null;
        }

        const user = await res.json();
        const role = user.role;
        const uname = user.username || (role === 'admin' ? 'Administrator' : 'Guru');

        // Update User Name & Inisial di Header
        const nameEls = document.querySelectorAll('#user-display-name, #user-name');
        nameEls.forEach(el => el.textContent = uname);

        const avatarEls = document.querySelectorAll('#avatar-initial, #user-avatar, #mobile-topbar-avatar');
        avatarEls.forEach(el => el.textContent = uname.charAt(0).toUpperCase());

        const mobileSubEl = document.getElementById('mobile-topbar-sub');
        if (mobileSubEl) {
            if (role === 'admin') mobileSubEl.textContent = 'Panel Administrator';
            else if (role === 'guru') mobileSubEl.textContent = 'Ruang Pendidik';
            else if (role === 'orang_tua') mobileSubEl.textContent = 'Portal Orang Tua';
        }

        const roleEls = document.querySelectorAll('#user-role-label, .profile-role');
        roleEls.forEach(el => {
            if (role === 'admin') el.innerHTML = '<i class="fa-solid fa-shield-halved" style="color:#124b3c; margin-right:4px;"></i> Administrator · Online';
            else if (role === 'guru') el.innerHTML = '<i class="fa-solid fa-chalkboard-user" style="color:#124b3c; margin-right:4px;"></i> Guru · Online';
            else if (role === 'orang_tua') el.innerHTML = '<i class="fa-solid fa-hands-holding-child" style="color:#124b3c; margin-right:4px;"></i> Orang Tua · Online';
        });

        // Update Subtitle Brand Sidebar dengan Ikon
        const brandSubEls = document.querySelectorAll('.sidebar-brand p, .sidebar-brand .brand-text p, #sidebar-role-label');
        brandSubEls.forEach(el => {
            if (role === 'admin') el.innerHTML = '<i class="fa-solid fa-shield-halved" style="margin-right: 4px; font-size: 10px;"></i> Panel Administrator';
            else if (role === 'guru') el.innerHTML = '<i class="fa-solid fa-chalkboard-user" style="margin-right: 4px; font-size: 10px;"></i> Ruang Pendidik';
            else if (role === 'orang_tua') el.innerHTML = '<i class="fa-solid fa-hands-holding-child" style="margin-right: 4px; font-size: 10px;"></i> Portal Orang Tua';
        });

        // Update Menu Navigasi Sidebar
        const navEl = document.getElementById('sidebar-nav') || document.querySelector('.sidebar-menu');
        if (navEl) {
            let menuHtml = '';

            if (role === 'admin') {
                // Admin memiliki akses penuh ke seluruh manajemen sistem
                menuHtml = `
                    <span class="sidebar-section"><i class="fa-solid fa-layer-group"></i> Menu Utama</span>
                    <a href="/dashboard-admin" class="menu-item ${activeKey === 'dashboard' ? 'active' : ''}">
                        <i class="fa-solid fa-gauge-high"></i> Dashboard
                    </a>
                    <a href="/kelola-akun" class="menu-item ${activeKey === 'kelola-akun' ? 'active' : ''}">
                        <i class="fa-solid fa-users-gear"></i> Kelola Akun
                    </a>
                    <a href="/kelola-pengumuman" class="menu-item ${activeKey === 'kelola-pengumuman' ? 'active' : ''}">
                        <i class="fa-solid fa-bullhorn"></i> Kelola Pengumuman
                    </a>
                    <a href="/kelola-menu" class="menu-item ${activeKey === 'kelola-menu' ? 'active' : ''}">
                        <i class="fa-solid fa-utensils"></i> Kelola Menu
                    </a>
                    <span class="sidebar-section"><i class="fa-solid fa-graduation-cap"></i> Akademik</span>
                    <a href="/kelola-kelas" class="menu-item ${activeKey === 'kelola-kelas' ? 'active' : ''}">
                        <i class="fa-solid fa-chalkboard"></i> Kelola Kelas
                    </a>
                    <a href="/kelola-anak" class="menu-item ${activeKey === 'kelola-anak' ? 'active' : ''}">
                        <i class="fa-solid fa-children"></i> Kelola Anak
                    </a>
                    <a href="/kelola-absensi" class="menu-item ${activeKey === 'kelola-absensi' ? 'active' : ''}">
                        <i class="fa-solid fa-clipboard-user"></i> Kelola Absensi
                    </a>
                    <a href="/kelola-jadwal" class="menu-item ${activeKey === 'kelola-jadwal' ? 'active' : ''}">
                        <i class="fa-solid fa-calendar-days"></i> Kelola Jadwal
                    </a>
                    <a href="/kelola-logbook" class="menu-item ${activeKey === 'kelola-logbook' ? 'active' : ''}">
                        <i class="fa-solid fa-book-bookmark"></i> Kelola Logbook
                    </a>
                `;
            } else if (role === 'guru') {
                // Guru: fokus pengajaran dan logbook siswa
                menuHtml = `
                    <span class="sidebar-section"><i class="fa-solid fa-chalkboard-user"></i> Menu Guru</span>
                    <a href="/dashboard-guru" class="menu-item ${activeKey === 'dashboard' ? 'active' : ''}">
                        <i class="fa-solid fa-house"></i> Dashboard
                    </a>
                    <a href="/kelola-kelas" class="menu-item ${activeKey === 'kelola-kelas' ? 'active' : ''}">
                        <i class="fa-solid fa-chalkboard"></i> Kelola Kelas
                    </a>
                    <a href="/kelola-anak" class="menu-item ${activeKey === 'kelola-anak' ? 'active' : ''}">
                        <i class="fa-solid fa-children"></i> Kelola Anak
                    </a>
                    <a href="/kelola-absensi" class="menu-item ${activeKey === 'kelola-absensi' ? 'active' : ''}">
                        <i class="fa-solid fa-clipboard-user"></i> Kelola Absensi
                    </a>
                    <a href="/kelola-jadwal" class="menu-item ${activeKey === 'kelola-jadwal' ? 'active' : ''}">
                        <i class="fa-solid fa-calendar-days"></i> Kelola Jadwal
                    </a>
                    <a href="/kelola-menu" class="menu-item ${activeKey === 'kelola-menu' ? 'active' : ''}">
                        <i class="fa-solid fa-utensils"></i> Kelola Menu
                    </a>
                    <a href="/kelola-logbook" class="menu-item ${activeKey === 'kelola-logbook' ? 'active' : ''}">
                        <i class="fa-solid fa-book-bookmark"></i> Kelola Logbook
                    </a>
                `;
            } else if (role === 'orang_tua') {
                menuHtml = `
                    <span class="sidebar-section"><i class="fa-solid fa-layer-group"></i> Menu Utama</span>
                    <a href="/dashboard-ortu" class="menu-item ${activeKey === 'dashboard' ? 'active' : ''}">
                        <i class="fa-solid fa-house"></i> Dashboard
                    </a>
                `;
            }

            navEl.innerHTML = menuHtml;
        }

        return user;
    } catch(err) {
        console.error('Gagal inisialisasi sidebar:', err);
        return null;
    }
};

// Fungsi Logout Universal & Bersih
window.keluarAplikasi = function(e) {
    if (e) e.preventDefault();
    try {
        sessionStorage.clear();
        localStorage.clear();
        sessionStorage.setItem('kpalya_logged_out', 'true');
    } catch(err) {}
    window.location.href = '/logout';
};

// Cegah bfcache setelah logout
window.addEventListener('pageshow', async function(event) {
    if (event.persisted || sessionStorage.getItem('kpalya_logged_out') === 'true') {
        try {
            const r = await fetch('/api/me', { cache: 'no-store' });
            if (!r.ok) window.location.replace('/login');
        } catch(e) {
            window.location.replace('/login');
        }
    }
});

// ===================== AUTO-LOGOUT INACTIVITY TIMER (30 MENIT) =====================
(function() {
    const INACTIVITY_TIMEOUT_MS = 30 * 60 * 1000; // 30 menit
    const CHECK_INTERVAL_MS = 10 * 1000; // Cek setiap 10 detik
    const STORAGE_KEY = 'labsmart_last_activity';

    function updateActivity() {
        try {
            localStorage.setItem(STORAGE_KEY, Date.now().toString());
        } catch(e) {}
    }

    // Inisialisasi waktu aktivitas saat script dimuat
    updateActivity();

    // Pantau berbagai interaksi user (klik, ketik, gerakan mouse, scroll, sentuhan layar)
    const activityEvents = ['mousemove', 'mousedown', 'keydown', 'touchstart', 'scroll', 'click'];
    let throttleTimer = null;
    function handleUserActivity() {
        if (!throttleTimer) {
            throttleTimer = setTimeout(() => {
                updateActivity();
                throttleTimer = null;
            }, 3000); // Throttle 3 detik agar hemat performa
        }
    }

    activityEvents.forEach(evt => {
        window.addEventListener(evt, handleUserActivity, { passive: true });
    });

    // Pengecekan berkala: jika sudah 30 menit tanpa aktivitas, otomatis logout
    setInterval(() => {
        try {
            const lastStr = localStorage.getItem(STORAGE_KEY);
            if (!lastStr) {
                updateActivity();
                return;
            }
            const last = parseInt(lastStr, 10);
            const now = Date.now();
            if (now - last >= INACTIVITY_TIMEOUT_MS) {
                // Hapus penanda aktivitas & session lokal
                localStorage.removeItem(STORAGE_KEY);
                sessionStorage.clear();
                sessionStorage.setItem('kpalya_logged_out', 'true');

                // Request logout ke server dan arahkan ke login dengan pemberitahuan
                fetch('/logout', { method: 'POST' }).finally(() => {
                    window.location.replace('/login?error=' + encodeURIComponent('Sesi Anda telah berakhir otomatis karena tidak ada aktivitas selama 30 menit. Silakan masuk kembali.'));
                });
            }
        } catch(e) {}
    }, CHECK_INTERVAL_MS);
})();
