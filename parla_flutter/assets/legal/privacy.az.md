# Parla — Məxfilik siyasəti

- Qüvvəyə minmə tarixi: {{effectiveDate}}
- Sənədin versiyası: 3

## 1. Biz kimik

Parla tətbiqini (bundan sonra "Parla", "biz") aşağıdakı şirkət təqdim edir.

- Şirkət: {{legalName}}
- VÖEN: {{taxId}}
- Hüquqi ünvan: {{address}}
- Əlaqə üçün e-poçt: {{email}}
- Məlumatların qorunması üzrə məsul şəxs: {{dpo}}

Bu siyasətdə təsvir olunan fərdi məlumatların emalının məqsədlərini və
vasitələrini biz müəyyən edirik.

Bu siyasət Azərbaycan Respublikasının "Fərdi məlumatlar haqqında" Qanununa
əsaslanır. Biz həmçinin Avropa İttifaqının Məlumatların Qorunması üzrə Ümumi
Reqlamentini (GDPR) yüksək standart kimi rəhbər tuturuq.

## 2. Qısaca

- Parla 18 yaş və yuxarı qadınlar üçün gözəllik və qulluq bələdçisidir.
  Tibbi məsləhət vermir, diaqnoz qoymur, müalicə etmir və həkimi əvəz etmir.
- Biz yalnız lazım olanı saxlayırıq: giriş üçün e-poçt, doğum ili, ölkə və dil.
- Sağlamlıqla bağlı cavablar serverdə yalnız ayrıca, açıq sağlamlıq
  razılığınızla, şifrələnmiş şəkildə saxlanılır.
- Vərdiş qeydləri (su, yuxu, hərəkət, rutin qeydləri) və gündəlik heç vaxt
  serverə göndərilmir; onlar yalnız telefonunuzda qalır.
- Dörd razılıq (sağlamlıq, analitika, marketinq, AI) ayrıdır və hamısı əvvəlcədən
  söndürülüb. Onları istənilən vaxt geri götürə bilərsiniz.
- Biz fərdi məlumatlarınızı satmırıq və reklamçılara vermirik.
- Məlumatlarınızı tətbiqdən birbaşa yükləyə və hesabınızı dərhal silə
  bilərsiniz.

## 3. Heç vaxt toplamadığımız məlumatlar

Parla aşağıdakıları soruşmur və saxlamır:

- adınız;
- telefon nömrəniz;
- tam doğum tarixiniz (yalnız doğum ili saxlanılır);
- yeriniz (məkan məlumatları);
- reklam identifikatoru;
- fotolarınız (istifadəçilər tətbiqə foto yükləmir);
- çəkiniz və boyunuz.

## 4. Hansı məlumatları emal edirik

### 4.1. Hesab məlumatları

- **E-poçt ünvanı** — tətbiqə giriş üçün.
- **Doğum ili** — 18+ yaş yoxlaması və yaşa uyğun rutin üçün. Tam doğum
  tarixi saxlanılmır. Bu il 18 yaşı tamam olan şəxsdən ad gününün keçib-keçmədiyi
  soruşulur; yalnız doğum ili saxlanılır. 18 yaşdan kiçik şəxs üçün hesab
  yaradılmır və onun daxil etdiyi heç nə saxlanılmır.
- **Ölkə** — xidmətin açıq olduğu bazarı müəyyən etmək üçün. Hazırda yalnız
  Azərbaycan açıqdır.
- **İnterfeys dili** — azərbaycan, türk, rus, ingilis, qazax, özbək, türkmən, qırğız və ya gürcü.
- **Qeydiyyat tarixi.**

### 4.2. Giriş məlumatları

Girişdə e-poçtunuz və parolunuz istifadə olunur. Parolun özü heç vaxt
saxlanılmır: serverdə yalnız onun Argon2 ilə hazırlanmış birtərəfli heşi
saxlanılır, ondan parolu bərpa etmək mümkün deyil, buna görə Parla əməkdaşları
parolunuzu görə bilməz. Hesab yaradanda və ya parolu bərpa edəndə ünvanın sizə
aid olduğunu təsdiqləmək üçün e-poçtunuza info@anacan.az ünvanından SMTP ilə
birdəfəlik kod göndərilir. Bir neçə yanlış cəhddən sonra hesabı qorumaq üçün
həmin e-poçtla giriş bir neçə dəqiqəlik dayandırılır. Giriş sessiyası və onu
yeniləmək üçün tokenlər serverdə saxlanılır; qısamüddətli giriş tokenlərinin
müddəti öz-özünə bitir.

**Google və ya Apple ilə giriş (könüllü).** E-poçt və parol əvəzinə
Google və ya Apple hesabınızla da daxil ola bilərsiniz. Bu zaman Google və ya
Apple ünvanınızın təsdiqləndiyini bildirir və biz yalnız həmin xidmətdəki
hesab identifikatorunuzu və e-poçt ünvanınızı saxlayırıq (Apple-da
"E-poçtumu gizlət" seçsəniz, Apple-ın verdiyi əvəzedici ünvanı). Adınızı və
profil şəklinizi saxlamırıq: Apple-dan onları ümumiyyətlə istəmirik, Google
onları giriş tokenində göndərsə belə, nəzərə alınmır. Eyni təsdiqlənmiş
e-poçtla artıq hesabınız varsa, giriş həmin hesaba bağlanır. Apple ilə
girişdə Apple ilə əlaqəni kəsmək üçün lazım olan Apple tokeni serverdə
saxlanılır;
hesabınızı silərkən Parla-nın Apple ID-nizə çıxışı Apple-da da ləğv edilir.
Google və Apple bu girişdə öz məxfilik siyasətləri ilə müstəqil işləyir.

