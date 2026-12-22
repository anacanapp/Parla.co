# Parla — Gizlilik politikası

- Yürürlük tarihi: {{effectiveDate}}
- Belge sürümü: 3

*Bu metin, Azerbaycan Türkçesi metnin çevirisidir; metinler arasında farklılık olması hâlinde Azerbaycan Türkçesi metin esas alınır.*

## 1. Biz kimiz

Parla uygulaması (bundan sonra "Parla", "biz") aşağıdaki şirket tarafından
sunulmaktadır.

- Şirket: {{legalName}}
- VÖEN (vergi kimlik numarası): {{taxId}}
- Kanuni adres: {{address}}
- İletişim e-postası: {{email}}
- Veri koruma sorumlusu: {{dpo}}

Bu politikada açıklanan kişisel veri işleme faaliyetlerinin amaçlarını ve
araçlarını biz belirleriz.

Bu politika, Azerbaycan Cumhuriyeti'nin "Kişisel Veriler Hakkında" Kanunu'na
dayanmaktadır. Ayrıca Avrupa Birliği Genel Veri Koruma Tüzüğü'nü (GDPR) yüksek
bir standart olarak esas alırız.

## 2. Kısaca

- Parla, 18 yaş ve üzerindeki kadınlar için bir güzellik ve bakım rehberidir.
  Tıbbi tavsiye vermez, teşhis koymaz, tedavi etmez ve doktorun yerini tutmaz.
- Yalnızca gerekli olanı saklarız: giriş için e-posta, doğum yılı, ülke ve dil.
- Sağlıkla ilgili yanıtlar sunucuda yalnızca ayrı ve açık sağlık rızanızla,
  şifrelenmiş olarak saklanır.
- Alışkanlık kayıtları (su, uyku, hareket, rutin kayıtları) ve günlük hiçbir
  zaman sunucuya gönderilmez; bunlar yalnızca telefonunuzda kalır.
- Dört rıza (sağlık, analitik, pazarlama, AI) birbirinden ayrıdır ve hepsi
  varsayılan olarak kapalıdır. Bunları istediğiniz zaman geri alabilirsiniz.
- Kişisel verilerinizi satmayız ve reklamverenlere vermeyiz.
- Verilerinizi doğrudan uygulamadan indirebilir ve hesabınızı hemen
  silebilirsiniz.

## 3. Hiçbir zaman toplamadığımız veriler

Parla aşağıdakileri sormaz ve saklamaz:

- adınız;
- telefon numaranız;
- tam doğum tarihiniz (yalnızca doğum yılı saklanır);
- bulunduğunuz yer (konum verileri);
- reklam kimliği;
- fotoğraflarınız (kullanıcılar uygulamaya fotoğraf yüklemez);
- kilonuz ve boyunuz.

## 4. Hangi verileri işliyoruz

### 4.1. Hesap verileri

- **E-posta adresi** — uygulamaya giriş için.
- **Doğum yılı** — 18+ yaş kontrolü ve yaşa uygun rutin için. Tam doğum
  tarihi saklanmaz. Bu yıl 18 yaşını dolduracak kişiye doğum gününün geçip
  geçmediği sorulur; yalnızca doğum yılı saklanır. 18 yaşından küçük kişi için
  hesap oluşturulmaz ve girdiği hiçbir şey saklanmaz.
- **Ülke** — hizmetin açık olduğu pazarı belirlemek için. Şu anda yalnızca
  Azerbaycan açıktır.
- **Arayüz dili** — Azerbaycan Türkçesi, Türkçe, Rusça, İngilizce, Kazakça, Özbekçe, Türkmence, Kırgızca veya Gürcüce.
- **Kayıt tarihi.**

### 4.2. Giriş verileri

Giriş için e-postanız ve şifreniz kullanılır. Şifrenin kendisi hiçbir zaman
saklanmaz: sunucuda yalnızca şifreden geri elde edilemeyen tek yönlü bir
Argon2 özeti saklanır, bu nedenle Parla çalışanları şifrenizi göremez. Hesap
oluşturduğunuzda veya şifrenizi sıfırladığınızda, adresin size ait olduğunu
doğrulamak için e-postanıza info@anacan.az adresinden SMTP ile tek kullanımlık
bir kod gönderilir. Birkaç hatalı denemeden sonra hesabı korumak için o
e-postayla giriş birkaç dakikalığına durdurulur. Giriş oturumu ve oturumu
yenilemek için kullanılan token'lar sunucuda saklanır; kısa süreli giriş
token'larının süresi kendiliğinden sona erer.

