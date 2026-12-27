[CmdletBinding()]
param(
    [ValidateSet('android-arm64', 'android-x64')]
    [string]$RuntimeIdentifier = 'android-arm64'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$signing = Join-Path $root 'release-signing'
$keystore = Join-Path $signing 'repodownloadnotifier-release.p12'
$passwordFile = Join-Path $signing 'password.dpapi'
if (!(Test-Path $keystore) -or !(Test-Path $passwordFile)) {
    throw 'Signing files are missing. Run Initialize-ReleaseSigning.ps1 for the FIRST release only, or restore your existing key/password backup.'
}
$secure = ConvertTo-SecureString ((Get-Content -LiteralPath $passwordFile -Raw).Trim())
$pointer = [IntPtr]::Zero
$previous = $env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD
$output = Join-Path $root "artifacts\$RuntimeIdentifier"
$publish = Join-Path $output 'publish'
try {
    $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
    $env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)
    New-Item -ItemType Directory -Path $publish -Force | Out-Null
    $arguments = @(
        'publish', (Join-Path $root 'RepoDownloadNotifier\RepoDownloadNotifier.csproj'), '-c', 'Release', '-r', $RuntimeIdentifier,
        '--self-contained', 'true', '--output', $publish, '--tl:off', '-v:minimal',
        '-p:AndroidPackageFormats=apk', '-p:AndroidKeyStore=true',
        "-p:AndroidSigningKeyStore=$keystore", '-p:AndroidSigningKeyAlias=repodownloadnotifier-release',
        '-p:AndroidSigningStorePass=env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD',
        '-p:AndroidSigningKeyPass=env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD'
    )
    & dotnet @arguments
    if ($LASTEXITCODE -ne 0) { throw 'Publish failed.' }
    $apk = Join-Path $publish 'uk.co.dbak91.repodownloadnotifier-Signed.apk'
    if (!(Test-Path $apk)) { throw "Expected signed APK is missing at $apk." }
    $destination = Join-Path $output 'RepoDownloadNotifier-Signed.apk'
    Copy-Item -LiteralPath $apk -Destination $destination -Force
    $hash = (Get-FileHash $destination -Algorithm SHA256).Hash
    "$hash  RepoDownloadNotifier-Signed.apk" | Set-Content (Join-Path $output 'RepoDownloadNotifier-Signed.apk.sha256') -Encoding ASCII
    Write-Output "Sideload APK: $destination"
    Write-Output "SHA256: $hash"
} finally {
    $env:REPODOWNLOADNOTIFIER_SIGNING_PASSWORD = $previous
    if ($pointer -ne [IntPtr]::Zero) { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer) }
    $secure.Dispose()
}
