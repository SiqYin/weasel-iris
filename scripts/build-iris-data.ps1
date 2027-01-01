# IrisWu (小鸢吴语输入法 Windows 版) Rime data builder.
# Assembles shared Rime data into output/data and precompiles dictionaries with
# the same librime version as the rime.dll shipped in this build, so the
# installer can bundle prebuilt data (output/data/build) for instant first use.
#
# Environment:
#   IRIS_DATA_TAG  tag of SiqYin/fcitx5-iris to pull scheme data from (default v1.2.3)
param()
$ErrorActionPreference = 'Stop'
Set-Location $env:GITHUB_WORKSPACE

$irisTag = if ($env:IRIS_DATA_TAG) { $env:IRIS_DATA_TAG } else { 'v1.2.3' }
Write-Output "== IrisWu Rime data build (source: SiqYin/fcitx5-iris $irisTag) =="

if (Test-Path output\data) { Remove-Item -Recurse -Force output\data -Confirm:$false }
New-Item -ItemType Directory -Path output\data | Out-Null
# restore tracked base files wiped by the cleanup above
git checkout -- output/data/weasel.yaml
git checkout -- output/data/weasel.custom.yaml

# ---------------------------------------------------------------------------
# 1) Base schemes (prelude / essay / luna-pinyin / stroke) via plum
# ---------------------------------------------------------------------------
Write-Output '-- plum: installing base packages'
$env:plum_dir = 'plum'
$env:rime_dir = 'output/data'
$env:WSLENV   = 'plum_dir:rime_dir'
bash plum/rime-install rime/prelude rime/essay rime/luna-pinyin rime/stroke
if ($LASTEXITCODE -ne 0) { throw "plum rime-install failed with exit code $LASTEXITCODE" }

# installer payload extras (previously done by build.bat :build_data)
Copy-Item LICENSE.txt output\LICENSE.txt -Force
Copy-Item README.md output\README.txt -Force
Copy-Item plum\rime-install.bat output\rime-install.bat -Force

# ---------------------------------------------------------------------------
# 2) Wu scheme data from SiqYin/fcitx5-iris (single source of truth)
# ---------------------------------------------------------------------------
Write-Output "-- fetching fcitx5-iris $irisTag"
$tarball = Join-Path $env:RUNNER_TEMP 'fcitx5-iris.tar.gz'
Invoke-WebRequest -Uri "https://github.com/SiqYin/fcitx5-iris/archive/refs/tags/$irisTag.tar.gz" -OutFile $tarball
$extractDir = Join-Path $env:RUNNER_TEMP 'fcitx5-iris-src'
if (Test-Path $extractDir) { Remove-Item -Recurse -Force $extractDir -Confirm:$false }
New-Item -ItemType Directory -Path $extractDir | Out-Null
tar -xzf $tarball -C $extractDir
$src = Get-ChildItem $extractDir -Directory | Select-Object -First 1
$src = Join-Path $src.FullName 'plugin/rime/src/main/cpp'
if (-not (Test-Path $src)) { throw "fcitx5-iris source layout not found under $extractDir" }

$data = Resolve-Path output\data
Copy-Item (Join-Path $src 'default.yaml') $data
$wu = Join-Path $src 'rime-wugniu-suwu'
Copy-Item (Join-Path $wu '*.yaml') $data
Copy-Item (Join-Path $wu 'wugniu_suwu.gram') $data
Copy-Item (Join-Path $wu 'wugniuji.ico') $data
Copy-Item (Join-Path $wu 'lua') (Join-Path $data 'lua') -Recurse
New-Item -ItemType Directory -Path (Join-Path $data 'opencc') | Out-Null
Copy-Item (Join-Path $wu 'opencc\*') (Join-Path $data 'opencc') -Recurse
Write-Output ("-- staged {0} files into output/data" -f (Get-ChildItem $data -Recurse -File).Count)

# ---------------------------------------------------------------------------
# 3) Generate pinyin code column for the pure-hanzi sogou table
# ---------------------------------------------------------------------------
python -m pip install --quiet pypinyin
python scripts/gen_sogou_codes.py (Join-Path $data 'luna_pinyin.sogou.dict.yaml')
if ($LASTEXITCODE -ne 0) { throw "gen_sogou_codes failed" }

