# طريقة رفع المشروع إلى GitHub

## الطريقة 1: باستخدام السكربت (موصى بها)

1. افتح مجلد المشروع في **مستكشف الملفات** (المجلد الذي فيه `index.html`).
2. انقر بزر الماوس الأيمن على الملف **`upload-to-github.ps1`**.
3. اختر **تشغيل باستخدام PowerShell**.
4. اتبع التعليمات التي تظهر في النافذة.

## الطريقة 2: تنفيذ الأوامر يدوياً

افتح **PowerShell** أو **Terminal** من داخل مجلد المشروع (في Cursor: Terminal > New Terminal)، ثم نفّذ:

### 1) تهيئة Git وإضافة الملفات

```bash
git init
git add .
git commit -m "Initial commit: Marioclub website"
```

### 2) إنشاء مستودع على GitHub

1. ادخل إلى: **https://github.com/new**
2. سمِّ المستودع (مثلاً: `marioclub`).
3. لا تختر "Add a README file" (لديك بالفعل في المشروع).
4. اضغط **Create repository**.

### 3) ربط المشروع ورفعه

استبدل `YOUR_USERNAME` باسم مستخدمك في GitHub و `REPO_NAME` باسم المستودع، ثم نفّذ:

```bash
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
git branch -M main
git push -u origin main
```

مثال إذا كان اسم المستخدم `ahmed` والمستودع `marioclub`:

```bash
git remote add origin https://github.com/ahmed/marioclub.git
git branch -M main
git push -u origin main
```

إذا طُلب منك تسجيل الدخول، استخدم **Personal Access Token** بدلاً من كلمة المرور (من: GitHub > Settings > Developer settings > Personal access tokens).

---

بعد تنفيذ هذه الخطوات سيكون مشروعك على GitHub.
