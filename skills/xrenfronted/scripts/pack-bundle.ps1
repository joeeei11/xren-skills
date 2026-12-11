param(
    [Parameter(Mandatory = $false)]
    [string]$Version = ("v4-" + (Get-Date -Format "yyyyMMdd-HHmm")),

    [Parameter(Mandatory = $false)]
    [string]$SourceDirName = "frontend",

    [Parameter(Mandatory = $false)]
    [string]$BundlePrefix = "site-frontend",

    [Parameter(Mandatory = $false)]
    [string[]]$RequiredRootFiles = @("package.json"),

    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$FrontendDir = Join-Path $RepoRoot $SourceDirName
$ReleasesDir = Join-Path $RepoRoot "releases"

foreach ($req in $RequiredRootFiles) {
    if (-not (Test-Path (Join-Path $FrontendDir $req))) {
        throw "未找到 $SourceDirName/$req，无法通过契约校验。"
    }
}

# 1. 构建校验
if (-not $SkipBuild) {
    Push-Location $FrontendDir
    try {
        if (-not (Test-Path (Join-Path $FrontendDir "node_modules"))) {
            Write-Host "[1/3] 检测到未安装依赖，正在执行 npm ci ..." -ForegroundColor Cyan
            npm ci
            if ($LASTEXITCODE -ne 0) { throw "npm ci 失败（退出码 $LASTEXITCODE）" }
        }

        Write-Host "[2/3] 正在执行 npm run build 进行构建校验 ..." -ForegroundColor Cyan
        npm run build
        if ($LASTEXITCODE -ne 0) { throw "npm run build 失败（退出码 $LASTEXITCODE），已中止打包。" }
    } finally {
        Pop-Location
    }
} else {
    Write-Host "[跳过] 已指定 -SkipBuild，跳过构建校验。" -ForegroundColor Yellow
}

# 2. 打包干净的源码资源包（根目录平铺，不含外层源码目录）
if (-not (Test-Path $ReleasesDir)) {
    New-Item -ItemType Directory -Path $ReleasesDir | Out-Null
}

$OutZip = Join-Path $ReleasesDir "$BundlePrefix-$Version.zip"
if (Test-Path $OutZip) {
    Remove-Item $OutZip -Force
}

$ExcludedDirs = @("node_modules", "dist", ".git", ".vite")
$ExcludedFilePatterns = @("^\.env(\..+)?$", "^\.DS_Store$", "^Thumbs\.db$", "\.log$")

Write-Host "[3/3] 正在生成源码资源包: $OutZip ..." -ForegroundColor Cyan

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$FrontendRootFull = (Resolve-Path $FrontendDir).Path.TrimEnd('\', '/')
$Files = Get-ChildItem -Path $FrontendRootFull -Recurse -File -Force | Where-Object {
    $rel = $_.FullName.Substring($FrontendRootFull.Length + 1)
    $parts = $rel -split '[\\/]'

    # 排除目录
    if ($parts.Length -gt 1) {
        foreach ($p in $parts[0..($parts.Length - 2)]) {
            if ($ExcludedDirs -contains $p) { return $false }
        }
    }
    # 排除文件
    $fileName = $parts[-1]
    foreach ($pat in $ExcludedFilePatterns) {
        if ($fileName -match $pat) { return $false }
    }
    return $true
}

$zip = [System.IO.Compression.ZipFile]::Open($OutZip, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($f in $Files) {
        $rel = $f.FullName.Substring($FrontendRootFull.Length + 1)
        $entryName = $rel -replace '\\', '/'
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $zip,
            $f.FullName,
            $entryName,
            [System.IO.Compression.CompressionLevel]::Optimal
        ) | Out-Null
    }
} finally {
    $zip.Dispose()
}

# 3. 打包结果自检
$checkZip = [System.IO.Compression.ZipFile]::OpenRead($OutZip)
try {
    $entries = $checkZip.Entries | ForEach-Object { $_.FullName }
    foreach ($req in $RequiredRootFiles) {
        if ($entries -notcontains $req) {
            throw "自检失败：压缩包根目录缺少必需文件 $req！"
        }
    }
    $bad = $entries | Where-Object { $_ -match '(^|/)node_modules/|(^|/)dist/|(^|/)\.git/|(^|/)\.env' }
    if ($bad) {
        throw "自检失败：压缩包内包含禁止文件: $($bad -join ', ')"
    }
    $sizeMB = [Math]::Round((Get-Item $OutZip).Length / 1MB, 2)
    Write-Host "打包完成！共 $($entries.Count) 个文件，大小 ${sizeMB} MB -> $OutZip" -ForegroundColor Green
} finally {
    $checkZip.Dispose()
}