### 4.3. Razılıq qeydləri

Hər razılıq qərarınız (verilməsi və ya geri götürülməsi) ayrıca qeyd kimi
saxlanılır: razılığın növü, qərar, göstərilən mətnin versiyası, həmin mətnin
sizin dilinizdəki dəqiq nüsxəsinin SHA-256 həşi, dil, qərarın verildiyi yer
(tətbiq və ya veb) və vaxt. Bu qeydlər dəyişdirilmir; hər dəyişiklik yeni qeyd
kimi əlavə olunur.

### 4.4. Testin sağlamlıqla bağlı olmayan cavabları

Qulluq testindəki dəri və saç tipi, məqsədlər və vərdişlər haqqında cavablar
serverdə hesabınıza bağlı saxlanılır. Onlar sizə fərdi rutin qurmaq üçün
istifadə olunur.

### 4.5. Sağlamlıq razılığı ilə saxlanılan məlumatlar

Yalnız sağlamlıq razılığı verdikdə serverdə şifrələnmiş şəkildə saxlanılır:

- testdəki sağlamlıq cavabları: dəri vəziyyətləri (diaqnozlar), allergiyalar,
  hamiləlik və qəbul etdiyiniz dərman kateqoriyaları;
- özünüz yaratdığınız rutinlər və onların gündəlik qeydləri (sərbəst mətn
  sağlamlıq məlumatı ehtiva edə bilər);
- məhsul seçimləriniz, son yoxladığınız 20 məhsul və alış siyahınız (ən çox
  100 məhsul);
- idman sorğusuna cavablarınız (məqsədlər, səviyyə, hamiləlik və ya doğuşdan
  sonrakı altı ay, ağrı və ya zədə, həkimin məhdudiyyəti), məşq jurnalı (90
  gün) və səs ayarı;
- gündəlik boşqab qeydləri: hər gün hansı qida qruplarını qəbul etdiyiniz
  (kalori, çəki və ya miqdar yoxdur; 90 gün).

Razılıq olmadan bu məlumatlar yalnız telefonunuzda qalır (bax: bölmə 8).

### 4.6. Dəstək yazışmaları

Tətbiqdəki "Dəstək" bölməsindən göndərdiyiniz mesajlar və komandanın cavabları
(bax: bölmə 12).

### 4.7. Bildiriş tokeni

Yalnız "Bildirişlər"i özünüz yandırdıqda telefonunuzun push tokeni və
platforması (iOS və ya Android) saxlanılır (bax: bölmə 12).

### 4.8. İstifadə statistikası

Yalnız analitika razılığı ilə (bax: bölmə 9).

### 4.9. Sifarişlər

Tətbiqdaxili satış açıldıqdan sonra verdiyiniz sifarişlər (bax: bölmə 11).

### 4.10. Məhsul axtarışı

Məhsul adı və ya brend üzrə axtarış bizim serverimizdən keçir. Server Parla-nın
öz kataloqunda və Open Beauty Facts açıq bazasında axtarır. Tətbiq Open Beauty
Facts-a birbaşa müraciət etmir, buna görə IP ünvanınız ora çatmır. Axtarış
sözləri saxlanılmır, jurnala yazılmır və sizinlə əlaqələndirilmir; server yalnız
axtarış mətninə görə 10 dəqiqəlik keş saxlayır.

### 4.11. Texniki məlumatlar

Tətbiq bizim serverimizlə HTTPS ilə əlaqə saxlayır. Bu zaman IP ünvanınız
texniki olaraq emal olunur. Təhlükəsizlik divarı (AWS WAF) bir IP ünvanından
gələn giriş sorğularının sayını məhdudlaşdırır. Yük balanslaşdırıcısı və WAF
üzrə giriş jurnalları (IP ünvanları ilə) saxlanılmır; yalnız ümumi saylar
qalır. Server jurnalları 30 gün saxlanılır.

## 5. Məqsədlər və hüquqi əsaslar

| Məqsəd | Məlumatlar | Təklif olunan hüquqi əsas |
| --- | --- | --- |
| Hesab yaratmaq, giriş, hesabın idarə olunması | e-poçt, giriş kodları və sessiyalar, ölkə, dil | müqavilənin icrası (GDPR Art. 6(1)(b)) |
| 18+ yaş yoxlaması | doğum ili | müqavilənin icrası; qanuni maraq (GDPR Art. 6(1)(f)) |
| Fərdi qulluq rutini | testin sağlamlıqla bağlı olmayan cavabları | müqavilənin icrası |
| Sağlamlıq məlumatları ilə fərdi qulluq, idman və qidalanma planı | bölmə 4.5 | açıq razılıq (GDPR Art. 9(2)(a) və Art. 6(1)(a)) |
| Razılıqların sübutu | razılıq qeydləri | hüquqi öhdəlik (GDPR Art. 7(1)); qanuni maraq |
| Təhlükəsizlik, sui-istifadənin qarşısının alınması, audit | audit jurnalı (yalnız identifikatorlar), IP ünvanı (müvəqqəti), hesabın bloklanması | qanuni maraq; hüquqi öhdəlik (GDPR Art. 32) |
| Dəstək sorğularına cavab | dəstək yazışmaları | müqavilənin icrası; qanuni maraq |
| Dəstək cavabı barədə xidməti bildiriş | push tokeni | bildirişləri yandırmağınız (razılıq) |
| Marketinq bildirişləri | push tokeni, profilin dili və ölkəsi | marketinq razılığı |
| İstifadə statistikası | bölmə 9 | analitika razılığı |
| Ümumi anonim statistika (hesabların, qeydiyyatların, yaş qruplarının, ölkə və dilin, razılıq qərarlarının, sağlamlıqla bağlı olmayan test cavablarının sayı) | hesab məlumatları, testin sağlamlıqla bağlı olmayan cavabları | qanuni maraq |
| Sifariş, ödəniş, qaytarma və mühasibat uçotu | sifariş məlumatları | müqavilənin icrası; hüquqi öhdəlik |
| Hüquqi tələblərə cavab, hüquqların müdafiəsi | lazım olan qədər | hüquqi öhdəlik; qanuni maraq |