**Google veya Apple ile giriş (isteğe bağlı).** E-posta ve şifre
yerine Google veya Apple hesabınızla da giriş yapabilirsiniz. Bu durumda
Google veya Apple adresinizi doğrular ve biz yalnızca o hizmetteki hesap
kimliğinizi ve e-posta adresinizi saklarız (Apple'da "E-postamı Gizle"
seçerseniz Apple'ın verdiği yönlendirme adresini). Adınızı ve profil
fotoğrafınızı saklamayız: Apple'dan bunları hiç istemeyiz, Google giriş
belirtecinde gönderse bile dikkate alınmaz. Aynı doğrulanmış e-postayla
zaten bir hesabınız varsa giriş o hesaba bağlanır. Apple ile girişte
bağlantıyı sonlandırmak için gereken Apple belirteci sunucuda saklanır;
hesabınızı sildiğinizde Parla'nın Apple Kimliğinize erişimi Apple'da da
iptal edilir. Google ve Apple bu girişte kendi gizlilik politikalarıyla
bağımsız olarak hareket eder.

### 4.3. Rıza kayıtları

Her rıza kararınız (verilmesi veya geri alınması) ayrı bir kayıt olarak
saklanır: rızanın türü, karar, gösterilen metnin sürümü, bu metnin sizin
dilinizdeki tam nüshasının SHA-256 özeti (hash), dil, kararın verildiği yer
(uygulama veya web) ve zaman. Bu kayıtlar değiştirilmez; her değişiklik yeni
bir kayıt olarak eklenir.

### 4.4. Testin sağlıkla ilgili olmayan yanıtları

Bakım testindeki cilt ve saç tipi, hedefler ve alışkanlıklar hakkındaki
yanıtlar sunucuda hesabınıza bağlı olarak saklanır. Bunlar size kişisel bir
rutin oluşturmak için kullanılır.

### 4.5. Sağlık rızasıyla saklanan veriler

Yalnızca sağlık rızası verdiğinizde sunucuda şifrelenmiş olarak saklanır:

- testteki sağlık yanıtları: cilt durumları (teşhisler), alerjiler,
  hamilelik ve kullandığınız ilaç kategorileri;
- kendi oluşturduğunuz rutinler ve bunların günlük kayıtları (serbest metin
  sağlık verisi içerebilir);
- ürün tercihleriniz, en son kontrol ettiğiniz 20 ürün ve alışveriş listeniz
  (en fazla 100 ürün);
- spor anketine verdiğiniz yanıtlar (hedefler, seviye, hamilelik veya doğum
  sonrası altı ay, ağrı veya sakatlık, doktor kısıtlaması), antrenman günlüğü
  (90 gün) ve ses ayarı;
- günlük tabak kayıtları: her gün hangi besin gruplarını tükettiğiniz
  (kalori, ağırlık veya miktar yoktur; 90 gün).

Rıza olmadan bu veriler yalnızca telefonunuzda kalır (bkz. bölüm 8).

### 4.6. Destek yazışmaları

Uygulamadaki "Destek" bölümünden gönderdiğiniz mesajlar ve ekibin yanıtları
(bkz. bölüm 12).

### 4.7. Bildirim token'ı

Yalnızca "Bildirimler"i kendiniz açtığınızda telefonunuzun push token'ı ve
platformu (iOS veya Android) saklanır (bkz. bölüm 12).

### 4.8. Kullanım istatistikleri

Yalnızca analitik rızasıyla (bkz. bölüm 9).

### 4.9. Siparişler

Uygulama içi satış açıldıktan sonra verdiğiniz siparişler (bkz. bölüm 11).

### 4.10. Ürün araması

Ürün adı veya markaya göre yapılan arama bizim sunucumuz üzerinden geçer.
Sunucu, Parla'nın kendi kataloğunda ve Open Beauty Facts açık veri tabanında
arama yapar. Uygulama Open Beauty Facts'e doğrudan bağlanmaz, bu nedenle IP
adresiniz oraya ulaşmaz. Arama sözcükleri saklanmaz, günlüğe (log) yazılmaz
ve sizinle ilişkilendirilmez; sunucu yalnızca arama metnine göre 10 dakikalık
bir önbellek tutar.

### 4.11. Teknik veriler

Uygulama sunucumuzla HTTPS üzerinden iletişim kurar. Bu sırada IP adresiniz
teknik olarak işlenir. Güvenlik duvarı (AWS WAF), bir IP adresinden gelen
giriş isteklerinin sayısını sınırlar. Yük dengeleyici ve WAF erişim günlükleri
(IP adresleriyle birlikte) saklanmaz; yalnızca toplam sayılar kalır. Sunucu
günlükleri 30 gün saklanır.

## 5. Amaçlar ve hukuki dayanaklar

| Amaç | Veriler | Önerilen hukuki dayanak |
| --- | --- | --- |
| Hesap oluşturma, giriş, hesabın yönetimi | e-posta, giriş kodları ve oturumlar, ülke, dil | sözleşmenin ifası (GDPR md. 6(1)(b)) |
| 18+ yaş kontrolü | doğum yılı | sözleşmenin ifası; meşru menfaat (GDPR md. 6(1)(f)) |
| Kişisel bakım rutini | testin sağlıkla ilgili olmayan yanıtları | sözleşmenin ifası |
| Sağlık verileriyle kişisel bakım, spor ve beslenme planı | bölüm 4.5 | açık rıza (GDPR md. 9(2)(a) ve md. 6(1)(a)) |
| Rızaların ispatı | rıza kayıtları | hukuki yükümlülük (GDPR md. 7(1)); meşru menfaat |
| Güvenlik, kötüye kullanımın önlenmesi, denetim | denetim günlüğü (yalnızca kimlikler), IP adresi (geçici), hesabın engellenmesi | meşru menfaat; hukuki yükümlülük (GDPR md. 32) |
| Destek taleplerine yanıt | destek yazışmaları | sözleşmenin ifası; meşru menfaat |
| Destek yanıtına ilişkin hizmet bildirimi | push token'ı | bildirimleri açmanız (rıza) |
| Pazarlama bildirimleri | push token'ı, profilin dili ve ülkesi | pazarlama rızası |
| Kullanım istatistikleri | bölüm 9 | analitik rızası |
| Genel anonim istatistikler (hesapların, kayıtların, yaş gruplarının, ülke ve dilin, rıza kararlarının, sağlıkla ilgili olmayan test yanıtlarının sayısı) | hesap verileri, testin sağlıkla ilgili olmayan yanıtları | meşru menfaat |
| Sipariş, ödeme, iade ve muhasebe | sipariş verileri | sözleşmenin ifası; hukuki yükümlülük |
| Hukuki taleplere yanıt, hakların korunması | gerektiği kadar | hukuki yükümlülük; meşru menfaat |

## 6. Rızalar

Parla dört ayrı rıza ister. Hepsi varsayılan olarak kapalıdır ve hiçbiri
uygulamanın kullanılması için zorunlu değildir. Rıza yalnızca rıza metninin
güncel sürümü için verilebilir; geri alınması ise her zaman mümkündür.
Rızanın geri alınması, geri alınmadan önceki işlemenin hukuka uygunluğunu
etkilemez.

Rızalarınızı Profil → Gizlilik merkezi → Onaylar bölümünden
yönetebilirsiniz.

### 6.1. Sağlık rızası

Güncel metin (sürüm `health-2026-11-draft6`):

> "Cilt durumları, alerjiler, hamilelik ve kullandığım ilaç kategorileri
> hakkındaki yanıtlarımın, kendi oluşturduğum rutinlerin ve bunların günlük
> kayıtlarının, ürün tercihlerimin, kontrol ettiğim ürünlerin ve alışveriş
> listemin, spor anketine verdiğim yanıtların (hamilelik, sakatlıklar,
> hedefler) ve yaptığım antrenmanların, ayrıca günlük tabak kayıtlarımın
> yalnızca bana kişisel ve güvenli bir bakım, spor ve beslenme planı
> oluşturmak ve saklamak amacıyla işlenmesine açık rıza veriyorum. Bu veriler
> şifrelenmiş olarak saklanır, üçüncü taraflara aktarılmaz ve analitikte
> kullanılmaz. Rızamı istediğim zaman Ayarlar → Gizlilik bölümünden geri
> alabilirim; bu durumda söz konusu veriler 24 saat içinde sunucudan silinir."

Önceki sürümler daha az veriyi kapsıyordu. Eski bir sürüme rıza verdiyseniz,
eski rıza kapsadığı veriler için geçerliliğini korur; kapsamadığı veriler
yalnızca telefonunuzda kalır. Uygulama size yeni metni gösterir ve
"Onaylıyorum" veya "Şimdi değil" seçeneğini seçebilirsiniz. Eski kayıt
değiştirilmez.

**Geri aldığınızda:** sağlık yanıtlarınızın, kendi rutinlerinizin, ürün
tercihlerinizin ve alışveriş listenizin, spor ve tabak verilerinizin
sunucudaki kopyası ve bunların şifreleme anahtarı hemen, tek bir işlemle
silinir. Telefondaki kopyalar kalır. Rutin daha temkinli oluşturulur. Rızayı
daha sonra yeniden verebilirsiniz.

### 6.2. Analitik rızası

Güncel metin (sürüm `analytics-2026-11-draft2`):

> "Uygulamanın nasıl kullanıldığını anlamak amacıyla, kimliğimi doğrudan
> ortaya koymayan bir tanımlayıcıyla kullanım istatistiklerinin (açılan
> ekranlar, kullanılan özellikler) toplanmasını kabul ediyorum. Sağlık
> yanıtlarım hiçbir zaman analitiğe gönderilmez."

**Geri aldığınızda:** uygulama saymayı ve göndermeyi durdurur, hesabınızın
günlük etkinlik işaretleri silinir (bkz. bölüm 9).

### 6.3. Pazarlama rızası

Güncel metin (sürüm `marketing-2026-11-draft2`):

> "Parla yenilikleri ve önerileri hakkında e-posta almayı kabul ediyorum.
> Herhangi bir e-postadaki bağlantıyla abonelikten çıkabilirim."

Bu rıza mevcutsa ve bildirimleri açtıysanız, Parla'nın yenilikleri hakkında
push bildirimleri de alabilirsiniz (bkz. bölüm 12).

**Geri aldığınızda:** size pazarlama bildirimleri veya e-postaları gönderilmez.

### 6.4. Yapay zekâ (AI) ile kişiselleştirme rızası

Güncel metin (sürüm `ai-2026-12-draft1`):

> "Spor anketine ve bakım sorularına (yüz, makyaj, vücut, el ve ayak, saç)
> verdiğim yanıtların, sakatlıklar ve cilt durumu hakkındaki yanıtlarım
> dahil, ayrıca yaş aralığımın bana kişisel bir antrenman planı ve ürün
> önerileri hazırlamak amacıyla yapay zekâ hizmetine (Anacan AI, Amazon
> Web Services’in Frankfurt’taki sunucuları) gönderilmesine açık rıza
> veriyorum. Adım, e-postam ve hesap kimliğim gönderilmez. Öneriler bilgi
> amaçlıdır, doktor veya uzman tavsiyesinin yerini tutmaz. Rızamı
> istediğim zaman Ayarlar → Gizlilik bölümünden geri alabilirim; bundan
> sonra hiçbir şey gönderilmez."

Bu rıza kayıt sırasında sorulmaz: AI koçu veya "Sana özel" bölümünü ilk kez
açtığınızda tam metniyle ayrıca sorulur. AI'a yalnızca seçtiğiniz cevapların
kodları, yaş aralığınız (örneğin "25–34") ve dil gönderilir; ad, e-posta,
hesap kimliği ve serbest metin gönderilmez. Doktor kısıtlaması, hamilelik
veya doğum sonrası dönemde AI antrenman planı hazırlanmaz; bir uyarı
belirtisi seçilirse AI'a hiçbir şey gönderilmez ve doktora başvurmanız
önerilir. "Sana özel" sonuçları yalnızca telefonunuzda saklanır; AI
antrenman planı spor verilerinizle birlikte saklanır (bkz. bölüm 4.5 ve 8).

**Geri aldığınızda:** AI'a hiçbir şey gönderilmez; standart (kurallara
dayalı) plan ve öneriler çalışmaya devam eder.

