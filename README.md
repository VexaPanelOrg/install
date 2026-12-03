<p align="center"><img src="logo.png" width="76" alt="Vexa"></p>

<h1 align="center">Vexa</h1>

<p align="center" dir="rtl"><b>پنل فارسی SSH VPN</b> · نصب با یک دستور · کاربر، نماینده و چند سرور در یک پنل</p>

<p align="center">
  <a href="https://github.com/VexaPanelOrg/install/releases/latest"><img src="https://img.shields.io/github/v/release/VexaPanelOrg/install?label=version&color=1F1F1F" alt="version"></a>
  <img src="https://img.shields.io/badge/Ubuntu%20%7C%20Debian-amd64%20%7C%20arm64-1F1F1F" alt="platform">
  <a href="https://t.me/VexaPanelBot"><img src="https://img.shields.io/badge/Telegram-@VexaPanelBot-229ED9?logo=telegram&logoColor=white" alt="Telegram"></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="screenshots/dashboard-dark.webp">
    <img src="screenshots/dashboard.webp" width="900" alt="داشبورد Vexa">
  </picture>
</p>

<p align="center"><a href="#english">English</a></p>

<div dir="rtl">

## نصب

روی یک سرور اوبونتو یا دبیان، با کاربر **root** این دستور را بزنید:

```bash
bash <(curl -Ls https://raw.githubusercontent.com/VexaPanelOrg/install/main/install.sh)
```

نصب‌کننده دو سؤال اختیاری می‌پرسد (نام کاربری مدیر و دامنه). در پایان، **آدرس پنل، نام کاربری و رمز مدیر** را نشان می‌دهد؛ آن‌ها را جایی ذخیره کنید.

**سیستم‌عامل:** اوبونتو 22.04 و 24.04، دبیان 11 و 12 · **پردازنده:** amd64 یا arm64 · **حداقل سخت‌افزار:** یک هسته و ۵۱۲ مگ رم

## امکانات

**کاربران**
- ساخت کاربر با حجم، مدت، سقف دستگاه همزمان و «شروع از اولین اتصال»
- پلن‌های آماده، ساخت گروهی تا ۵۰۰ کاربر، تمدید و ریست حجم تکی یا گروهی
- سقف دستگاه با اتصال‌های واقعی کنترل می‌شود؛ وصل شدن دوباره‌ی همان گوشی، اتصال قبلی را جایگزین می‌کند
- صفحه‌ی اشتراک برای هر مشتری: مصرف، روزهای باقی‌مانده و اطلاعات اتصال با یک لینک
- کپی اطلاعات اتصال و QR با یک کلیک

**اتصال**
- پروتکل‌های SSH، WebSocket (HTTP payload) و TLS (SSL)، به‌همراه UDPGW برای تماس صوتی و بازی
- پیام اتصال (بنر) که برنامه‌ی VPN هنگام وصل شدن نشان می‌دهد
- فایروال کاربران: بستن تورنت، بستن پورت ۲۵ (اسپم) و مسدود کردن آی‌پی‌ها

**دید کامل**
- کاربران آنلاین با آی‌پی و اپراتور (همراه اول، ایرانسل، مخابرات…)
- نمودار مصرف روزانه، کاربران رو به اتمام، آخرین اتصال‌ها
- وضعیت سرور: پردازنده، حافظه، دیسک و سرعت شبکه

**نگهداری**
- انتقال کاربران از **پنل شاهان، XPanel** و پنل‌های مشابه، یا از حساب‌های SSH فعلی همان سرور (با همان رمزها)
- بکاپ و بازگردانی، هدیه‌ی روز یا حجم به همه، توکن API برای ربات فروش
- HTTPS خودکار با دامنه، پورت و مسیر مخفی، قفل شدن ورود بعد از چند تلاش اشتباه
- به‌روزرسانی از داخل پنل، تاریخ شمسی، حالت تاریک، کاملاً سازگار با موبایل