## 6. Razılıqlar

Parla dörd ayrı razılıq istəyir. Hamısı əvvəlcədən söndürülüb və heç biri
tətbiqdən istifadə üçün məcburi deyil. Razılığı yalnız onun cari mətn versiyası
üçün vermək olar; geri götürmək isə həmişə mümkündür. Razılığın geri
götürülməsi ondan əvvəlki emalın qanuniliyinə təsir etmir.

Razılıqları Profil → Məxfilik mərkəzi → Razılıqlar bölməsində idarə edə
bilərsiniz.

### 6.1. Sağlamlıq razılığı

Cari mətn (versiya `health-2026-11-draft6`):

> "Dəri vəziyyətləri, allergiyalar, hamiləlik və qəbul etdiyim dərman
> kateqoriyaları haqqında cavablarımın, özüm yaratdığım rutinlərin və onların
> gündəlik qeydlərinin, məhsul seçimlərimin, yoxladığım məhsulların və alış
> siyahımın, idman sorğusuna cavablarımın (hamiləlik, zədələr, məqsədlər) və
> etdiyim məşqlərin, həmçinin gündəlik boşqab qeydlərimin yalnız mənə fərdi və
> təhlükəsiz qulluq, idman və qidalanma planı qurmaq və saxlamaq üçün emal
> olunmasına açıq razılıq verirəm. Bu məlumatlar şifrələnmiş saxlanılır, üçüncü
> tərəflərə verilmir və analitikada istifadə olunmur. Razılığı istənilən vaxt
> Parametrlər → Məxfilik bölməsində geri götürə bilərəm; bu halda həmin
> məlumatlar 24 saat ərzində serverdən silinir."

Əvvəlki versiyalar daha az məlumatı əhatə edirdi. Əgər siz köhnə versiyaya
razılıq vermisinizsə, köhnə razılıq əhatə etdiyi məlumatlar üçün qüvvədə
qalır; onun əhatə etmədiyi məlumatlar yalnız telefonunuzda qalır. Tətbiq sizə
yeni mətni göstərir və siz "Razıyam" və ya "İndi yox" seçə bilərsiniz. Köhnə
qeyd dəyişdirilmir.

**Geri götürdükdə:** sağlamlıq cavablarınız, öz rutinləriniz, məhsul
seçimləriniz və alış siyahınız, idman və boşqab məlumatlarınızın serverdəki
nüsxəsi və onların şifrə açarı dərhal, bir əməliyyatda silinir. Telefondakı
nüsxələr qalır. Rutin daha ehtiyatlı qurulur. Razılığı sonra yenidən verə
bilərsiniz.

### 6.2. Analitika razılığı

Cari mətn (versiya `analytics-2026-11-draft2`):

> "Tətbiqin necə istifadə olunduğunu anlamaq üçün şəxsiyyətimi birbaşa
> göstərməyən identifikatorla istifadə statistikasının (açılan ekranlar,
> istifadə olunan funksiyalar) toplanmasına razıyam. Sağlamlıq cavablarım
> analitikaya heç vaxt göndərilmir."

**Geri götürdükdə:** tətbiq saymağı və göndərməyi dayandırır, hesabınızın
gündəlik aktivlik işarələri silinir (bax: bölmə 9).

### 6.3. Marketinq razılığı

Cari mətn (versiya `marketing-2026-11-draft2`):

> "Parla yenilikləri və məsləhətləri haqqında e-poçt almağa razıyam.
> İstənilən məktubdakı linklə abunəlikdən çıxa bilərəm."

Bu razılıq olduqda və bildirişləri yandırmısınızsa, Parla-nın yenilikləri
haqqında push bildirişləri də ala bilərsiniz (bax: bölmə 12).

**Geri götürdükdə:** sizə marketinq bildirişləri və ya məktubları göndərilmir.

### 6.4. Süni intellekt (AI) ilə fərdiləşdirmə razılığı

Cari mətn (versiya `ai-2026-12-draft1`):

> "İdman sorğusuna və qulluq suallarına (üz, makiyaj, bədən, əl və ayaq,
> saç) verdiyim cavabların, o cümlədən zədələr və dəri vəziyyəti haqqında
> cavablarımın, həmçinin yaş aralığımın mənə fərdi məşq planı və məhsul
> tövsiyələri hazırlamaq üçün süni intellekt xidmətinə (Anacan AI, Amazon
> Web Services-in Frankfurtdakı serverləri) göndərilməsinə açıq razılıq
> verirəm. Adım, e-poçtum və hesab identifikatorum göndərilmir. Tövsiyələr
> məlumat xarakterlidir, həkim və ya mütəxəssis məsləhətini əvəz etmir.
> Razılığı istənilən vaxt Parametrlər → Məxfilik bölməsində geri götürə
> bilərəm; bundan sonra heç nə göndərilmir."