## 7. Sağlık verilerini nasıl koruyoruz

- Sağlık verileri her kullanıcı için ayrı bir anahtarla (AES-256-GCM)
  şifrelenir. Bu anahtarın kendisi bir AWS KMS anahtarıyla korunur ve
  hesabınıza bağlıdır: başka bir hesaba taşınan kayıt açılamaz.
- Rızanızı geri aldığınızda veya hesabınızı sildiğinizde anahtar silinir ve
  sunucudaki veriler okunamaz hâle gelir.
- Parla ekibi, yöneticiler dâhil, yönetim panelinde sağlık yanıtlarınızı,
  rutinlerinizi, listelerinizi, spor ve beslenme verilerinizi göremez.
- Sağlık verileri analitikte, reklamda, bannerların veya ürünlerin
  seçilmesinde, pazarlama bildirimlerinin alıcılarının seçilmesinde
  kullanılmaz.
- "Endişe verici belirtiler" sorusuna verilen yanıt yalnızca "doktora
  başvurun" ekranının gösterilip gösterilmeyeceğini belirler. Bu yanıt
  telefonda kalır; sunucu onu kabul etmez.

## 8. Yalnızca telefonunuzda kalan veriler

Aşağıdakiler sunucumuza gönderilmez ve biz bunları işlemeyiz:

