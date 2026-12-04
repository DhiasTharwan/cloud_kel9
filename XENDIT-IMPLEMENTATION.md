# Xendit Payment Gateway Integration - Implementation Guide

## Gambaran Umum

Payment gateway ini mengintegrasikan Xendit ke sistem POS LokaPos untuk memproses pembayaran dengan metode:
- **Cash** - Pembayaran tunai langsung
- **Card** - Kartu debit/kredit
- **E-Wallet** - GoPay, OVO, Dana, LinkAja

## Arsitektur

```
User di Cashier
    ↓
Click "Bayar Sekarang" 
    ↓
Modal Checkout (Pilih metode)
    ↓
┌─────────────────────────────────────┐
│ Payment Method?                      │
├─────────────────────────────────────┤
│ ✓ CASH                              │
│   → Langsung selesai                │
│   → Tampilkan kembalian             │
│                                      │
│   CARD / E-WALLET                  │
│   → Create Invoice via Xendit       │
│   → Redirect ke payment page        │
│   → Customer bayar di sana          │
│   → Webhook notification            │
│   → Update status transaksi         │
└─────────────────────────────────────┘
```

## Components

### 1. XenditPaymentService (`app/Services/XenditPaymentService.php`)
Service untuk handle Xendit API calls:
```php
// Create invoice
$result = $xenditService->createInvoice([
    'external_id' => 'TX-123',
    'amount' => 50000,
    'description' => 'Payment for POS',
    'success_redirect_url' => 'https://...',
    'failure_redirect_url' => 'https://...',
]);

// Get invoice status
$invoice = $xenditService->getInvoice($invoiceId);

// Cancel invoice
$xenditService->cancelInvoice($invoiceId);

// Validate webhook
$isValid = $xenditService->validateWebhook($request);
```

### 2. CashierController Updates
- `checkout()` - Process payment
- `handlePaymentGateway()` - Create Xendit invoice
- `handleWebhook()` - Handle payment callbacks dari Xendit
- `receipt()` - Show payment receipt

### 3. Config (`config/xendit.php`)
Centralized configuration untuk Xendit integration

### 4. Database  
- `transactions` table - Store transaction data
  - `status`: pending, completed, cancelled, expired
  - `payment_method`: cash, card, ewallet
  - `xendit_invoice_id`: Reference to Xendit invoice

## Flow Diagram

### Cash Payment
```
1. Pilih Cash
2. Input jumlah pembayar
3. System hitung kembalian
4. Konfirmasi → Transaksi selesai
5. Save to database dengan status 'completed'
```

### Card/E-Wallet Payment
```
1. Pilih Card atau E-Wallet
2. Sistem buat Invoice di Xendit
3. Redirect user ke payment page Xendit
4. User masukkan detail pembayaran
5. Xendit proses pembayaran
6. Payment berhasil → Xendit kirim webhook
7. Sistem update status transaksi ke 'completed'
8. User redirect ke receipt page (success_redirect_url)
9. Atau user kembali ke POS (failure_redirect_url)
```

### Webhook Flow
```
Xendit Payment Gateway
    ↓ [Payment Success]
    ↓
POST /xendit/webhook
    ↓
Validate Webhook Token
    ↓
Update Transaction Status
    ↓
Return 200 OK
```

## Webhook Response Examples

### Invoice Paid
```json
{
  "id": "invbb4rngexu1b7r4",
  "external_id": "TX-123",
  "amount": 50000,
  "paid_amount": 50000,
  "paid_at": "2026-04-15T10:30:00.000Z",
  "status": "PAID",
  "payment_method": "CC",
  "created": "2026-04-15T10:15:00.000Z",
  "updated": "2026-04-15T10:30:00.000Z"
}
```

### Invoice Expired
```json
{
  "id": "invbb4rngexu1b7r4",
  "external_id": "TX-123",
  "amount": 50000,
  "paid_amount": 0,
  "status": "EXPIRED",
  "created": "2026-04-15T10:15:00.000Z",
  "updated": "2026-04-15T11:15:00.000Z"
}
```

## API Endpoints

### Payment Processing
```
POST /cashier/checkout
  Parameters:
    - payment_method: string (cash|card|ewallet)
    - paid_amount: decimal (for cash only)
  
  Response: 
    - Cash: Redirect to /cashier/receipt/{id}
    - Card/E-Wallet: Redirect to Xendit payment page
```

### Webhook
```
POST /xendit/webhook
  Headers:
    - X-Callback-Token: webhook_token
  Body: JSON webhook payload dari Xendit
  
  Returns: 200 JSON response
```

### Receipt
```
GET /cashier/receipt/{transaction_id}
  Returns: Receipt page dengan detail transaksi
```

## Testing Checklist

- [ ] Setup Xendit account dan dapatkan API keys
- [ ] Update .env dengan credentials
- [ ] Run migration: `php artisan migrate`
- [ ] Test cash payment
- [ ] Test card payment (gunakan test card dari Xendit)
- [ ] Test e-wallet payment
- [ ] Setup webhook di Xendit dashboard
- [ ] Test webhook callback (dapat gunakan webhook debugger)
- [ ] Verify transaction status updated correctly

## Error Handling

### Common Errors

**1. Invoice Creation Failed**
- Check API key di .env
- Check internet connection
- Check Xendit balance
- Review error message di logs

**2. Webhook Not Received**
- Check webhook URL di Xendit dashboard
- Verify XENDIT_WEBHOOK_TOKEN match
- Check firewall/security rules
- Review webhook logs di Xendit dashboard

**3. Payment Timeout**
- Default invoice duration: 3600 seconds (1 jam)
- Can be customized di XenditPaymentService::createInvoice()

## Security Notes

1. **Never expose Secret Key** - Keep it in .env only
2. **Webhook Validation** - Always validate webhook token
3. **HTTPS Only** - Use HTTPS for production
4. **PCI Compliance** - Don't store card details
5. **Rate Limiting** - Consider implementing rate limiting

## Files Modified/Created

### New Files
- `config/xendit.php`
- `app/Services/XenditPaymentService.php`
- `database/migrations/2026_04_15_100000_add_expired_status_to_transactions.php`
- `SETUP-XENDIT.md` (detailed setup guide)
- `XENDIT-IMPLEMENTATION.md` (this file)

### Modified Files
- `app/Http/Controllers/CashierController.php`
- `resources/views/cashier/index.blade.php`
- `.env`
- `.env.example`

## Next Steps / Enhancements

1. **Payment Confirmation Email** - Send receipt via email
2. **Multiple Stores** - Handle multi-store payment tracking
3. **Partial Refunds** - Implement refund functionality
4. **3D Secure** - Add 3D verification
5. **Analytics** - Track payment success rates
6. **Batch Settlement** - Handle batch payments
7. **Payment History Export** - Export transactions
8. **Multi-Currency** - Support multiple currencies

## References

- [Xendit Official Docs](https://docs.xendit.co)
- [Xendit Invoice API](https://docs.xendit.co/invoices)
- [Xendit Webhooks](https://docs.xendit.co/webhooks)
- [Xendit PHP SDK](https://github.com/xendit/xendit-php)

## Support

Jika ada pertanyaan atau issue:
1. Check SETUP-XENDIT.md untuk panduan setup
2. Review code comments di XenditPaymentService.php
3. Check Xendit dashboard logs
4. Contact Xendit support: support@xendit.co
