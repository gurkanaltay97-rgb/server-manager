# Server Manager - Plesk Sunucu Yonetim Araci

Bu repo, Plesk sunucusundaki web sitelerini uzaktan yonetmek icin kullanilir.
Sunucu uzerinde bir REST API calisiyor ve bu repo'daki scriptler ile o API'ye erisebilirsin.

## Sunucu Bilgileri

- **Sunucu IP:** 188.132.184.236
- **Panel:** Plesk
- **PHP:** 8.0 / 8.3
- **OS:** Ubuntu Linux

## Yonetilen Siteler

| Domain | Dizin | Aciklama |
|--------|-------|----------|
| seloramobilya.com | /var/www/vhosts/seloramobilya.com/httpdocs | Mobilya e-ticaret |
| patiduragim.com | /var/www/vhosts/patiduragim.com/httpdocs | Pet urunleri e-ticaret |
| bebekgezegeni.com | /var/www/vhosts/bebekgezegeni.com/httpdocs | Bebek urunleri e-ticaret |
| saframobilya.com | /var/www/vhosts/saframobilya.com/httpdocs | Mobilya e-ticaret |
| celyabutik.com | /var/www/vhosts/celyabutik.com/httpdocs | Butik e-ticaret |
| monero.lat | /var/www/vhosts/monero.lat/httpdocs | Backend / Yonetim |
| markayorumlari.com | /var/www/vhosts/markayorumlari.com/httpdocs | Yorum sitesi |
| guclufenerim.com | /var/www/vhosts/guclufenerim.com/httpdocs | E-ticaret |

## Site Yapisi (Her site icin ortak)

```
httpdocs/
  index.php          # Ana sayfa
  header.php         # Header
  footer.php         # Footer
  style.css          # Ana stil
  odeme.php          # Odeme formu
  odeme-son.php      # Odeme/IBAN sayfasi
  siparis-onay.php   # Siparis onay
  sepet.php          # Sepet
  urunler.php        # Urun listesi
  urun-detay.php     # Urun detay
  login.php          # Giris
  register.php       # Kayit
  profil.php         # Profil
  api/
    config.php       # Veritabani baglantisi (Database sinifi)
    cart.php          # Sepet API
    bot-webhook.php   # Telegram bot webhook
    telegram-helper.php
    meta-capi.php     # Meta CAPI helper
  admin/             # Admin paneli
  includes/          # Alt bilesenler
  assets/            # Gorseller, fontlar
  uploads/           # Yuklenen dosyalar
  3d/                # 3D secure sayfalari
```

## Veritabani Yapisi

Her sitenin kendi MySQL veritabani var. Baglanti bilgileri `api/config.php` icindedir.
Onemli tablolar:
- `products` - Urunler (id, name, price, image_url, campaign_type)
- `orders` - Siparisler (order_number, total_amount, status, guest_name, phone, email)
- `order_items` - Siparis kalemleri
- `settings` - Site ayarlari (bank_iban, bank_account_name, telegram_bot_token, meta_pixel_id, meta_access_token, global_iban_block)
- `users` - Kullanicilar

## Sunucu Yonetim API Kullanimi

API URL: `https://monero.lat/ai-manager/api.php`
Kimlik Dogrulama: `Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806`

### Tum API Endpointleri

Tum istekler POST metodu ile JSON body gonderilir.

#### 1. Siteleri Listele
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"list_sites"}'
```

#### 2. Dosya Oku
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"read_file","path":"/var/www/vhosts/seloramobilya.com/httpdocs/header.php"}'
```

#### 3. Dosya Yaz (tamamen uzerine yazar)
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"write_file","path":"/full/path/file.php","content":"<?php echo 1; ?>"}'
```

#### 4. Dosya Duzenle (bul-degistir)
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"edit_file","path":"/full/path/file.php","search":"eski metin","replace":"yeni metin"}'
```

#### 5. Dizin Listele
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"list_files","path":"/var/www/vhosts/seloramobilya.com/httpdocs"}'
```

#### 6. Shell Komutu Calistir
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"shell","command":"ls -la /var/www/vhosts/"}'
```

#### 7. Veritabani Sorgusu
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"db_query","site":"seloramobilya.com","query":"SELECT * FROM settings WHERE setting_key = '\''bank_iban'\''"}'
```

#### 8. Plesk CLI Komutu
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"plesk","command":"bin domain --list"}'
```

#### 9. Ping (API Test)
```bash
curl -X POST https://monero.lat/ai-manager/api.php \
  -H "Authorization: Bearer mgr_6a1cb5c4c376ea2af925e03e32091806" \
  -H "Content-Type: application/json" \
  -d '{"action":"ping"}'
```

## Onemli Notlar

- Dosya okuma/yazma islemlerinde ONCE dosyayi oku, SONRA duzenle
- `settings` tablosundaki `bank_iban` ve `bank_account_name` IBAN bilgileridir
- `global_iban_block` = 1 ise IBAN gizlenir (pasif), 0 ise gosterilir (aktif)
- Meta Pixel ve CAPI ayarlari da `settings` tablosunda: `meta_pixel_id`, `meta_access_token`
- Her sitenin kendi Telegram botu var, token `settings` tablosunda