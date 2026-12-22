# Google və Apple ilə giriş — quraşdırma

Kod hazırdır, amma düymələr aşağıdakı addımlar bitənə qədər gizlidir. Sirlər
(Google client secret, Apple `.p8` açarı) yalnız sən daxil edirsən: Secrets
Manager-ə CloudShell skripti ilə. Client ID-lər, Team ID və Key ID sirr deyil.

Bundle / paket adı: `com.atlasoon.parla`.

## 1. Google Cloud Console

1. https://console.cloud.google.com → yeni layihə (məs. "Parla") və ya
   Firebase layihəsi.
2. **APIs & Services → OAuth consent screen** (Google Auth Platform):
   - User type: **External**; app name **Parla**; support email; logo
     (istəyə görə).
   - Scopes: yalnız `openid`, `email` (və standart `profile`; biz ad və
     şəkli saxlamırıq).
   - Authorized domain: `anacan.az`; Privacy policy:
     `https://parla.anacan.az/privacy`; Terms: `https://parla.anacan.az/terms`.
   - **Publish app** (Testing rejimində yalnız test istifadəçiləri girə bilər).
3. **Credentials → Create credentials → OAuth client ID**, üç dəfə:
   - **Web application** — ad "Parla server". Redirect URI:
     `https://parla.anacan.az/auth/google/callback` (istifadə olunmur, amma
     sahə tələb olunur). Yaradandan sonra **Download JSON** — bu fayl
     `client_secret_….json`-dur (sirr!).
   - **iOS** — Bundle ID `com.atlasoon.parla`. Client ID-ni yaz.
   - **Android** — paket `com.atlasoon.parla` və **SHA-1** barmaq izi:
     Play Console → Test and release → **App integrity → App signing** →
     "App signing key certificate" SHA-1. Upload açarının SHA-1-i üçün
     ikinci Android client yarat (Codemagic-in daxili test build-ləri üçün).

## 2. Apple Developer

1. https://developer.apple.com → **Certificates, Identifiers & Profiles →
   Identifiers → com.atlasoon.parla** → **Sign in with Apple** işarələ →
   Save. (Mövcud provisioning profil etibarsız olur; Codemagic növbəti
   build-də yenisini yaradır.)
2. **Keys → +** → ad "Parla Sign in with Apple", **Sign in with Apple** →
   Configure → Primary App ID `com.atlasoon.parla` → Register →
   **Download** (`AuthKey_XXXXXXXXXX.p8`, yalnız bir dəfə yüklənir; sirr!).
   Key ID-ni yaz.
3. Team ID: səhifənin sağ yuxarısında (10 simvol).
4. (İstəyə görə) **Services → Sign in with Apple for Email Communication**:
   `info@anacan.az` göndərən ünvanını əlavə et ki, "E-poçtumu gizlət"
   seçən istifadəçilərə də kod və bildirişlər çatsın.

## 3. Sirləri Secrets Manager-ə yaz (CloudShell)

1. AWS Console → CloudShell (region eu-central-1).
2. **Actions → Upload file**: `client_secret_….json` və `AuthKey_….p8`.
3. Repo skriptini işə sal:

```bash
git clone https://github.com/anacanapp/Parla.co.git && cd Parla.co
```

```bash
deploy/aws/put-prod-sign-in-secret.sh
```

   Skript faylların yolunu, Team ID və Key ID-ni soruşur, dəyərləri ekrana
   çıxarmır, serveri yenidən başladır və faylları silməyi təklif edir.

Terraform (`parla-prod/sign-in` sirri və ECS-ə ötürülməsi) bu PR deploy
olunandan sonra ayrıca `terraform apply` ilə tətbiq olunur — planı əvvəl
göstərəcəm.

## 4. Codemagic

"parla_prod" qrupuna (sirr deyil, adi dəyişən):

- `GOOGLE_SERVER_CLIENT_ID` = Web client ID (`….apps.googleusercontent.com`)
- `GOOGLE_IOS_CLIENT_ID` = iOS client ID
- `APPLE_SIGN_IN` = `true` (yalnız 2.1 bitəndən sonra)

## 5. Mənə yaz

iOS client ID-ni və "Apple imkanı açıldı" mesajını göndər. Mən iOS
layihəsinə Google-un URL sxemini və Sign in with Apple entitlement-ini
əlavə edirəm (bunlar imkan açılmadan əlavə olunsa, TestFlight build-i
sınır). Sonra yeni build → test.

## Yoxlama siyahısı

- [ ] Yeni hesab Google ilə: yaş yoxlaması → ölkə → razılıqlar.
- [ ] Mövcud e-poçt hesabı ilə eyni Google e-poçtu → köhnə hesaba girir.
- [ ] Apple "E-poçtumu gizlət" ilə: yeni hesab, kod məktubları çatır.
- [ ] Hesabı silmək → Apple ID → Parla siyahıdan çıxır.
- [ ] Komanda üzvünün e-poçtu ilə Google → "yalnız parolla" mesajı.
- [ ] Bazada ad və şəkil yoxdur (`serverpod_auth_core_profile` boş qalır).
