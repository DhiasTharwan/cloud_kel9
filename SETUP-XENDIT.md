# Setup Xendit Payment Gateway

## Langkah-Langkah Setup

### 1. Dapatkan Kredensial Xendit
- Buka [dashboard.xendit.co](https://dashboard.xendit.co)
- Login atau buat akun baru
- Pergi ke menu **Development** (untuk testing) atau **Live** (untuk production)
- Copy **Public Key** dan **Secret Key**

### 2. Update File .env
Tambahkan kredensial Xendit ke file `.env`:

```bash
XENDIT_PUBLIC_KEY=xnd_public_development_your_key_here
XENDIT_SECRET_KEY=xnd_development_your_key_here
XENDIT_WEBHOOK_TOKEN=optional_webhook_token_here
```

### 3. Konfigurasi Webhook di Xendit Dashboard
Untuk menerima notifikasi pembayaran dari Xendit:

1. Buka Xendit Dashboard → **Settings** → **Webhooks**
2. Tambahkan URL webhook:
   ```
   https://yourdomain.com/xendit/webhook
   ```
3. Pilih event yang ingin diterima:
   - ✅ Invoice Paid
   - ✅ Invoice Expired
4. Salin **Webhook Token** dan masukkan ke `.env`:
   ```
   XENDIT_WEBHOOK_TOKEN=webhook_token_from_xendit
   ```

### 4. Metode Pembayaran yang Tersedia

#### Cash (Tunai)
- Pembayaran langsung tanpa melalui payment gateway
- Field "Jumlah Dibayar" dan "Kembalian" ditampilkan
- Transaksi langsung selesai

#### Card (Kartu Debit/Kredit)
- Pelanggan diarahkan ke halaman pembayaran Xendit
- Mendukung semua bank dan kartu kredit
- Notifikasi pembayaran dikirim via webhook

#### E-Wallet (GoPay, OVO, Dana, LinkAja)
- Pelanggan diarahkan ke halaman pembayaran Xendit
- Pilihan e-wallet akan ditampilkan
- Notifikasi pembayaran dikirim via webhook

## Flow Pembayaran

### Cash Payment
```
1. Pilih "Cash" → Input jumlah pembayar → Konfirmasi
2. Transaksi langsung completed
3. Tampilkan receipt
```

### Card/E-Wallet Payment
```
1. Pilih "Card" atau "E-Wallet" → Konfirmasi
2. Redirect ke halaman pembayaran Xendit
3. Pelanggan selesaikan pembayaran di sana
4. Xendit kirim webhook notification
5. Status transaksi update menjadi "completed"
6. User bisa kembali ke aplikasi via success_redirect_url
```

## File-File yang Ditambahkan/Dimodifikasi

### File Baru
- `app/Services/XenditPaymentService.php` - Service untuk integrasi Xendit
- `config/xendit.php` - Konfigurasi Xendit

### File yang Dimodifikasi
- `app/Http/Controllers/CashierController.php` - Updated untuk menggunakan Xendit Service
- `resources/views/cashier/index.blade.php` - Improved UI untuk payment method selection
- `.env` - Added Xendit credentials
- `.env.example` - Added Xendit variables

## Testing

### Development Mode
1. Gunakan test credentials dari dashboard Xendit
2. Buat transaksi dan coba berbagai payment method
3. Check webhook logs di Xendit Dashboard

### Test Cards
Xendit menyediakan test cards untuk development:
- **Success**: 4811111111111114
- **Failed**: 4111111111111111
- **3D Secure**: 4111111140000008

## Troubleshooting

### Webhook tidak diterima
- Pastikan URL webhook sudah di-whitelist di Xendit Dashboard
- Check Xendit logs untuk error details
- Pastikan XENDIT_WEBHOOK_TOKEN diset dengan benar

### Payment redirect error
- Pastikan APP_URL di .env sudah sesuai dengan domain
- Check Xendit error logs untuk detail error

### Credit sudah habis
- Xendit akan block request jika credit sudah habis
- Top-up di Xendit Dashboard

## Dokumentasi Resmi
- [Xendit API Docs](https://docs.xendit.co)
- [Xendit Invoice API](https://docs.xendit.co/invoices/overview)
- [Xendit Webhook Documentation](https://docs.xendit.co/webhooks/overview)

## Support
Untuk bantuan lebih lanjut:
- Email: support@xendit.co
- Dashboard: https://dashboard.xendit.co