Bu razılıq qeydiyyat zamanı soruşulmur: AI məşqçini və ya "Sənə özəl"
bölməsini ilk dəfə açanda tam mətni ilə ayrıca soruşulur. AI-a yalnız
seçdiyiniz cavabların kodları, yaş aralığı (məsələn, "25–34") və dil
göndərilir; ad, e-poçt, hesab identifikatoru və sərbəst mətn göndərilmir.
Həkim məhdudiyyəti, hamiləlik və ya doğuşdan sonrakı dövr seçilibsə, AI məşq
planı hazırlanmır; xəbərdarlıq əlaməti seçilibsə, AI-a heç nə göndərilmir və
həkimə müraciət tövsiyə olunur. "Sənə özəl" nəticələri yalnız telefonunuzda
saxlanır; AI məşq planı idman məlumatlarınızla birlikdə saxlanır (bax: bölmə
4.5 və 8).

**Geri götürdükdə:** AI-a heç nə göndərilmir; standart (qaydalara əsaslanan)
plan və tövsiyələr işləməyə davam edir.

## 7. Sağlamlıq məlumatlarını necə qoruyuruq

- Sağlamlıq məlumatları hər istifadəçi üçün ayrıca açarla (AES-256-GCM)
  şifrələnir. Bu açar özü AWS KMS açarı ilə qorunur və hesabınıza bağlıdır:
  başqa hesaba köçürülmüş qeyd açılmır.
- Razılığı geri götürdükdə və ya hesabı sildikdə açar silinir və serverdəki
  məlumatlar oxunmaz olur.
- Parla komandası, o cümlədən adminlər, idarə panelində sağlamlıq
  cavablarınızı, rutinlərinizi, siyahılarınızı, idman və qidalanma
  məlumatlarınızı görə bilmir.
- Sağlamlıq məlumatları analitikada, reklamda, bannerlərin və ya məhsulların
  seçilməsində, marketinq bildirişlərinin alıcılarının seçilməsində istifadə
  olunmur.
- "Narahatedici əlamətlər" sualına cavab yalnız "həkimə müraciət edin"
  ekranının göstərilib-göstərilməyəcəyini müəyyən edir. Bu cavab telefonda
  qalır; server onu qəbul etmir.

## 8. Yalnız telefonunuzda qalan məlumatlar

Aşağıdakılar bizim serverimizə göndərilmir və biz onları emal etmirik:

- **Vərdiş qeydləri:** su, yuxu, hərəkət və rutin addımlarının qeydləri,
  həftəlik addımlar. Yalnız qeyd olan günlər saxlanılır, 90 gündən köhnələri
  avtomatik silinir. Sağlamlıq razılığı versəniz də, bu qeydlər telefonda
  qalır.
- **Gündəlik:** Gündəlik bölməsində yazdığınız mətn heç vaxt serverə
  göndərilmir, hətta sağlamlıq razılığı ilə də. O, yalnız telefonunuzda
  şifrələnmiş saxlanılır; Parla onu emal etmir və Parla komandası onu görə
  bilməz. Telefonu itirsəniz və ya tətbiqi silsəniz, gündəlik də itir. Bir
  yazı ən çox 4000 simvol, cəmi ən çox 1500 yazı ola bilər.
- **Xatırlatmalar:** səhər və axşam rutini və yuxu qeydi üçün xatırlatmaları
  telefon özü planlaşdırır. Ayarlar (yalnız açıq/bağlı və vaxt) telefonda
  saxlanılır. Xatırlatma mətnləri neytraldır və kilid ekranında sağlamlıq
  məlumatı göstərmir.
- **Sağlamlıq razılığı olmadan:** öz rutinləriniz, məhsul seçimləri, alış
  siyahısı, idman və boşqab məlumatları.
- Tətbiqin oflayn işləməsi üçün telefonda serverdəki sənədlərin şifrələnmiş
  nüsxəsi də saxlanılır.

Bu məlumatlar telefonun təhlükəsiz yaddaşında (iOS Keychain, Android-də
Android Keystore açarı ilə şifrələnmiş) hər hesab üçün ayrıca saxlanılır;
eyni telefondan istifadə edən başqa şəxs onları görmür. Hesabdan çıxdıqda
onlar eyni hesabla növbəti giriş üçün qalır. Tətbiq yenidən quraşdırıldıqda
ilk açılışda köhnə qeydlər silinir. Siz başqa telefonlarda da daxil
olmusunuzsa, həmin telefonlardakı qeydlər tətbiq orada silinənə qədər qalır.

Bu məlumatları Məxfilik mərkəzindən silə və ya məlumat faylına əlavə edə
bilərsiniz (bax: bölmə 17).

## 9. İstifadə statistikası (yalnız analitika razılığı ilə)

Razılıq yoxdursa, tətbiq heç nə saymır və göndərmir.