## رایگان و پرو

همه‌ی امکانات بالا در نسخه‌ی رایگان هست. پرو این‌ها را اضافه می‌کند:

| | رایگان | پرو |
|---|:---:|:---:|
| تعداد کاربر | تا ۱۰ | نامحدود |
| نمایندگان (شارژ حجمی یا تعدادی، اسم و لوگوی خودشان) | — | ✓ |
| مولتی سرور (یک حساب و یک حجم روی همه‌ی سرورها) | — | ✓ |
| گزارش‌ها | ۷ روز | ۳۰ و ۹۰ روز + خروجی اکسل |
| بکاپ | دستی | دستی + خودکار روزانه |

**قیمت:** ماهانه ۱ دلار · سه‌ماهه ۳ دلار · شش‌ماهه ۶ دلار

**خرید:** در پنل به صفحه‌ی «پرو» بروید و «خرید از ربات تلگرام» را بزنید. در ربات [@VexaPanelBot](https://t.me/VexaPanelBot) با **گرام** یا **تتر (USDT)** روی شبکه‌ی TON پرداخت کنید؛ پرو چند ثانیه بعد **خودکار روی همان پنل** فعال می‌شود. کد و ترمینال لازم نیست.

لایسنس به آی‌پی یا دامنه‌ی سرور وصل می‌شود و تا ۳ بار می‌توانید آن را به سرور دیگری ببرید. اگر لایسنس به دامنه وصل باشد، عوض شدن آی‌پی پشت دامنه مشکلی ایجاد نمی‌کند.

## تصاویر

<table>
<tr>
<td width="50%"><img src="screenshots/users.webp" alt="کاربران"><p align="center">کاربران</p></td>
<td width="50%"><img src="screenshots/user.webp" alt="پروفایل کاربر"><p align="center">پروفایل کاربر</p></td>
</tr>
<tr>
<td><img src="screenshots/new-user.webp" alt="کاربر جدید"><p align="center">ساخت کاربر</p></td>
<td><img src="screenshots/resellers.webp" alt="نمایندگان"><p align="center">نمایندگان</p></td>
</tr>
<tr>
<td><img src="screenshots/reports.webp" alt="گزارش‌ها"><p align="center">گزارش‌ها</p></td>
<td><img src="screenshots/settings.webp" alt="تنظیمات"><p align="center">تنظیمات</p></td>
</tr>
</table>

<p align="center">
  <img src="screenshots/mobile-dashboard.webp" width="24%" alt="موبایل">
  <img src="screenshots/mobile-users.webp" width="24%" alt="موبایل">
  <img src="screenshots/mobile-user.webp" width="24%" alt="موبایل">
  <img src="screenshots/mobile-dashboard-dark.webp" width="24%" alt="موبایل، حالت تاریک">
</p>

## دستورهای ترمینال

| دستور | کار |
|---|---|
| `vexa` | منوی مدیریت |
| `vexa info` | نمایش آدرس پنل |
| `vexa admin` | تغییر نام کاربری و رمز مدیر (اگر رمز را فراموش کردید) |
| `vexa status` | وضعیت سرویس |
| `vexa restart` | راه‌اندازی دوباره |
| `vexa logs` | دیدن لاگ‌ها |
| `vexa update` | به‌روزرسانی به آخرین نسخه |
| `vexa uninstall` | حذف کامل |

**افزودن سرور دوم (پرو):** در پنل به «سرورها» بروید و «ساخت دستور اتصال» را بزنید؛ همان یک دستور را روی سرور جدید اجرا کنید.

## سؤال‌های رایج

<details>
<summary><b>نصب Vexa چه چیزهایی را روی سرور تغییر می‌دهد؟</b></summary>

یک سرویس `vexa`، گروه `vexa-users` برای حساب‌های VPN، یک فایل تنظیم SSH (`00-vexa.conf`) که فقط روی همین گروه اثر دارد، قانون‌های iptables برای شمارش مصرف، و باز کردن پورت‌های لازم در فایروال. ورود SSH خود شما دست نمی‌خورد. `vexa uninstall` همه‌ی این‌ها را برمی‌گرداند و قبلش پیشنهاد می‌دهد از کاربران بکاپ بگیرید.
</details>

<details>
<summary><b>پنل با بیرون چه ارتباطی دارد؟</b></summary>

- **سرور لایسنس:** هر ۶ ساعت یک شناسه‌ی تصادفی نصب، نسخه‌ی پنل، تعداد کاربران و آی‌پی یا دامنه‌ی سرور (و اگر پرو دارید، کد لایسنس) فرستاده می‌شود. اطلاعات کاربران، رمزها و مصرف فرستاده نمی‌شود. پاسخ‌ها با امضای دیجیتال بررسی می‌شوند.
- **تشخیص اپراتور:** آی‌پی کاربران وصل‌شده برای پیدا کردن نام اپراتور به ip-api.com فرستاده می‌شود. در «تنظیمات ← پورت‌ها و پروتکل‌ها» می‌توانید خاموشش کنید.
- **به‌روزرسانی:** آخرین نسخه از همین صفحه‌ی گیت‌هاب بررسی و دانلود می‌شود.
</details>

<details>
<summary><b>از پنل دیگری می‌آیم؛ کاربرانم منتقل می‌شوند؟</b></summary>

بله. در «کاربران ← انتقال کاربران» فایل بکاپ ‎.sql‎ پنل شاهان، XPanel یا پنل‌های مشابه را بدهید؛ قبل از انتقال تعداد کاربران فعال، منتظر و منقضی را می‌بینید. حساب‌های SSH که دستی یا با پنل دیگری روی همان سرور ساخته شده‌اند هم با همان رمز فعلی منتقل می‌شوند.
</details>

<details>
<summary><b>رمز مدیر را فراموش کرده‌ام.</b></summary>

روی سرور `vexa admin` را بزنید.
</details>

## پشتیبانی

پشتیبانی، انتقاد و پیشنهاد: ربات تلگرام [@VexaPanelBot](https://t.me/VexaPanelBot).
مشکل فنی را می‌توانید در [Issues](https://github.com/VexaPanelOrg/install/issues) هم ثبت کنید.

</div>

---

<a id="english"></a>

## English

**Vexa** is an SSH VPN panel with a Persian interface. One command installs it; users, resellers and several servers are managed from one panel.

```bash
bash <(curl -Ls https://raw.githubusercontent.com/VexaPanelOrg/install/main/install.sh)
```

Run as **root** on Ubuntu 22.04 / 24.04 or Debian 11 / 12 (amd64 or arm64, 512 MB RAM is enough). The installer prints the panel address and a random admin login at the end.

**Free:** up to 10 users, SSH / WebSocket / TLS / UDPGW, device limits, live connections with ISP names, usage charts, customer subscription pages, import from Shahan, XPanel and existing server accounts, backups, firewall rules, API token, automatic HTTPS.
**Pro:** unlimited users, resellers, multiple servers, 30 and 90 day reports with Excel export, daily automatic backups. $1 a month, $3 for three months, $6 for six months, paid in Gram or USDT on TON through [@VexaPanelBot](https://t.me/VexaPanelBot); it turns on by itself in the panel.

| Command | What it does |
|---|---|
| `vexa` | Management menu |
| `vexa info` | Show the panel address |
| `vexa admin` | Change the admin username / password |
| `vexa status` | Service status |
| `vexa restart` | Restart Vexa |
| `vexa logs` | Follow the logs |
| `vexa update` | Update to the latest version |
| `vexa uninstall` | Remove Vexa completely |

Every 6 hours the panel sends the license server a random install id, its version, the number of users and the server's IP or domain (plus the license key when Pro is active). No user data, passwords or traffic is sent.

---

Vexa is proprietary software; the binaries are free to download and run. See [LICENSE](LICENSE).
