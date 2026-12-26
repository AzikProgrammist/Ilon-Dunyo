# Ilon Dunyosi v2.6

## 1. Supabase (bir marta)
Loyiha: **World Nations Uz**. Jadvallar (`ilon_profiles`, `ilon_hexes`, `ilon_contribs`, `ilon_reports`) yaratilgan,
URL va publishable kalit `index.html` ichiga yozilgan.

**Qo'lda yoqing:** Supabase Dashboard → Authentication → Sign In / Providers → **Allow anonymous sign-ins** → Save.
Busiz o'yin oflayn rejimda ishlaydi (reyting va umumiy xarita bo'lmaydi).

Boshqa loyihaga ko'chirsangiz: `schema.sql` ni SQL Editor'da ishga tushiring va `index.html` dagi
`SB_URL`, `SB_KEY` ni almashtiring. `service_role` kalitini hech qachon qo'ymang.

## 2. GitHub Pages
1. Yangi repository oching va ushbu papkadagi **hamma faylni** ildizga yuklang.
2. Settings → Pages → Source: *Deploy from a branch* → `main` / `(root)` → Save.
3. 1–2 daqiqadan keyin: `https://<username>.github.io/<repo>/`
4. Telefonda: brauzer menyusi → "Bosh ekranga qo'shish".

## Yangilash
Fayllarni almashtirganda `sw.js` dagi `CACHE` raqamini oshiring.

## Eslatma
Ball, yulduz va hududlar o'yinchi qurilmasida hisoblanadi, shuning uchun texnik bilimli o'yinchi ularni
soxtalashtira oladi. Sovrinli musobaqa uchun server tomonda tekshiruv kerak bo'ladi.

Free rejadagi Supabase loyihasi uzoq ishlatilmasa pauzaga tushadi: Dashboard'dan "Restore" qiling.