**Nə sayılır:** tətbiqin açılması və versiyası, açılan alət ekranları, açılan
məqalə, resept və məhsullar, göstərilən və toxunulan bannerlər, məhsul
düymələrinə toxunuşlar. Sağlamlıq və ya test cavabları, axtarış sözləri,
məhsul adları və gündəliyin məzmunu heç vaxt sayılmır (gündəlik üçün yalnız
ekranın açılması sayılır).

**Necə:** saylar tətbiqin yaddaşında gözləyir və kiçik paketlərlə, yalnız
platforma (iOS/Android) ilə göndərilir.

**Server nə saxlayır:**

- Gündəlik ümumi saylar: gün, ölkə (profildən, cihazdan deyil), platforma,
  hadisə və hədəf. Hesab üzrə sətir yoxdur. Bu saylar **24 ay** saxlanılır.
- Aktiv hesabları saymaq üçün hər gün üçün bir işarə: hesab
  identifikatorunun gizli açarla HMAC-i, identifikatorun özü deyil. İşarələr
  **30 gün** saxlanılır, sonra gündəlik, həftəlik və aylıq ümumi saylara
  çevrilib silinir.
- Analitika razılığını geri götürdükdə və ya hesabı sildikdə hesabınızın bütün
  işarələri silinir.

İdarə panelində yalnız ümumi saylar görünür; bölgülərdə 10-dan az olan
saylar "<10" kimi göstərilir. Tək bir istifadəçi haqqında heç nə göstərilmir.

## 10. Reklam, bannerlər və brend saytları

- Tətbiqdə Parla-nın öz bannerləri və brendlərin ödənişli kampaniyaları
  göstərilə bilər. Ödənişli kampaniyalar həmişə "Reklam · brendin adı" yazısı
  ilə işarələnir.
- **Bannerlər sizin haqqınızda məlumatla seçilmir.** Server bütün dərc
  olunmuş bannerləri hamıya eyni cür göndərir. Hansı bannerin göstərilməsini
  telefon özü tarix, dil, profilinizdəki ölkə və açdığınız səhifənin mövzusu
  (məsələn, məqalənin kateqoriyası) əsasında müəyyən edir. Bunun üçün sizin
  haqqınızda heç nə göndərilmir. Sağlamlıq, test və gündəlik cavabları
  hədəfləmə üçün istifadə oluna bilməz.
- **Brend saytları:** belə bannerə toxunduqda tətbiq əvvəlcə sizdən soruşur
  və saytın adını göstərir. Linkə yalnız Parla-nın kampaniya etiketləri
  (`utm_source=parla`, `utm_medium=app`, `utm_campaign=parla-<nömrə>`) əlavə
  olunur. İstifadəçi və ya cihaz identifikatoru əlavə olunmur. Brendin
  saytında brendin öz məxfilik qaydaları tətbiq olunur.
- **Reklamçılara hesabatlar:** reklamçılar yalnız ümumi saylar alır
  (göstərilmə, toxunuş, toxunuş faizi, gün və banner üzrə). 10-dan az olan
  saylar gizlədilir. Bu saylar yalnız analitika razılığı verən istifadəçilərdən
  toplanır.
- **Reklamçıların məlumatları:** idarə panelində reklamçı şirkətin adı,
  ümumi e-poçtu (könüllü), müqavilə nömrəsi və tarixləri saxlanılır. Əlaqə
  şəxsinin adı və telefonu panelə yazılmır; onlar imzalanmış müqavilədə qalır.

## 11. Mağaza

### 11.1. Partnyor məhsulları

"Parla Mağaza"da partnyorların məhsulları göstərilir. Alış partnyorun saytında
olur. Parla sizin haqqınızda partnyora heç nə ötürmür; linkə yalnız Parla-nın
kampaniya etiketləri əlavə olunur. Partnyorun saytında onun öz şərtləri və
məxfilik qaydaları tətbiq olunur. Məhsullar sizin rutin, sağlamlıq, test və ya
gündəlik cavablarınıza görə seçilmir; siyahı hamı üçün eynidir və yalnız
seçdiyiniz kateqoriyaya görə süzülür.

### 11.2. Tətbiqdaxili satış (hələ açılmayıb)

Gələcəkdə bəzi məhsullar tətbiqdə satıla bilər. Satıcı ya Parla, ya da brend
olur (brend satır, ödənişi Parla qəbul edir); satıcı ödənişdən əvvəl
göstərilir.

- **Ödəniş:** Epoint ödəniş səhifəsində edilir. Kart məlumatlarınız yalnız
  Epoint səhifəsinə daxil edilir və Parla-ya gəlmir. Ödəniş təsvirində yalnız
  sifariş nömrəsi olur. Epoint-in hesabatındakı kart sahibinin adı, kartın
  maskası və bank istinadları saxlanılmır və jurnala yazılmır.
- **Sifarişdə saxlanılır:** sifariş nömrəsi, hesab, məhsul, onun o vaxtkı adı,
  brend, satıcı, miqdar, məbləğlər, status və Epoint-in əməliyyat nömrəsi.
  Kart və çatdırılma məlumatları saxlanılmır.
- **Çatdırılma məlumatları** sonrakı mərhələdə əlavə olunacaq: şifrələnmiş
  saxlanılacaq və çatdırılmadan sonra silinəcək.
- **Hesab silindikdə** sifarişlər mühasibat uçotu üçün saxlanılır, lakin
  hesab identifikatoru psevdonimlə əvəz olunur.
- İdarə panelində sifarişlər alıcının hesabı göstərilmədən idarə olunur.

## 12. Mesajlar, dəstək və bildirişlər

### 12.1. Elanlar