- **Alışkanlık kayıtları:** su, uyku, hareket ve rutin adımlarının
  kayıtları, haftalık adımlar. Yalnızca kayıt bulunan günler saklanır, 90
  günden eski olanlar otomatik olarak silinir. Sağlık rızası verseniz bile bu
  kayıtlar telefonda kalır.
- **Günlük:** Günlük bölümüne yazdığınız metin, sağlık rızasıyla bile, hiçbir
  zaman sunucuya gönderilmez. Yalnızca telefonunuzda şifrelenmiş olarak
  saklanır; Parla onu işlemez ve Parla ekibi onu göremez. Telefonunuzu
  kaybederseniz veya uygulamayı silerseniz günlük de kaybolur. Bir
  yazı en fazla 4000 karakter, toplamda en fazla 1500 yazı olabilir.
- **Hatırlatıcılar:** sabah ve akşam rutini ile uyku kaydı için
  hatırlatıcıları telefonun kendisi planlar. Ayarlar (yalnızca açık/kapalı ve
  saat) telefonda saklanır. Hatırlatıcı metinleri nötrdür ve kilit ekranında
  sağlık bilgisi göstermez.
- **Sağlık rızası olmadan:** kendi rutinleriniz, ürün tercihleri, alışveriş
  listesi, spor ve tabak verileri.
- Uygulamanın çevrimdışı çalışabilmesi için telefonda sunucudaki belgelerin
  şifrelenmiş bir kopyası da saklanır.

Bu veriler telefonun güvenli belleğinde (iOS Keychain, Android'de
Android Keystore anahtarıyla şifrelenmiş) her hesap için ayrı ayrı saklanır;
aynı telefonu kullanan başka bir kişi bunları göremez. Hesaptan çıkış
yaptığınızda, aynı hesapla bir sonraki giriş için kalır. Uygulama yeniden
yüklendiğinde ilk açılışta eski kayıtlar silinir. Başka telefonlarda da giriş
yaptıysanız, o telefonlardaki kayıtlar uygulama oradan silinene kadar kalır.

Bu verileri Gizlilik merkezinden silebilir veya veri dosyasına
ekleyebilirsiniz (bkz. bölüm 17).

## 9. Kullanım istatistikleri (yalnızca analitik rızasıyla)

Rıza yoksa uygulama hiçbir şey saymaz ve göndermez.

