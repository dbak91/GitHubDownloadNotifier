[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) { throw 'This signing setup uses Windows DPAPI.' }
$root = Split-Path $PSScriptRoot -Parent
$directory = Join-Path $root 'release-signing'
$keystore = Join-Path $directory 'repodownloadnotifier-release.p12'
if (Test-Path $keystore) { throw 'release-signing/repodownloadnotifier-release.p12 already exists. Restore/use the existing key; never overwrite a release identity.' }

$keytoolCmd = Get-Command keytool.exe -ErrorAction SilentlyContinue
if ($keytoolCmd) {
    $keytool = $keytoolCmd.Source
} elseif (Test-Path 'C:\Program Files\Android\openjdk\jdk-21.0.8\bin\keytool.exe') {
    $keytool = 'C:\Program Files\Android\openjdk\jdk-21.0.8\bin\keytool.exe'
} else {
    throw 'keytool.exe not found on PATH or in C:\Program Files\Android\openjdk\jdk-21.0.8\bin.'
}

New-Item -ItemType Directory -Path $directory -Force | Out-Null
$bytes = New-Object byte[] 32
$rng = [Security.Cryptography.RandomNumberGenerator]::Create()
try { $rng.GetBytes($bytes) } finally { $rng.Dispose() }
$password = [Convert]::ToBase64String($bytes)
[Array]::Clear($bytes, 0, $bytes.Length)
$secure = ConvertTo-SecureString $password -AsPlainText -Force
$secure | ConvertFrom-SecureString | Set-Content (Join-Path $directory 'password.dpapi') -Encoding ASCII
$previous = $env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD
try {
    $env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD = $password
    & $keytool -genkeypair -keystore $keystore -storetype PKCS12 -alias repodownloadnotifier-release -keyalg RSA -keysize 3072 -validity 10000 -dname 'CN=RepoDownloadNotifier Release, OU=dbak91.co.uk, O=dbak91.co.uk, C=GB' -storepass:env REPODOWNLOADNOTIFIER_SIGNING_PASSWORD -keypass:env REPODOWNLOADNOTIFIER_SIGNING_PASSWORD
    if ($LASTEXITCODE -ne 0) { throw 'Key generation failed. Preserve the signing folder for investigation.' }
    & $keytool -exportcert -rfc -keystore $keystore -alias repodownloadnotifier-release -storepass:env REPODOWNLOADNOTIFIER_SIGNING_PASSWORD -file (Join-Path $directory 'release-certificate.pem')
    if ($LASTEXITCODE -ne 0) { throw 'Certificate export failed. Do not regenerate the key.' }
    & $keytool -list -v -keystore $keystore -alias repodownloadnotifier-release -storepass:env REPODOWNLOADNOTIFIER_SIGNING_PASSWORD | Set-Content (Join-Path $directory 'certificate-info.txt') -Encoding UTF8
    if ($LASTEXITCODE -ne 0) { throw 'Certificate inspection failed.' }
    Write-Output 'Created RepoDownloadNotifier release key (uk.co.dbak91.repodownloadnotifier). Password encrypted via Windows DPAPI.'
} finally {
    $env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD = $previous
    $password = $null
    $secure.Dispose()
}