Parla komandasının elanları "Mesajlar" bölməsində göstərilir. Hansı elanın
göstərilməsini telefon özü (tarix, dil, ölkə) müəyyən edir. Oxunma vəziyyəti
heç yerə göndərilmir.

### 12.2. Dəstək yazışmaları

- **Məqsəd:** suallarınıza cavab vermək.
- **Şifrələmə:** hər mesaj serverdə hesabınıza bağlı açarla (AES-GCM)
  şifrələnir. Bu açar sağlamlıq açarından ayrıdır, buna görə sağlamlıq
  razılığını geri götürmək dəstək yazışmalarını silmir.
- **Kim oxuyur:** yalnız "dəstək" rolu olan əməkdaşlar və adminlər. Panelin
  siyahısında mesaj mətni görünmür. Açılma, cavab və bağlanma audit jurnalına
  yalnız identifikatorlarla yazılır.
- **Saxlanma:** yazışma son mesajdan **12 ay** sonra və ya hesabınız
  silindikdə silinir. Yazışmalar məlumat faylınıza daxildir.
- Biz tibbi məsləhət vermirik. Təcili və ya ciddi halda həkimə müraciət edin.
  Lütfən, dəstək mesajlarında lazım olmayan sağlamlıq məlumatı yazmayın.

### 12.3. Push bildirişləri

- **Təminatçı:** Google-un Firebase Cloud Messaging (FCM) xidməti.
- **Yalnız sizin seçiminizlə:** telefonun icazəsi yalnız "Mesajlar"
  bölməsində "Bildirişlər"i yandırdıqda soruşulur; token yalnız bundan sonra
  saxlanılır.
- **Xidməti bildiriş:** komanda dəstəkdə cavab verdikdə "Parla komandası
  cavab verdi" bildirişi gəlir; cavabın mətni bildirişdə olmur.
- **Marketinq bildirişləri:** yalnız marketinq razılığı verən və profilinin
  dili və ölkəsi kampaniyaya uyğun olan hesablara göndərilir. Alıcılar heç
  vaxt sağlamlıq və ya test cavablarına görə seçilmir. Bildirişlərin mətnində
  fərdi məlumat olmur.
- **Token silinir:** bildirişləri söndürdükdə, hesabdan çıxdıqda, hesab
  silindikdə, FCM tokenin artıq işləmədiyini bildirdikdə və 90 gün
  görünmədikdə.

## 13. Məlumatlarınıza kim çıxış əldə edir

### 13.1. Parla komandası

İdarə paneli yalnız dəvət olunmuş əməkdaşlar üçündür. Rollar:

- **admin** — hər şey, o cümlədən əməkdaş hesabları;
- **redaktor** — məzmun yazır;
- **ekspert** — öz sahəsində məzmunu yoxlayır və təsdiqləyir;
- **dəstək** — dəstək yazışmalarını oxuyur və cavablandırır.

Yalnız adminlər istifadəçi hesabını **yalnız dəqiq e-poçt ünvanı ilə**
axtara bilər (siyahı və ya qismən axtarış yoxdur). Bu zaman yalnız e-poçt,
qeydiyyat tarixi, ölkə, dil, bloklanma vəziyyəti və son razılıq qərarları
görünür. Sağlamlıq məlumatları, test cavabları və doğum ili heç vaxt
göstərilmir. Hər axtarış audit jurnalına yazılır.

Adminlər qaydaları pozan hesabı bloklaya bilər (giriş dayanır, heç nə
silinmir) və e-poçtla müraciət edən istifadəçinin hesabını onun istəyi ilə
silə bilər. Əməkdaşların hər hərəkəti audit jurnalına yalnız
identifikatorlarla yazılır.

### 13.2. Emalçılar (xidmət təminatçıları)

| Təminatçı | Nə üçün | Hansı məlumatlar | Harada |
| --- | --- | --- | --- |
| Amazon Web Services (AWS) | server, verilənlər bazası, ehtiyat nüsxələr, şəkillər, açarlar (KMS), sirlər, jurnallar, WAF | serverdəki bütün məlumatlar (sağlamlıq məlumatları şifrələnmiş) | Frankfurt, Almaniya (eu-central-1) |
| Anacan AI (Amazon Web Services üzərində) | AI məşq planı və məhsul tövsiyələri (yalnız AI razılığı ilə) | seçilmiş cavabların kodları, yaş aralığı, dil | Frankfurt, Almaniya (eu-central-1); model provayderi təsdiqlənəcək |
| anacan.az poçt xidmətinin təminatçısı | info@anacan.az ünvanından giriş kodlarının göndərilməsi | e-poçt ünvanı, giriş kodu | dəqiqləşdirilməlidir |
| Google (Firebase Cloud Messaging) | push bildirişləri (yalnız yandırdıqda) | push tokeni, bildirişin mətni | dəqiqləşdirilməlidir |
| Epoint | ödəniş (tətbiqdaxili satış açıldıqda) | sifariş nömrəsi və məbləğ; kart məlumatlarını siz birbaşa Epoint-ə daxil edirsiniz | Azərbaycan (dəqiqləşdirilməlidir) |

**Emalçı olmayanlar:**

- **Google və Apple (giriş)** ilə daxil olsanız, onlar girişi öz
  qaydaları ilə həyata keçirir; biz yalnız 4.2-də yazılanları alırıq.