**Neler sayılır:** uygulamanın açılması ve sürümü, açılan araç ekranları,
açılan makale, tarif ve ürünler, gösterilen ve dokunulan bannerlar, ürün
düğmelerine dokunmalar. Sağlık veya test yanıtları, arama sözcükleri, ürün
adları ve günlüğün içeriği hiçbir zaman sayılmaz (günlük için yalnızca
ekranın açılması sayılır).

**Nasıl:** sayılar uygulamanın belleğinde bekler ve küçük paketler hâlinde,
yalnızca platform (iOS/Android) bilgisiyle gönderilir.

**Sunucu neleri saklar:**

- Günlük toplam sayılar: gün, ülke (profilden, cihazdan değil), platform,
  olay ve hedef. Hesap bazında satır yoktur. Bu sayılar **24 ay** saklanır.
- Aktif hesapları saymak için her gün için bir işaret: hesap kimliğinin
  gizli bir anahtarla oluşturulan HMAC'i, kimliğin kendisi değil. İşaretler
  **30 gün** saklanır, ardından günlük, haftalık ve aylık toplam sayılara
  dönüştürülerek silinir.
- Analitik rızasını geri aldığınızda veya hesabınızı sildiğinizde hesabınıza
  ait tüm işaretler silinir.

Yönetim panelinde yalnızca toplam sayılar görünür; dökümlerde 10'dan küçük
sayılar "<10" olarak gösterilir. Tek bir kullanıcı hakkında hiçbir şey
gösterilmez.

## 10. Reklam, bannerlar ve marka siteleri

- Uygulamada Parla'nın kendi bannerları ve markaların ücretli kampanyaları
  gösterilebilir. Ücretli kampanyalar her zaman "Reklam · marka adı" ibaresiyle
  işaretlenir.
- **Bannerlar sizinle ilgili verilere göre seçilmez.** Sunucu yayımlanmış
  tüm bannerları herkese aynı şekilde gönderir. Hangi bannerın gösterileceğini
  telefonun kendisi tarih, dil, profilinizdeki ülke ve açtığınız sayfanın
  konusu (örneğin makalenin kategorisi) temelinde belirler. Bunun için sizin
  hakkınızda hiçbir şey gönderilmez. Sağlık, test ve günlük yanıtları
  hedefleme için kullanılamaz.
- **Marka siteleri:** böyle bir bannera dokunduğunuzda uygulama önce size
  sorar ve sitenin adını gösterir. Bağlantıya yalnızca Parla'nın kampanya
  etiketleri (`utm_source=parla`, `utm_medium=app`, `utm_campaign=parla-<numara>`)
  eklenir. Kullanıcı veya cihaz kimliği eklenmez. Markanın sitesinde markanın
  kendi gizlilik kuralları geçerlidir.
- **Reklamverenlere raporlar:** reklamverenler yalnızca toplam sayıları alır
  (gösterim, dokunma, dokunma oranı, gün ve banner bazında). 10'dan küçük
  sayılar gizlenir. Bu sayılar yalnızca analitik rızası veren kullanıcılardan
  toplanır.
- **Reklamverenlerin verileri:** yönetim panelinde reklamveren şirketin adı,
  genel e-postası (isteğe bağlı), sözleşme numarası ve tarihleri saklanır.
  İrtibat kişisinin adı ve telefonu panele yazılmaz; bunlar imzalanmış
  sözleşmede kalır.

## 11. Mağaza

### 11.1. İş ortağı ürünleri

"Parla Mağaza"da iş ortaklarının ürünleri gösterilir. Satın alma iş ortağının
sitesinde gerçekleşir. Parla sizin hakkınızda iş ortağına hiçbir şey
aktarmaz; bağlantıya yalnızca Parla'nın kampanya etiketleri eklenir. İş
ortağının sitesinde onun kendi şartları ve gizlilik kuralları geçerlidir.
Ürünler rutin, sağlık, test veya günlük yanıtlarınıza göre seçilmez; liste
herkes için aynıdır ve yalnızca seçtiğiniz kategoriye göre filtrelenir.

### 11.2. Uygulama içi satış (henüz açılmadı)

Gelecekte bazı ürünler uygulamada satılabilir. Satıcı ya Parla ya da marka
olur (marka satar, ödemeyi Parla tahsil eder); satıcı ödemeden önce
gösterilir.

- **Ödeme:** Epoint ödeme sayfasında yapılır. Kart bilgileriniz yalnızca
  Epoint sayfasına girilir ve Parla'ya ulaşmaz. Ödeme açıklamasında yalnızca
  sipariş numarası yer alır. Epoint raporundaki kart sahibinin adı, kartın
  maskelenmiş numarası ve banka referansları saklanmaz ve günlüğe yazılmaz.
- **Siparişte saklananlar:** sipariş numarası, hesap, ürün, ürünün o andaki
  adı, marka, satıcı, miktar, tutarlar, durum ve Epoint işlem numarası.
  Kart ve teslimat bilgileri saklanmaz.
- **Teslimat bilgileri** sonraki bir aşamada eklenecektir: şifrelenmiş olarak
  saklanacak ve teslimattan sonra silinecektir.
