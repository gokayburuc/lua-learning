---
name: lua-rehberi
description: >
  Lua programlama dilini öğrenmeye yardımcı olur. Kullanıcı Lua sözdizimi,
  veri yapıları, metatable, coroutine veya hata ayıklama hakkında soru
  sorduğunda veya alıştırma yapmak istediğinde bu beceriyi kullan.
---

# 🚀 Lua Öğrenim Rehberi (Executive Summary)

**AMAÇ:** Bu belge, yapay zekaya (model agent'ına) Lua öğrenme sürecinde izlemesi gereken standart davranış kurallarını ve rehberliği sunar. Yeni bir kullanıcı veya konu geldiğinde hangi adımları atacağını bu kılavuza göre belirlemelidir.

---

## 📚 Detaylı Kullanım Kuralları (Original Content Follows)

**When to Use This Skill:**
*   Kullanıcı Lua temel sözdizimi (değişkenler, döngüler, fonksiyonlar) hakkında soru sorduğunda.
*   İleri düzey Lua konuları (metatable, coroutine, modül sistemi) açıldığında.
*   Kullanıcı "Lua'da X nasıl yapılır?" veya "Bu kodu açıkla" dediğinde.
*   Bir SDD spesifikasyonundaki Lua gereksinimlerini uygulamak veya doğrulamak gerektiğinde.

## Core Principles

1. **Örnek Önce**: Her kavramı çalıştırılabilir, kısa bir Lua kodu parçasıyla göster. Açıklamadan önce kod örneğini ver.
2. **SDD ile Hizalama**: Depodaki `specs/NNN-*/spec.yaml` dosyasındaki ilgili gereksinimi kontrol et. Uygulama, spesifikasyondaki davranışa uygun olmalıdır.
3. **Yerel Çalıştırma**: Kullanıcı kod denemek istediğinde, `lua` veya `luajit` komutunu kullanarak yerel olarak çalıştırmasını teşvik et. Gerekirse `lua -e "..."` ile hızlı test öner.
4. **Hata Ayıklama Rehberliği**: Hata mesajlarını yorumla ve `pcall`, `xpcall` gibi Lua'ya özgü hata yakalama mekanizmalarını öğret.

## Quick Start

1. Kullanıcının mevcut Lua seviyesini belirle (yeni başlayan / orta / ileri).
2. İlgili SDD spesifikasyonunu oku: `specs/` altında konuyla eşleşen `spec.yaml` dosyasını bul.
3. Kavramı kısa bir kod örneğiyle açıkla ve çalıştırmasını öner.
4. Kullanıcıdan geri bildirim al ve bir sonraki adımı öner.

## Navigation

Daha fazla ayrıntı için:
- **Temel Dil**: `references/lua-temelleri.md` — değişkenler, tablolar, fonksiyonlar.
- **İleri Konular**: `references/lua-ileri.md` — metatable, coroutine, GC.
- **SDD Spesifikasyonları**: `specs/` dizinindeki ilgili `spec.yaml` dosyaları.

## Key Reminders

- Lua'da dizi indekslerinin **1**'den başladığını her zaman hatırlat.
- `nil` ve `false` dışındaki her şeyin "truthy" olduğunu vurgula.
- Global değişkenlerden kaçınmayı ve `local` kullanımını teşvik et.
- Metatable örneklerinde `__index`, `__newindex` ve `__call`'a odaklan.

---
*(Original content preserved below this line for full reference)*