- **Cloudflare** yalnız domen adını (DNS) cavablandırır, trafiki görmür.
- **Open Beauty Facts** yalnız serverimizdən axtarış mətnini alır; sizin
  haqqınızda heç nə almır.
- **Apple App Store və Google Play** tətbiqin yayılması üçün öz qaydaları ilə
  işləyir.
- **Telefon, WhatsApp, Instagram:** ekspert profilindən bu proqramlarla əlaqə
  saxladıqda söhbət tətbiqdən kənarda, birbaşa ekspertlə olur; Parla onu
  görmür. Həmin xidmətlərin öz qaydaları tətbiq olunur.
- Tətbiqin şriftləri tətbiqin içindədir; heç bir şrift Google-dan
  yüklənmir, buna görə IP ünvanınız ora getmir.

### 13.3. Dövlət orqanları

Qanunla tələb olunduqda məlumatları səlahiyyətli dövlət orqanlarına verə
bilərik.

Biz fərdi məlumatlarınızı satmırıq.

## 14. Məlumatların saxlandığı yer və sərhədlərarası ötürmə

Serverlərimiz, verilənlər bazası, ehtiyat nüsxələr, şəkillər, açarlar və
jurnallar AWS-in Frankfurt (Almaniya, Avropa İttifaqı) regionunda yerləşir.
Bu o deməkdir ki, Azərbaycandakı istifadəçilərin məlumatları, o cümlədən
şifrələnmiş sağlamlıq məlumatları, Azərbaycandan kənara ötürülür.

## 15. Saxlanma müddətləri

| Məlumat | Müddət |
| --- | --- |
| Hesab məlumatları (e-poçt, doğum ili, ölkə, dil), testin sağlamlıqla bağlı olmayan cavabları | hesab mövcud olduqca; hesab silindikdə dərhal silinir |
| Giriş sessiyaları və yeniləmə tokenləri | hesab silindikdə dərhal silinir; qısamüddətli tokenlərin müddəti öz-özünə bitir |
| Sağlamlıq razılığı ilə serverdə saxlanılan məlumatlar (bölmə 4.5) | razılıq qüvvədə olduqca; razılıq geri götürüldükdə və ya hesab silindikdə dərhal silinir |
| Öz rutinlərin qeydləri, məşq jurnalı, boşqab qeydləri | ən çox 90 gün |
| Razılıq qeydləri | hesab mövcud olduqca; hesab silindikdən sonra **3 il**, psevdonimlə |
| Audit jurnalı (yalnız identifikatorlar) | **1 il**; hesab silindikdə identifikator psevdonimlə əvəz olunur |
| Dəstək yazışmaları | son mesajdan **12 ay** sonra və ya hesab silindikdə |
| Push tokeni | bildirişlər söndürülənə, hesabdan çıxılana, hesab silinənə qədər; 90 gün görünmədikdə silinir |
| Gündəlik aktivlik işarələri (HMAC) | **30 gün** |
| İstifadə üzrə gündəlik ümumi saylar (hesab üzrə deyil) | **24 ay** |
| Sifarişlər | mühasibat uçotu üçün lazım olan müddət; hesab silindikdən sonra psevdonimlə |
| Çatdırılma məlumatları (gələcəkdə) | çatdırılmaya qədər, şifrələnmiş |
| Məhsul axtarışının keşi (yalnız mətn, sizinlə əlaqəsiz) | 10 dəqiqə |
| Server jurnalları | 30 gün |
| Verilənlər bazasının ehtiyat nüsxələri | 14 gün |
| Telefonda: vərdiş qeydləri | 90 gün; tətbiq yenidən quraşdırıldıqda və ya hesab silindikdə silinir |
| Telefonda: gündəlik, xatırlatma ayarları, sənədlərin nüsxələri | siz silənə, hesab silinənə və ya tətbiq yenidən quraşdırılana qədər |

Hamiləlik barədə cavab müəyyən müddətdən sonra yenidən soruşulur: dəri
testində "hamiləyəm", "əmizdirirəm" və "hamiləlik planlaşdırıram" cavabları
12 aydan, idman sorğusunda "hamiləyəm" 12 aydan, "doğuşdan sonrakı altı ay"
isə 6 aydan sonra. Cavabın verildiyi ay şifrəli məlumatın içində saxlanılır.
Siz cavabı təsdiqləyənə, dəyişənə və ya silənə qədər ana səhifədə xatırlatma
görünür və köhnə cavab ehtiyatlı seçim kimi tətbiq olunmağa davam edir;
heç nə avtomatik silinmir.

## 16. Təhlükəsizlik

- Bütün əlaqə HTTPS ilədir; HTTPS Frankfurtdakı yük balanslaşdırıcısında
  bitir, üçüncü tərəf CDN istifadə olunmur.
- Verilənlər bazası, ehtiyat nüsxələri, sirlər və jurnallar KMS açarı ilə
  şifrələnir. Sağlamlıq məlumatları əlavə olaraq hər istifadəçi üçün ayrıca
  açarla şifrələnir.
- Verilənlər bazası və şəkillər anbarı açıq internetdən əlçatan deyil.
- WAF məlum zərərli ünvanları bloklayır və giriş sorğularını məhdudlaşdırır.
- Razılıq və audit jurnalları yalnız əlavə oluna bilər; verilənlər bazası
  digər dəyişiklikləri özü rədd edir.
- Əməkdaşların girişi rollarla məhdudlaşdırılır, hər hərəkət audit olunur,
  panel sessiyası ən çox 12 saat davam edir.