- **Hesap silindiğinde** siparişler muhasebe için saklanır, ancak hesap
  kimliği bir psödonimle değiştirilir.
- Yönetim panelinde siparişler alıcının hesabı gösterilmeden yönetilir.

## 12. Mesajlar, destek ve bildirimler

### 12.1. Duyurular

Parla ekibinin duyuruları "Mesajlar" bölümünde gösterilir. Hangi duyurunun
gösterileceğini telefonun kendisi (tarih, dil, ülke) belirler. Okunma durumu
hiçbir yere gönderilmez.

### 12.2. Destek yazışmaları

- **Amaç:** sorularınızı yanıtlamak.
- **Şifreleme:** her mesaj sunucuda hesabınıza bağlı bir anahtarla (AES-GCM)
  şifrelenir. Bu anahtar sağlık anahtarından ayrıdır, bu nedenle sağlık
  rızasını geri almak destek yazışmalarını silmez.
- **Kimler okur:** yalnızca "destek" rolüne sahip çalışanlar ve yöneticiler.
  Panelin listesinde mesaj metni görünmez. Açma, yanıtlama ve kapatma
  işlemleri denetim günlüğüne yalnızca kimliklerle yazılır.
- **Saklama:** yazışma, son mesajdan **12 ay** sonra veya hesabınız
  silindiğinde silinir. Yazışmalar veri dosyanıza dâhildir.
- Tıbbi tavsiye vermeyiz. Acil veya ciddi bir durumda doktora başvurun.
  Lütfen destek mesajlarında gerekli olmayan sağlık bilgilerini yazmayın.

### 12.3. Push bildirimleri

- **Sağlayıcı:** Google'ın Firebase Cloud Messaging (FCM) hizmeti.
- **Yalnızca sizin tercihinizle:** telefonun izni yalnızca "Mesajlar"
  bölümünde "Bildirimler"i açtığınızda istenir; token yalnızca bundan sonra
  saklanır.
- **Hizmet bildirimi:** ekip destekte yanıt verdiğinde "Parla ekibi yanıt
  verdi" bildirimi gelir; yanıtın metni bildirimde yer almaz.
- **Pazarlama bildirimleri:** yalnızca pazarlama rızası veren ve profilinin
  dili ve ülkesi kampanyaya uygun olan hesaplara gönderilir. Alıcılar hiçbir
  zaman sağlık veya test yanıtlarına göre seçilmez. Bildirimlerin metninde
  kişisel veri yer almaz.
- **Token silinir:** bildirimleri kapattığınızda, hesaptan çıkış yaptığınızda,
  hesap silindiğinde, FCM token'ın artık çalışmadığını bildirdiğinde ve 90
  gün boyunca görülmediğinde.

## 13. Verilerinize kimler erişir

### 13.1. Parla ekibi

Yönetim paneli yalnızca davet edilmiş çalışanlar içindir. Roller:

- **yönetici (admin)** — her şey, çalışan hesapları dâhil;
- **editör** — içerik yazar;
- **uzman** — kendi alanındaki içeriği kontrol eder ve onaylar;
- **destek** — destek yazışmalarını okur ve yanıtlar.

Yalnızca yöneticiler bir kullanıcı hesabını **yalnızca tam e-posta adresiyle**
arayabilir (liste veya kısmi arama yoktur). Bu durumda yalnızca e-posta,
kayıt tarihi, ülke, dil, engellenme durumu ve son rıza kararları görünür.
Sağlık verileri, test yanıtları ve doğum yılı hiçbir zaman gösterilmez. Her
arama denetim günlüğüne yazılır.

Yöneticiler kuralları ihlal eden bir hesabı engelleyebilir (giriş durur,
hiçbir şey silinmez) ve e-posta ile başvuran kullanıcının hesabını onun
talebi üzerine silebilir. Çalışanların her işlemi denetim günlüğüne yalnızca
kimliklerle yazılır.

### 13.2. Veri işleyenler (hizmet sağlayıcılar)

| Sağlayıcı | Ne için | Hangi veriler | Nerede |
| --- | --- | --- | --- |
| Amazon Web Services (AWS) | sunucu, veri tabanı, yedekler, görseller, anahtarlar (KMS), gizli bilgiler, günlükler, WAF | sunucudaki tüm veriler (sağlık verileri şifrelenmiş) | Frankfurt, Almanya (eu-central-1) |
| Anacan AI (Amazon Web Services üzerinde) | AI antrenman planı ve ürün önerileri (yalnızca AI rızasıyla) | seçilen cevapların kodları, yaş aralığı, dil | Frankfurt, Almanya (eu-central-1); model sağlayıcısı teyit edilecek |
| anacan.az e-posta hizmetinin sağlayıcısı | info@anacan.az adresinden giriş kodlarının gönderilmesi | e-posta adresi, giriş kodu | netleştirilecek |
| Google (Firebase Cloud Messaging) | push bildirimleri (yalnızca açıldığında) | push token'ı, bildirimin metni | netleştirilecek |
| Epoint | ödeme (uygulama içi satış açıldığında) | sipariş numarası ve tutar; kart bilgilerini doğrudan Epoint'e siz girersiniz | Azerbaycan (netleştirilecek) |

