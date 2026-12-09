-- Jalankan seluruh file ini melalui Supabase Dashboard > SQL Editor.
create table if not exists public.layanan (
    id integer primary key,
    kategori text not null,
    judul text not null,
    deskripsi text not null,
    harga text not null,
    durasi text not null,
    fitur text[] not null default '{}'
);

alter table public.layanan enable row level security;

drop policy if exists "Layanan dapat dibaca publik" on public.layanan;
create policy "Layanan dapat dibaca publik"
    on public.layanan
    for select
    to anon, authenticated
    using (true);

grant select on public.layanan to anon, authenticated;

insert into public.layanan (id, kategori, judul, deskripsi, harga, durasi, fitur)
values
    (1, 'Enterprise System', 'Pengembangan Sistem ERP (Enterprise Resource Planning)',
     'Solusi perangkat lunak terintegrasi untuk mengotomatiskan proses bisnis inti perusahaan Anda. Mengurangi kesalahan input manual dan mempercepat pelaporan antar divisi secara real-time.',
     'Mulai Rp 25.000.000', '8 - 12 Minggu',
     array['Modul Finance & Accounting otomatis', 'Manajemen Inventaris & Gudang multi-cabang', 'Human Capital Management (HCM) & Payroll', 'Dashboard eksekutif berbasis web responsif']),
    (2, 'Cyber & Network Security', 'Audit Keamanan Jaringan & ISO 27001',
     'Layanan evaluasi menyeluruh terhadap celah keamanan pada infrastruktur server, aplikasi web, maupun jaringan internal kantor Anda guna mencegah kebocoran data sensitif.',
     'Mulai Rp 15.000.000', '2 - 4 Minggu',
     array['Vulnerability Assessment & Penetration Testing (VAPT)', 'Konfigurasi Next-Gen Firewall & VPN', 'Penyusunan dokumen Statement of Applicability (SoA)', 'Laporan mitigasi celah keamanan lengkap']),
    (3, 'Cloud Infrastructure', 'Migrasi & Manajemen Infrastruktur Cloud',
     'Membantu perusahaan beralih dari server fisik konvensional ke lingkungan cloud modern dengan skalabilitas tinggi dan efisiensi biaya operasional.',
     'Mulai Rp 10.000.000', '2 - 3 Minggu',
     array['Arsitektur AWS, Google Cloud, atau Alibaba Cloud', 'Otomatisasi backup database harian', 'Load balancing untuk trafik tinggi', 'Monitoring performa server 24 jam']),
    (4, 'Mobile Development', 'Pengembangan Aplikasi Mobile Android & iOS',
     'Membangun aplikasi mobile berkinerja tinggi dengan antarmuka modern yang ramah pengguna untuk kebutuhan operasional lapangan maupun pelanggan.',
     'Mulai Rp 18.000.000', '6 - 10 Minggu',
     array['Pengembangan Native Kotlin atau Cross-platform Flutter', 'Integrasi GPS, Kamera, dan Notifikasi Push', 'Koneksi REST API aman dengan enkripsi JWT', 'Bantuan publikasi ke Google Play Store & App Store']),
    (5, 'Data & Analytics', 'Business Intelligence & Data Analytics',
     'Mengolah tumpukan data transaksi perusahaan menjadi grafik interaktif yang mudah dipahami guna mendukung strategi pertumbuhan bisnis.',
     'Mulai Rp 12.500.000', '3 - 5 Minggu',
     array['Integrasi data dari berbagai database (MySQL, PostgreSQL, Excel)', 'Visualisasi interaktif menggunakan Power BI / Metabase', 'Prediksi tren penjualan berbasis histori data', 'Export laporan otomatis ke PDF dan Excel']),
    (6, 'IT Support & Maintenance', 'IT Managed Services 24/7',
     'Layanan pendampingan teknis penuh untuk memastikan seluruh perangkat lunak, jaringan, dan database perusahaan beroperasi tanpa hambatan setiap hari.',
     'Mulai Rp 5.000.000 / bulan', 'Kontrak Berkelanjutan',
     array['Helpdesk prioritas melalui tiket dan telepon', 'Patching keamanan sistem operasi dan aplikasi rutin', 'Optimasi kecepatan query database bulanan', 'Penanganan insiden darurat (Incident Response)'])
on conflict (id) do update set
    kategori = excluded.kategori,
    judul = excluded.judul,
    deskripsi = excluded.deskripsi,
    harga = excluded.harga,
    durasi = excluded.durasi,
    fitur = excluded.fitur;
