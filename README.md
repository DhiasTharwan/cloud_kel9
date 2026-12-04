# Kasir UMKM

Aplikasi kasir untuk berbagai UMKM (Usaha Mikro Kecil Menengah) menggunakan Laravel.

## Fitur

- Login dengan nama toko dan PIN 6 digit
- Dashboard kasir
- **Point of Sale (POS)** - Pembelian & manajemen keranjang
- **Payment Gateway** - Integrasi Xendit untuk pembayaran digital
  - Pembayaran Cash (Tunai)
  - Pembayaran Kartu Debit/Kredit
  - Pembayaran E-Wallet (GoPay, OVO, Dana, LinkAja)
- **Transaction History** - Riwayat transaksi
- **Inventory Management** - Manajemen stok produk
- **Supplier Management** - Manajemen supplier

## Instalasi

1. Clone repository
2. `composer install`
3. `cp .env.example .env`
4. `php artisan key:generate`
5. **Setup Xendit** (lihat SETUP-XENDIT.md)
6. `php artisan migrate`
7. `php artisan db:seed`
8. `php artisan serve`

## Login Sample

- Toko A: PIN 123456
- Toko B: PIN 654321

Akses aplikasi di http://localhost:8000

## Payment Gateway - Xendit

Aplikasi sudah terintegrasi dengan Xendit untuk payment gateway. 

### Quick Setup
1. Buka [dashboard.xendit.co](https://dashboard.xendit.co)
2. Copy API keys (Public & Secret)
3. Update di `.env`:
   ```
   XENDIT_PUBLIC_KEY=your_public_key
   XENDIT_SECRET_KEY=your_secret_key
   ```
4. Setup webhook di Xendit dashboard
5. Update `.env` dengan webhook token:
   ```
   XENDIT_WEBHOOK_TOKEN=your_webhook_token
   ```

Untuk detail lengkap, lihat **SETUP-XENDIT.md** dan **XENDIT-IMPLEMENTATION.md**

## Struktur Direktori

```
lokapos/
├── app/
│   ├── Http/Controllers/    - Controller (CashierController, dll)
│   ├── Models/              - Database Models
│   ├── Services/            - Business Logic (XenditPaymentService)
├── config/
│   └── xendit.php          - Config Xendit Payment Gateway
├── database/
│   ├── migrations/          - Database migrations
│   └── seeders/             - Database seeders
├── resources/
│   ├── views/               - Blade templates
│   ├── css/                 - CSS files
│   └── js/                  - JavaScript files
└── routes/
    └── web.php              - Web routes
```

## Dokumentasi

- [SETUP-XENDIT.md](./SETUP-XENDIT.md) - Setup guide untuk Xendit
- [XENDIT-IMPLEMENTATION.md](./XENDIT-IMPLEMENTATION.md) - Dokumentasi implementasi & API
- [Xendit Official Docs](https://docs.xendit.co)

## In order to ensure that the Laravel community is welcoming to all, please review and abide by the [Code of Conduct](https://laravel.com/docs/contributions#code-of-conduct).

## Security Vulnerabilities

If you discover a security vulnerability within Laravel, please send an e-mail to Taylor Otwell via [taylor@laravel.com](mailto:taylor@laravel.com). All security vulnerabilities will be promptly addressed.

## License

The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).

