SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `absensi`;
CREATE TABLE `absensi` (
  `id_absensi` int NOT NULL AUTO_INCREMENT,
  `id_anak` int NOT NULL,
  `id_kelas` int NOT NULL,
  `tanggal` date NOT NULL,
  `status` enum('Hadir','Sakit','Izin','Alpa') NOT NULL DEFAULT 'Hadir',
  `keterangan` varchar(255) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_absensi`),
  UNIQUE KEY `unique_absensi_anak_harian` (`id_anak`,`tanggal`),
  KEY `id_kelas` (`id_kelas`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`id_anak`) REFERENCES `anak` (`id_anak`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_ibfk_2` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `absensi` (`id_absensi`, `id_anak`, `id_kelas`, `tanggal`, `status`, `keterangan`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-11-24', 'Hadir', NULL, 1, '2026-11-24 21:07:01', '2026-11-24 21:07:01'),
(2, 2, 1, '2026-11-24', 'Sakit', 'Demam flu', 1, '2026-11-24 21:07:01', '2026-11-24 21:07:01'),
(3, 2, 1, '2026-11-29', 'Sakit', 'saki demam', 2, '2026-11-29 12:15:07', '2026-11-29 12:15:07'),
(4, 1, 1, '2026-11-29', 'Hadir', NULL, 2, '2026-11-29 12:15:07', '2026-11-29 12:15:07'),
(5, 4, 2, '2026-11-29', 'Hadir', NULL, 2, '2026-11-29 12:15:14', '2026-11-29 12:15:14'),
(6, 3, 2, '2026-11-29', 'Hadir', NULL, 2, '2026-11-29 12:15:14', '2026-11-29 12:15:14'),
(7, 5, 2, '2026-11-29', 'Hadir', NULL, 2, '2026-11-29 12:15:14', '2026-11-29 12:15:14');

DROP TABLE IF EXISTS `anak`;
CREATE TABLE `anak` (
  `id_anak` int NOT NULL AUTO_INCREMENT,
  `nama_lengkap` varchar(100) NOT NULL,
  `nama_panggilan` varchar(50) DEFAULT NULL,
  `nisn` varchar(20) NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `id_kelas` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_anak`),
  UNIQUE KEY `nisn` (`nisn`),
  KEY `id_kelas` (`id_kelas`),
  CONSTRAINT `anak_ibfk_1` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `anak` (`id_anak`, `nama_lengkap`, `nama_panggilan`, `nisn`, `jenis_kelamin`, `tanggal_lahir`, `id_kelas`, `created_at`, `updated_at`) VALUES
(1, 'Muhammad Fatih', 'fatih', '2026001', 'L', '2020-01-15', 1, '2026-10-15 13:43:10', '2026-11-13 09:13:43'),
(2, 'Aisyah Putri', 'aisyah', '2026002', 'P', '2020-05-20', 1, '2026-10-15 13:43:10', '2026-11-13 09:13:43'),
(3, 'Merin Putri', 'Merin', '0089123897', 'P', '2020-08-10', 2, '2026-11-04 11:07:46', '2026-11-13 09:13:44'),
(4, 'aliyyah azzahra', 'alya', '002345789', 'P', '2020-11-25', 2, '2026-11-09 10:40:59', '2026-11-13 09:13:44'),
(5, 'Muhammad Ali', 'Ali', '001234476', 'L', '2026-11-13', 2, '2026-11-13 09:48:55', '2026-11-13 09:48:55');

DROP TABLE IF EXISTS `catatan_anak`;
CREATE TABLE `catatan_anak` (
  `id_catatan` int NOT NULL AUTO_INCREMENT,
  `id_logbook` int NOT NULL,
  `id_anak` int NOT NULL,
  `catatan` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_catatan`),
  UNIQUE KEY `unique_catatan_anak_harian` (`id_logbook`,`id_anak`),
  KEY `id_anak` (`id_anak`),
  CONSTRAINT `catatan_anak_ibfk_1` FOREIGN KEY (`id_logbook`) REFERENCES `logbook` (`id_logbook`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `catatan_anak_ibfk_2` FOREIGN KEY (`id_anak`) REFERENCES `anak` (`id_anak`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `catatan_anak` (`id_catatan`, `id_logbook`, `id_anak`, `catatan`, `created_at`, `updated_at`) VALUES
(4, 2, 2, 'heba', '2026-11-13 13:39:21', '2026-11-13 13:39:37'),
(5, 2, 1, 'bgs', '2026-11-13 14:00:33', '2026-11-13 14:00:33');

DROP TABLE IF EXISTS `dokumentasi`;
CREATE TABLE `dokumentasi` (
  `id_dokumentasi` int NOT NULL AUTO_INCREMENT,
  `id_logbook` int NOT NULL,
  `id_anak` int DEFAULT NULL,
  `file_foto` varchar(255) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_dokumentasi`),
  KEY `id_logbook` (`id_logbook`),
  KEY `id_anak` (`id_anak`),
  CONSTRAINT `dokumentasi_ibfk_1` FOREIGN KEY (`id_logbook`) REFERENCES `logbook` (`id_logbook`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `dokumentasi_ibfk_2` FOREIGN KEY (`id_anak`) REFERENCES `anak` (`id_anak`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `dokumentasi` (`id_dokumentasi`, `id_logbook`, `id_anak`, `file_foto`, `keterangan`, `created_at`) VALUES
(9, 2, NULL, 'doc-1792230549591-webcam-toy-photo3.jpg', NULL, '2026-10-17 16:49:09');

DROP TABLE IF EXISTS `jadwal`;
CREATE TABLE `jadwal` (
  `id_jadwal` int NOT NULL AUTO_INCREMENT,
  `id_kelas` int NOT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu') NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `kegiatan` varchar(150) NOT NULL,
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_jadwal`),
  KEY `id_kelas` (`id_kelas`),
  CONSTRAINT `jadwal_ibfk_1` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `jadwal` (`id_jadwal`, `id_kelas`, `hari`, `jam_mulai`, `jam_selesai`, `kegiatan`, `keterangan`, `created_at`, `updated_at`) VALUES
(11, 1, 'Selasa', '08:00:00', '08:30:00', 'Senam Pagi Ceria', 'Halaman sekolah', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(12, 1, 'Selasa', '08:30:00', '09:30:00', 'Mewarnai & Menggambar', 'Pengenalan bentuk & warna', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(15, 2, 'Selasa', '08:00:00', '08:30:00', 'Senam Pagi Ceria', 'Halaman sekolah', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(19, 1, 'Rabu', '08:00:00', '08:30:00', 'Berdoa & Murajaah Surat Pendek', 'Hafalan Al-Ikhlas & An-Nas', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(20, 1, 'Rabu', '08:30:00', '09:30:00', 'Berhitung Menyenangkan', 'Menggunakan kancing angka', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(23, 2, 'Rabu', '08:00:00', '08:30:00', 'Berdoa & Murajaah Hafalan', 'Surat pendek & doa harian', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(27, 1, 'Kamis', '08:00:00', '08:45:00', 'Praktek Kemandirian', 'Pembiasaan adab harian', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(28, 1, 'Kamis', '08:45:00', '09:45:00', 'Kreativitas Origami', 'Membuat burung & perahu', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(31, 2, 'Kamis', '08:00:00', '08:45:00', 'Eksplorasi Lingkungan & Alam', 'Mengenal tanaman sekolah', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(32, 2, 'Kamis', '08:45:00', '09:45:00', 'Prakarya & Keterampilan Tangan', 'Membuat kreasi daur ulang', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(35, 1, 'Jumat', '08:00:00', '08:45:00', 'Pembiasaan Ibadah & Wudhu', 'Praktek sholat dhuha ceria', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(36, 1, 'Jumat', '08:45:00', '09:45:00', 'Infaq & Kisah Sahabat Nabi', 'Karakter berbagi sesama', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(39, 2, 'Jumat', '08:00:00', '08:45:00', 'Praktik Ibadah & Tata Krama', 'Sholat dhuha & akhlak mulia', '2026-10-24 11:26:38', '2026-10-24 11:26:38'),
(43, 1, 'Senin', '07:35:00', '12:46:00', 'matematika', NULL, '2026-10-24 11:46:49', '2026-10-24 11:46:49');

DROP TABLE IF EXISTS `kegiatan_logbook`;
CREATE TABLE `kegiatan_logbook` (
  `id_kegiatan` int NOT NULL AUTO_INCREMENT,
  `id_logbook` int NOT NULL,
  `kategori` varchar(100) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `deskripsi` text NOT NULL,
  `urutan` int DEFAULT '0',
  PRIMARY KEY (`id_kegiatan`),
  KEY `id_logbook` (`id_logbook`),
  CONSTRAINT `kegiatan_logbook_ibfk_1` FOREIGN KEY (`id_logbook`) REFERENCES `logbook` (`id_logbook`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `kegiatan_logbook` (`id_kegiatan`, `id_logbook`, `kategori`, `judul`, `deskripsi`, `urutan`) VALUES
(5, 2, 'Kognitif', 'Menghitung benda di sekitar kelas', 'Belajar menghitung jumlah meja, kursi, dan pensil warna dari angka 1 sampai 10.', 0),
(6, 2, 'Sosial Emosional', 'Bekerjasama menyusun balok', 'Bergantian dan saling membantu dalam merapikan mainan balok kayu.', 1),
(7, 2, 'Motorik Kasar', 'Permainan estafet balok', 'Berlari kecil memindahkan balok ke keranjang yang sesuai warnanya.', 2),
(8, 2, 'Bahasa', 'Menyebutkan angka dan warna', 'Mengeja nama angka dalam bahasa Indonesia dan bahasa Inggris.', 3),
(9, 3, 'Bahasa', 'Mengenal bunyi dan huruf awal', 'Menebak huruf awalan nama hewan dan benda yang ada di gambar peraga.', 0),
(10, 3, 'Nilai Agama & Moral', 'Berdoa sebelum belajar', 'Membaca doa pembuka dengan sikap yang tertib dan khidmat.', 1),
(11, 3, 'Kognitif', 'Mencocokkan kartu huruf', 'Mencocokkan kartu huruf besar dan kecil secara berkelompok.', 2),
(12, 3, 'Seni', 'Mewarnai huruf alfabet', 'Mewarnai cetakan huruf menggunakan krayon warna-warni.', 3);

DROP TABLE IF EXISTS `kelas`;
CREATE TABLE `kelas` (
  `id_kelas` int NOT NULL AUTO_INCREMENT,
  `nama_kelas` varchar(50) NOT NULL,
  `tahun_ajaran` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_kelas`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`, `tahun_ajaran`, `created_at`) VALUES
(1, 'TK A', '2026/2027', '2026-10-03 21:17:25'),
(2, 'TK B', '2026/2027', '2026-10-03 21:17:25');

DROP TABLE IF EXISTS `logbook`;
CREATE TABLE `logbook` (
  `id_logbook` int NOT NULL AUTO_INCREMENT,
  `id_kelas` int NOT NULL,
  `tanggal` date NOT NULL,
  `created_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_logbook`),
  UNIQUE KEY `unique_logbook_harian` (`id_kelas`,`tanggal`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `logbook_ibfk_1` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `logbook_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id_user`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `logbook` (`id_logbook`, `id_kelas`, `tanggal`, `created_by`, `created_at`, `updated_at`) VALUES
(2, 1, '2026-10-08', 1, '2026-10-15 13:01:25', '2026-10-15 13:01:25'),
(3, 1, '2026-10-07', 1, '2026-10-15 13:01:25', '2026-10-15 13:01:25');

DROP TABLE IF EXISTS `menu_makan`;
CREATE TABLE `menu_makan` (
  `id_menu` int NOT NULL AUTO_INCREMENT,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat') NOT NULL,
  `menu` varchar(150) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_menu`),
  UNIQUE KEY `hari` (`hari`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `menu_makan` (`id_menu`, `hari`, `menu`, `keterangan`, `foto`) VALUES
(1, 'Senin', 'Chicken Katsu', 'Nasi + Chicken Katsu + Sop Sayur', 'doc-1794194759486-ciken_katsu.jpg'),
(2, 'Selasa', 'Oreg Tempe Manis', 'Nasi + Oreg Tempe + Sayur Bayam', 'doc-1794194767396-oreg_tempe.webp'),
(3, 'Rabu', 'Sop Bening Bakso', 'Nasi + Sop Sayur Bakso Telur', 'doc-1794202716474-sop-sayur.jpg'),
(4, 'Kamis', 'Jamur Krispi Gurih', 'Nasi + Jamur Krispi + Sayur Asem', 'doc-1794202727211-jamur.jpg'),
(5, 'Jumat', 'Tempe & Telur Karage', 'Nasi + Tempe Telur Karage + Buah', 'doc-1794202736176-karage.jpg');

DROP TABLE IF EXISTS `pengumuman`;
CREATE TABLE `pengumuman` (
  `id_pengumuman` int NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) NOT NULL,
  `kategori` enum('Penting','Agenda','Libur','Prestasi','Umum') DEFAULT 'Umum',
  `isi` text NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `penulis` varchar(100) DEFAULT 'Admin TK Siber',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_pengumuman`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `pengumuman` (`id_pengumuman`, `judul`, `kategori`, `isi`, `foto`, `tanggal`, `penulis`, `created_at`, `updated_at`) VALUES
(1, 'Penerimaan Peserta Didik Baru (PPDB) T.A 2026/2027 Dibuka', 'Penting', 'TK Siber UINSSC resmi membuka pendaftaran peserta didik baru untuk tahun ajaran 2026/2027. Kuota terbatas untuk kelompok belajar TK A dan TK B. Orang tua dapat mengambil formulir fisik di kantor administrasi atau menghubungi hotline sekolah.', NULL, '2026-10-22', 'Admin TK Siber', '2026-10-24 22:27:56', '2026-10-24 22:27:56'),
(2, 'Agenda Senam Ceria & Pemeriksaan Gigi Bersama Puskesmas', 'Agenda', 'Dalam rangka menjaga kesehatan dan kebugaran anak, pada hari Jumat mendatang akan diadakan kegiatan senam bersama dilanjutkan pemeriksaan kesehatan gigi rutin. Mohon anak-anak mengenakan seragam olahraga.', NULL, '2026-10-27', 'Admin TK Siber', '2026-10-24 22:27:56', '2026-11-09 10:26:28'),
(3, 'Selamat! Ananda Juara 1 Lomba Mewarnai Tingkat Gugus Paud', 'Prestasi', 'Alhamdulillah, selamat dan sukses kepada ananda perwakilan TK B yang berhasil meraih Juara 1 dalam Festival Kreativitas Anak Usia Dini tingkat gugus. Semoga menjadi motivasi bagi teman-teman lainnya!', NULL, '2026-10-18', 'Admin TK Siber', '2026-10-24 22:27:56', '2026-10-24 22:27:56'),
(4, 'Pemberitahuan Kegiatan Libur Bersama Akhir Pekan Panjang', 'Libur', 'Diberitahukan kepada seluruh bapak/ibu wali murid bahwa kegiatan pembelajaran tatap muka akan diliburkan sesuai kalender pendidikan nasional dan aktif kembali seperti biasa pada hari Senin berikutnya.', NULL, '2026-10-14', 'Admin TK Siber', '2026-10-24 22:27:56', '2026-10-24 22:27:56');

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','guru','orang_tua') NOT NULL,
  `id_anak` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `username` (`username`),
  KEY `id_anak` (`id_anak`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`id_anak`) REFERENCES `anak` (`id_anak`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `users` (`id_user`, `username`, `password`, `role`, `id_anak`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2b$10$YWXPOxAcfyy7vhAIOcRv7.w4j0zzkpCyrdh2.IH40bDNq0foSrrW6', 'admin', NULL, '2026-10-09 20:51:48', '2026-10-09 20:51:48'),
(2, 'guru', '$2b$10$JFVvY0pFwig26snl/ELE2ugXIONS0SZ2xUhQdC120Tw6ibE94gWA.', 'guru', NULL, '2026-10-11 11:23:04', '2026-10-11 11:23:04'),
(3, 'fatih', '$2b$10$ex4eMKP7SwU/0ovmHtkj.OnbgknWMNOiyZzVxkOm.ahD4Or7GOdei', 'orang_tua', 1, '2026-10-19 15:13:58', '2026-11-13 09:13:43'),
(4, 'aisyah', '$2b$10$KS9MKdLjGGwcWIShIOIXmOD76jghh1iFj733RpB.S3qFOkuTJEyxK', 'orang_tua', 2, '2026-10-24 22:42:27', '2026-11-13 09:13:44'),
(5, 'merin', '$2b$10$Wt4hnB4dynm3JQEkWo3Tv.10v39w.u.5f15bUdqqy5B2E7rrd5zom', 'orang_tua', 3, '2026-11-04 11:07:46', '2026-11-13 09:13:44'),
(6, 'alya', '$2b$10$5vb.QfL3FugH8kC5BaHiruNERyQBo1APMemLoKNXS0fXjjVhQ5sjm', 'orang_tua', 4, '2026-11-09 10:40:59', '2026-11-13 09:13:44'),
(7, 'ali', '$2b$10$Pv344QfIW1m7COzadg8ob.6ULjOfzKKPvc5fRcveBgEuqgOZt0H8.', 'orang_tua', 5, '2026-11-13 09:48:55', '2026-11-13 09:48:55');

SET FOREIGN_KEY_CHECKS = 1;
