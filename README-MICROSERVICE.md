# LokaFinance Microservice

Versi paling sederhana dan cepat untuk mengakses data finance dari LokaFinance.

## Endpoint

### Health check
GET /api/health

### Ringkasan data finance
GET /api/finance/summary?days=7&user_id=1&store_id=1

### Daftar transaksi terbaru
GET /api/finance/transactions?limit=10&user_id=1&store_id=1

## Contoh respons

### /api/health
```json
{
  "status": "ok",
  "service": "lokafinance-microservice",
  "message": "Finance service siap dipakai"
}
```

### /api/finance/summary
```json
{
  "status": "ok",
  "totals": {
    "sales": 3487000,
    "income": 18505000,
    "expense": 5655000,
    "net_profit": 16337000
  },
  "chart": {
    "labels": ["04 Jun", "05 Jun", "06 Jun"],
    "income": [300000, 270000, 240000],
    "expense": [60000, 50000, 45000]
  }
}
```

## Cara pakai

1. Jalankan aplikasi LokaFinance.
2. Akses endpoint di atas lewat browser atau curl.
3. Gunakan JSON hasilnya untuk frontend, dashboard, atau integrasi lain.
