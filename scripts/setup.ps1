# AI Meets the API: workspace setup for Windows 10/11
# Safe to run more than once. Installs only what is missing, then checks everything.
# Usage (PowerShell, no admin needed in most cases):
#   powershell -ExecutionPolicy Bypass -File setup.ps1
#   powershell -ExecutionPolicy Bypass -File setup.ps1 -NoClaudeCode   # skip Claude Code

param([switch]$NoClaudeCode)

$PyPackages    = @("mistapi", "requests", "openpyxl", "python-dotenv", "pyyaml", "pip-system-certs")
$PyPrePackages = @("pycentral")
$script:Pass = 0; $script:Fail = 0

function Ok($m)   { Write-Host "  [OK]   $m" -ForegroundColor Green; $script:Pass++ }
function Bad($m)  { Write-Host "  [FAIL] $m" -ForegroundColor Red;   $script:Fail++ }
function Step($m) { Write-Host ""; Write-Host "== $m" -ForegroundColor Cyan }
function Has($c)  { [bool](Get-Command $c -ErrorAction SilentlyContinue) }
function RefreshPath {
  $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" +
              [Environment]::GetEnvironmentVariable("Path", "User")
}

Step "1. Package manager (winget)"
if (Has winget) { Ok "winget $(winget --version)" }
else { Bad "winget not found. Install 'App Installer' from the Microsoft Store, or ask IT, then run this again."; exit 1 }

Step "2. Command-line tools"
$apps = @(
  @{ id = "Python.Python.3.12"; cmd = "py" },
  @{ id = "Git.Git";            cmd = "git" },
  @{ id = "GitHub.cli";         cmd = "gh" }
)
foreach ($a in $apps) {
  if (-not (Has $a.cmd)) {
    Write-Host "  Installing $($a.id)..."
    winget install --id $a.id -e --silent --accept-source-agreements --accept-package-agreements
    RefreshPath
  }
}
if (Has py)  { Ok "Python $(py -3.12 --version 2>$null)" } else { Bad "Python not found" }
if (Has git) { Ok "$(git --version)" }                      else { Bad "Git not found" }
if (Has gh)  { Ok "GitHub CLI $((gh --version | Select-Object -First 1).Split(' ')[2])" } else { Bad "GitHub CLI not found" }

Step "3. Claude Code (optional)"
if ($NoClaudeCode) { Write-Host "  Skipped (-NoClaudeCode)." }
else {
  if (-not (Has claude)) {
    Write-Host "  Installing Claude Code (official installer; see https://code.claude.com/docs/en/setup)..."
    Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression
    RefreshPath
  }
  if (Has claude) { Ok "Claude Code $(claude --version 2>$null)" } else { Bad "Claude Code not found. Follow https://code.claude.com/docs/en/setup" }
}

Step "4. Python libraries"
# --user keeps them in your profile, no admin rights needed.
# pip-system-certs makes Python trust the Windows certificate store (needed on company networks that inspect TLS).
py -3.12 -m pip install --quiet --user --upgrade $PyPackages
py -3.12 -m pip install --quiet --user --upgrade --pre $PyPrePackages
foreach ($m in @("mistapi", "pycentral", "requests", "openpyxl", "dotenv", "yaml")) {
  py -3.12 -c "import $m" 2>$null
  if ($LASTEXITCODE -eq 0) { Ok "import $m" } else { Bad "import $m" }
}

Step "5. Company network certificates"
# Git: use the Windows certificate store, which already holds the company root certificate.
git config --global http.sslBackend schannel
py -3.12 -c "import requests; requests.get('https://api.mist.com', timeout=10)" 2>$null
if ($LASTEXITCODE -eq 0) { Ok "HTTPS to the vendor APIs works" }
else { Bad "HTTPS from Python fails. Ask IT whether the company root certificate is in the Windows store." }

Step "6. Git identity"
$n = git config --global user.name; $e = git config --global user.email
if (-not $n -or -not $e) { Bad "Git name or email not set. Run: git config --global user.name `"Your Name`" and git config --global user.email you@company.com" }
else { Ok "Git identity: $n <$e>" }

Step "7. GitHub sign-in"
gh auth status *> $null
if ($LASTEXITCODE -eq 0) { Ok "Signed in to GitHub as $(gh api user --jq .login 2>$null)" }
else { Bad "Not signed in to GitHub. Run: gh auth login   (choose GitHub.com, HTTPS, sign in with a browser)" }

Write-Host ""
Write-Host "== Result: $script:Pass passed, $script:Fail to fix"
if ($script:Fail -eq 0) { Write-Host "Workspace ready. Open a new PowerShell window so the settings take effect." }
else { Write-Host "Fix the items marked [FAIL], then run this script again." }
Write-Host "Python to use from now on: py -3.12"