# ---------------------------------------------------------------------------
# 4) rime_deployer (same release as the rime.dll used by this build)
# ---------------------------------------------------------------------------
$tools = Join-Path $env:RUNNER_TEMP 'rime-tools'
if (Test-Path $tools) { Remove-Item -Recurse -Force $tools -Confirm:$false }
New-Item -ItemType Directory -Path $tools | Out-Null
$rel = Invoke-RestMethod -Uri 'https://api.github.com/repos/rime/librime/releases/latest' -Headers @{ 'User-Agent' = 'iriswu-ci' }
$asset = $rel.assets | Where-Object { $_.name -match '^rime-[0-9.]+-Windows-msvc-x64\.7z$' } | Select-Object -First 1
if (-not $asset) { throw 'librime Windows msvc x64 asset not found' }
Write-Output ("-- librime deployer from {0} ({1:N0} bytes)" -f $asset.name, $asset.size)
$archive = Join-Path $env:RUNNER_TEMP $asset.name
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $archive
& "$PWD\output\7z.exe" x $archive ("dist\bin\rime_deployer.exe", 'dist\lib\rime.dll') -o"$tools" -y | Out-Null
if ($LASTEXITCODE -ne 0) { throw "7z extract failed ($LASTEXITCODE)" }
$deployer = Join-Path $tools 'dist\bin\rime_deployer.exe'
if (-not (Test-Path $deployer)) { throw 'rime_deployer.exe missing after extract' }
Copy-Item (Join-Path $tools 'dist\lib\rime.dll') $tools
$deployerBin = Join-Path $tools 'rime_deployer.exe'
Move-Item $deployer $deployerBin -Force

# ---------------------------------------------------------------------------
# 5) Precompile: shared sogou table first, then full build
# ---------------------------------------------------------------------------
$env:GLOG_logtostderr = '1'
$env:GLOG_colorlogtostderr = '1'
$out = Join-Path $env:RUNNER_TEMP 'rime-user'
if (Test-Path $out) { Remove-Item -Recurse -Force $out -Confirm:$false }
New-Item -ItemType Directory -Path $out | Out-Null

Write-Output '-- rime_deployer: compile luna_pinyin.sogou'
& $deployerBin --compile (Join-Path $data 'luna_pinyin.sogou.schema.yaml') $out $data $out
if ($LASTEXITCODE -ne 0) { throw "rime_deployer --compile failed ($LASTEXITCODE)" }

Write-Output '-- gen_default_iris_custom'
python scripts/gen_default_iris_custom.py (Join-Path $out 'wugniu_suwu.custom.yaml')
if ($LASTEXITCODE -ne 0) { throw "gen_default_iris_custom failed" }

Write-Output '-- rime_deployer: full build'
& $deployerBin --build $out $data $out
if ($LASTEXITCODE -ne 0) { throw "rime_deployer --build failed ($LASTEXITCODE)" }

Remove-Item (Join-Path $out 'user.yaml'), (Join-Path $out 'installation.yaml'), (Join-Path $out 'wugniu_suwu.custom.yaml') -ErrorAction SilentlyContinue -Force

# ---------------------------------------------------------------------------
# 6) Publish prebuilt data + buildinfo
# ---------------------------------------------------------------------------
$build = Join-Path $data 'build'
New-Item -ItemType Directory -Path $build | Out-Null
Copy-Item (Join-Path $out '*') $build -Recurse -Force
$hashInput = Get-ChildItem $data -Filter '*.yaml' -File | Sort-Object Name | ForEach-Object {
  $h = (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower()
  "$h  $($_.Name)"
}
$concat = [System.Text.Encoding]::UTF8.GetBytes(($hashInput -join "`n") + "`n")
$sha = [System.Security.Cryptography.SHA256]::Create()
$schemaHash = ([System.BitConverter]::ToString($sha.ComputeHash($concat))).Replace('-', '').ToLower()
$info = "schema=$schemaHash`nlibrime=$($rel.tag_name)`ndate=$([DateTime]::UtcNow.ToString('yyyy-MM-ddTHH:mm:ssZ'))`n"
[System.IO.File]::WriteAllText((Join-Path $build 'buildinfo.txt'), $info)
Write-Output "-- prebuilt build/ entries: $((Get-ChildItem $build -File).Count)"
Get-ChildItem $build -File | Sort-Object Length -Descending | Select-Object -First 8 | ForEach-Object {
  Write-Output ("   {0}  {1:N0}" -f $_.Name, $_.Length)
}
Write-Output "== IrisWu Rime data build done =="
