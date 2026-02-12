# سكربت رفع المشروع إلى GitHub
# شغّل هذا الملف من داخل مجلد المشروع (انقر بزر الماوس الأيمن > تشغيل باستخدام PowerShell)

$ErrorActionPreference = "Stop"

Write-Host "=== إعداد Git ورفع المشروع إلى GitHub ===" -ForegroundColor Cyan

# تهيئة Git إن لم تكن موجودة
if (-not (Test-Path ".git")) {
    git init
    Write-Host "تم تهيئة مستودع Git." -ForegroundColor Green
} else {
    Write-Host "مستودع Git موجود مسبقاً." -ForegroundColor Yellow
}

# إضافة الملفات
git add .
$status = git status --short
if (-not $status) {
    Write-Host "لا يوجد تغييرات جديدة للمشاركة. إن كان أول مرة فربما تم الـ commit مسبقاً." -ForegroundColor Yellow
} else {
    git commit -m "Initial commit: Marioclub website"
    Write-Host "تم إنشاء الـ commit." -ForegroundColor Green
}

# إن لم يكن هناك أي commit بعد (مستودع جديد)
$branch = git rev-parse --abbrev-ref HEAD 2>$null
if (-not $?) {
    Write-Host "لم يتم إنشاء أي commit بعد. أضف الملفات ثم: git commit -m \"Initial commit\"" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "الخطوات التالية (نفّذها يدوياً):" -ForegroundColor Cyan
Write-Host "1. ادخل إلى https://github.com/new وأنشئ مستودعاً جديداً (مثلاً: marioclub)" -ForegroundColor White
Write-Host "2. لا تختر 'Add README' أو .gitignore لأن المشروع يحتوي عليها مسبقاً" -ForegroundColor White
Write-Host "3. نفّذ الأوامر التالية بعد إنشاء المستودع (استبدل YOUR_USERNAME و REPO_NAME):" -ForegroundColor White
Write-Host ""
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git" -ForegroundColor Gray
Write-Host "   git branch -M main" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "أو إذا استخدمت SSH:" -ForegroundColor White
Write-Host "   git remote add origin git@github.com:YOUR_USERNAME/REPO_NAME.git" -ForegroundColor Gray
Write-Host "   git branch -M main" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
Read-Host "اضغط Enter للإغلاق"