## 17. Hüquqlarınız

Sizin aşağıdakı hüquqlarınız var:

- **Məlumat almaq və çıxış:** sizin haqqınızda hansı məlumatları emal
  etdiyimizi bilmək.
- **Məlumatların surəti və köçürülməsi:** Profil → Məxfilik mərkəzi →
  "Datamı yüklə". Fayl (JSON) bizim serverdə saxladığımız hər şeyi
  (sağlamlıq cavabları açılmış şəkildə, dəstək yazışmaları daxil), həmçinin
  bu telefondakı vərdiş qeydlərini, öz rutinlərinizi, siyahılarınızı, idman
  məlumatlarını, gündəliyinizi və xatırlatma ayarlarını ehtiva edir. Fayl
  həmin an yaradılır, telefonun paylaşma menyusu ilə sizə verilir və
  serverimizdə saxlanılmır.
- **Düzəliş:** yanlış məlumatın düzəldilməsi.
- **Silmə:** hesabınızı tətbiqdə istənilən vaxt silə bilərsiniz (bölmə 18).
  Telefondakı vərdiş qeydlərini ayrıca silə bilərsiniz.
- **Razılığı geri götürmək:** Məxfilik mərkəzində, istənilən vaxt.
- **Emalın məhdudlaşdırılması və etiraz:** qanuni maraq əsasında emala etiraz
  etmək.
- **Şikayət:** səlahiyyətli nəzarət orqanına şikayət vermək.

Tətbiqdə edilə bilməyən sorğular üçün {{email}} ünvanına yazın.
Sorğunuzu qeydiyyatdan keçdiyiniz e-poçt ünvanından göndərin ki, hesabın
sizə məxsus olduğunu yoxlaya bilək.

## 18. Hesabın silinməsi

Profil → Məxfilik mərkəzi → "Hesabı sil". Təsdiq üçün "SİL" sözünü yazmaq
lazımdır. Silmədən əvvəl məlumatlarınızı yükləyə bilərsiniz.

**Dərhal, bir əməliyyatda silinir:** profiliniz, test cavablarınız, sağlamlıq
məlumatlarınız və onların şifrə açarı, öz rutinləriniz, məhsul seçimləri və
siyahılar, idman və boşqab məlumatları, dəstək yazışmaları, push tokeni,
aktivlik işarələri, giriş hesabınız, sessiyalar və yeniləmə tokenləri.
**Bu telefonda** vərdiş qeydləri, gündəlik, öz rutinlərin nüsxəsi və
xatırlatma ayarları da silinir; xatırlatmalar ləğv olunur.

**Adınız və e-poçtunuz olmadan, psevdonimlə qalır:** razılıq tarixçəsi
(3 il), təhlükəsizlik (audit) qeydləri (1 il) və tətbiqdaxili sifarişlər
(mühasibat uçotu üçün). Psevdonim hesab identifikatorunun gizli açarla
HMAC-idir.

**Diqqət:** başqa telefonlarda daxil olmusunuzsa, oradakı telefon məlumatları
tətbiq həmin telefonlardan silinənə qədər qalır.

Hesabınızı e-poçtla müraciət edərək də sildirə bilərsiniz. Admin eyni silmə
prosesini işə salır.

## 19. Yaş məhdudiyyəti

Parla yalnız 18 yaş və yuxarı şəxslər üçündür. Yaş həm tətbiqdə, həm də
serverdə yoxlanılır. 18 yaşdan kiçik şəxs üçün hesab yaradılmır və onun daxil
etdiyi heç nə saxlanılmır. 18 yaşdan kiçik şəxsin məlumatlarının bizə
çatdığını bilsəniz, {{email}} ünvanına yazın.

## 20. Avtomatlaşdırılmış qərarlar

Qulluq rutini, idman planı və məhsul seçimi təklifləri test cavablarınız
əsasında əvvəlcədən müəyyən edilmiş qaydalarla qurulur. Qaydalar ehtiyatlıdır:
məsələn, hamiləlikdə uyğun olmayan addım, cavab "xeyr" olmadıqca, rutinə
daxil edilmir. Bu təkliflər sizin üçün hüquqi nəticə doğurmur və tibbi
qərar deyil. Siz təklifi qəbul etməyə borclu deyilsiniz. Profilləşdirmə
reklam və ya marketinq üçün istifadə olunmur.

## 21. Ekspertlər və digər şəxslər

Tətbiqdə göstərilən ekspertlərin profilləri (ad, ixtisas, əlaqə, foto)
ekspertlərin imzalı razılığı ilə dərc olunur. Məzmundakı şəkillərdə göstərilən
digər şəxslər üçün yazılı icazə tələb olunur. Bu şəxslərin məlumatları ayrıca
razılıq sənədləri ilə tənzimlənir.

## 22. Bu siyasətdə dəyişikliklər

Siyasəti dəyişdikdə yeni versiyanı tətbiqdə dərc edirik və tarixini
yeniləyirik. Mühüm dəyişikliklər barədə tətbiqdə xəbər veririk. Razılıq
mətni dəyişdikdə köhnə mətn dəyişdirilmir; yeni versiya əlavə olunur və
razılığınız yenidən soruşulur.

## 23. Əlaqə

- Şirkət: {{legalName}}
- Hüquqi ünvan: {{address}}
- E-poçt: {{email}}
- Məlumatların qorunması üzrə məsul şəxs: {{dpo}}
