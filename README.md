<p align="center"><img src="https://raw.githubusercontent.com/VexaPanelOrg/install/main/logo.png" width="72" alt="Vexa"></p>

<h1 align="center">Vexa</h1>
<p align="center">SSH VPN panel · one command to install · Persian interface</p>

## Install

Run as **root** on a fresh Ubuntu or Debian server:

```bash
bash <(curl -Ls https://raw.githubusercontent.com/VexaPanelOrg/install/main/install.sh)
```

The installer asks two optional questions (your own admin login, a domain), then prints the panel address with a random admin username and password. Save them.

**Requirements:** Ubuntu 22.04 / 24.04 or Debian 11 / 12 · amd64 or arm64 · 1 CPU · 512 MB RAM.

## Manage

| Command | What it does |
|---|---|
| `vexa` | Management menu |
| `vexa info` | Show the panel address |
| `vexa admin` | Change the admin username / password |
| `vexa update` | Update to the latest version |
| `vexa logs` | Follow the logs |
| `vexa uninstall` | Remove Vexa completely |

`vexa uninstall` removes the panel, every VPN user it created, the traffic rules, the OpenSSH settings and the firewall ports it opened, and its data. It offers to keep a backup of your users first.

---

<div dir="rtl">

## نصب (فارسی)

روی سرور اوبونتو یا دبیان با کاربر **root** بزنید:

```bash
bash <(curl -Ls https://raw.githubusercontent.com/VexaPanelOrg/install/main/install.sh)
```

در پایان نصب، آدرس پنل و نام کاربری و رمز تصادفی مدیر نمایش داده می‌شود؛ آن‌ها را ذخیره کنید.
مدیریت سرور با دستور `vexa` و حذف کامل با `vexa uninstall`.

</div>

---

Vexa is proprietary software. See [LICENSE](LICENSE).
