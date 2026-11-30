const mysql = require('mysql2');

const db = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD !== undefined ? process.env.DB_PASSWORD : '',
    database: process.env.DB_NAME || 'logbook_tk',
    dateStrings: true, // Mengembalikan tipe DATE/DATETIME sebagai string langsung agar tidak bergeser zona waktu
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0,
    enableKeepAlive: true,
    keepAliveInitialDelay: 10000
});

// Test koneksi awal
db.getConnection((err, connection) => {
    if (err) {
        console.error('Koneksi database gagal:', err.message);
        return;
    }
    console.log('Database berhasil terhubung via Connection Pool! 🚀');
    connection.release();
});

module.exports = db;