**Veri işleyen olmayanlar:**

- **Google ve Apple (giriş):** onlarla giriş yaparsanız girişi kendi
  kurallarıyla yürütürler; biz yalnızca 4.2'de yazılanları alırız.
- **Cloudflare** yalnızca alan adını (DNS) yanıtlar, trafiği görmez.
- **Open Beauty Facts** sunucumuzdan yalnızca arama metnini alır; sizin
  hakkınızda hiçbir şey almaz.
- **Apple App Store ve Google Play** uygulamanın dağıtımı için kendi
  kurallarıyla çalışır.
- **Telefon, WhatsApp, Instagram:** uzman profilinden bu uygulamalarla
  iletişime geçtiğinizde görüşme uygulamanın dışında, doğrudan uzmanla
  gerçekleşir; Parla onu görmez. Bu hizmetlerin kendi kuralları geçerlidir.
- Uygulamanın yazı tipleri uygulamanın içindedir; hiçbir yazı tipi
  Google'dan indirilmez, bu nedenle IP adresiniz oraya gitmez.

### 13.3. Kamu makamları

Kanunen gerekli olduğunda verileri yetkili kamu makamlarına verebiliriz.

Kişisel verilerinizi satmayız.

## 14. Verilerin saklandığı yer ve sınır ötesi aktarım

Sunucularımız, veri tabanı, yedekler, görseller, anahtarlar ve günlükler
AWS'nin Frankfurt (Almanya, Avrupa Birliği) bölgesinde bulunur. Bu,
Azerbaycan'daki kullanıcıların verilerinin, şifrelenmiş sağlık verileri
dâhil, Azerbaycan dışına aktarıldığı anlamına gelir.

## 15. Saklama süreleri

| Veri | Süre |
| --- | --- |
| Hesap verileri (e-posta, doğum yılı, ülke, dil), testin sağlıkla ilgili olmayan yanıtları | hesap var olduğu sürece; hesap silindiğinde hemen silinir |
| Giriş oturumları ve yenileme token'ları | hesap silindiğinde hemen silinir; kısa süreli token'ların süresi kendiliğinden sona erer |
| Sağlık rızasıyla sunucuda saklanan veriler (bölüm 4.5) | rıza geçerli olduğu sürece; rıza geri alındığında veya hesap silindiğinde hemen silinir |
| Kendi rutinlerin kayıtları, antrenman günlüğü, tabak kayıtları | en fazla 90 gün |
| Rıza kayıtları | hesap var olduğu sürece; hesap silindikten sonra **3 yıl**, psödonimle |
| Denetim günlüğü (yalnızca kimlikler) | **1 yıl**; hesap silindiğinde kimlik bir psödonimle değiştirilir |
| Destek yazışmaları | son mesajdan **12 ay** sonra veya hesap silindiğinde |
| Push token'ı | bildirimler kapatılana, hesaptan çıkış yapılana, hesap silinene kadar; 90 gün görülmediğinde silinir |
| Günlük etkinlik işaretleri (HMAC) | **30 gün** |
| Kullanıma ilişkin günlük toplam sayılar (hesap bazında değil) | **24 ay** |
| Siparişler | muhasebe için gerekli süre; hesap silindikten sonra psödonimle |
| Teslimat bilgileri (gelecekte) | teslimata kadar, şifrelenmiş |
| Ürün aramasının önbelleği (yalnızca metin, sizinle ilişkisiz) | 10 dakika |
| Sunucu günlükleri | 30 gün |
| Veri tabanı yedekleri | 14 gün |
| Telefonda: alışkanlık kayıtları | 90 gün; uygulama yeniden yüklendiğinde veya hesap silindiğinde silinir |
| Telefonda: günlük, hatırlatıcı ayarları, belgelerin kopyaları | siz silene, hesap silinene veya uygulama yeniden yüklenene kadar |

Hamileliğe ilişkin yanıt belirli bir süre sonra yeniden sorulur: cilt
testindeki "hamileyim", "emziriyorum" ve "hamilelik planlıyorum" yanıtları
12 ay sonra, spor anketindeki "hamileyim" yanıtı 12 ay sonra, "doğum sonrası
altı ay" yanıtı ise 6 ay sonra. Yanıtın verildiği ay şifreli verinin içinde
saklanır. Siz yanıtı onaylayana, değiştirene veya silene kadar ana sayfada bir
hatırlatma görünür ve eski yanıt temkinli seçenek olarak uygulanmaya devam
eder; hiçbir şey otomatik olarak silinmez.

## 16. Güvenlik

- Tüm iletişim HTTPS iledir; HTTPS bağlantısı Frankfurt'taki yük
  dengeleyicide sonlanır, üçüncü taraf CDN kullanılmaz.
- Veri tabanı, yedekler, gizli bilgiler ve günlükler KMS anahtarıyla
  şifrelenir. Sağlık verileri ayrıca her kullanıcı için ayrı bir anahtarla
  şifrelenir.
- Veri tabanına ve görsel deposuna açık internetten erişilemez.
- WAF bilinen kötü amaçlı adresleri engeller ve giriş isteklerini sınırlar.
- Rıza ve denetim günlüklerine yalnızca ekleme yapılabilir; veri tabanı
  diğer değişiklikleri kendisi reddeder.
- Çalışanların erişimi rollerle sınırlandırılır, her işlem denetlenir,
  panel oturumu en fazla 12 saat sürer.

## 17. Haklarınız

Aşağıdaki haklara sahipsiniz:

- **Bilgi alma ve erişim:** hakkınızda hangi verileri işlediğimizi
  öğrenmek.
- **Verilerin kopyası ve taşınması:** Profil → Gizlilik merkezi →
  "Verilerimi indir". Dosya (JSON), sunucumuzda sakladığımız her şeyi
  (sağlık yanıtları şifresi çözülmüş olarak, destek yazışmaları dâhil) ve
  ayrıca bu telefondaki alışkanlık kayıtlarını, kendi rutinlerinizi,
  listelerinizi, spor verilerinizi, günlüğünüzü ve hatırlatıcı ayarlarını
  içerir. Dosya o anda oluşturulur, telefonun paylaşım menüsü aracılığıyla
  size verilir ve sunucumuzda saklanmaz.
- **Düzeltme:** yanlış verilerin düzeltilmesi.
- **Silme:** hesabınızı uygulamada istediğiniz zaman silebilirsiniz (bölüm
  18). Telefondaki alışkanlık kayıtlarını ayrıca silebilirsiniz.
- **Rızayı geri alma:** Gizlilik merkezinde, istediğiniz zaman.
- **İşlemenin kısıtlanması ve itiraz:** meşru menfaate dayalı işlemeye
  itiraz etmek.
- **Şikâyet:** yetkili denetim makamına şikâyette bulunmak.

Uygulamada yapılamayan talepler için {{email}} adresine yazın.
Hesabın size ait olduğunu doğrulayabilmemiz için talebinizi kayıt olduğunuz
e-posta adresinden gönderin.

## 18. Hesabın silinmesi

Profil → Gizlilik merkezi → "Hesabı sil". Onay için "SİL" sözcüğünü yazmanız
gerekir. Silmeden önce verilerinizi indirebilirsiniz.

**Hemen, tek bir işlemle silinir:** profiliniz, test yanıtlarınız, sağlık
verileriniz ve bunların şifreleme anahtarı, kendi rutinleriniz, ürün
tercihleri ve listeler, spor ve tabak verileri, destek yazışmaları, push
token'ı, etkinlik işaretleri, giriş hesabınız, oturumlar ve yenileme
token'ları. **Bu telefonda** alışkanlık kayıtları, günlük, kendi rutinlerin
kopyası ve hatırlatıcı ayarları da silinir; hatırlatıcılar iptal edilir.

**Adınız ve e-postanız olmadan, psödonimle kalır:** rıza geçmişi
(3 yıl), güvenlik (denetim) kayıtları (1 yıl) ve uygulama içi siparişler
(muhasebe için). Psödonim, hesap kimliğinin gizli bir anahtarla oluşturulan
HMAC'idir.

**Dikkat:** başka telefonlarda giriş yaptıysanız, oradaki telefon verileri
uygulama o telefonlardan silinene kadar kalır.

Hesabınızı e-posta ile başvurarak da sildirebilirsiniz. Yönetici aynı silme
sürecini başlatır.

## 19. Yaş sınırı

Parla yalnızca 18 yaş ve üzerindeki kişiler içindir. Yaş hem uygulamada hem de
sunucuda kontrol edilir. 18 yaşından küçük kişi için hesap oluşturulmaz ve
girdiği hiçbir şey saklanmaz. 18 yaşından küçük bir kişinin verilerinin bize
ulaştığını öğrenirseniz {{email}} adresine yazın.

## 20. Otomatik kararlar

Bakım rutini, spor planı ve ürün seçimi önerileri test yanıtlarınız temelinde
önceden belirlenmiş kurallarla oluşturulur. Kurallar temkinlidir: örneğin
hamilelikte uygun olmayan bir adım, yanıt "hayır" olmadıkça rutine dâhil
edilmez. Bu öneriler sizin için hukuki sonuç doğurmaz ve tıbbi bir karar
değildir. Öneriyi kabul etmek zorunda değilsiniz. Profilleme reklam veya
pazarlama için kullanılmaz.

## 21. Uzmanlar ve diğer kişiler

Uygulamada gösterilen uzmanların profilleri (ad, uzmanlık alanı, iletişim,
fotoğraf) uzmanların imzalı rızasıyla yayımlanır. İçerikteki görsellerde
gösterilen diğer kişiler için yazılı izin gerekir. Bu kişilerin verileri ayrı
rıza belgeleriyle düzenlenir.

## 22. Bu politikadaki değişiklikler

Politikayı değiştirdiğimizde yeni sürümü uygulamada yayımlar ve tarihini
güncelleriz. Önemli değişiklikler hakkında uygulamada bilgi veririz. Rıza
metni değiştiğinde eski metin değiştirilmez; yeni bir sürüm eklenir ve
rızanız yeniden istenir.

## 23. İletişim

- Şirket: {{legalName}}
- Kanuni adres: {{address}}
- E-posta: {{email}}
- Veri koruma sorumlusu: {{dpo}}
