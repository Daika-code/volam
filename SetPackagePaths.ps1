param([string]$Root = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
$Root = [IO.Path]::GetFullPath($Root).TrimEnd('\')
function Set-IniValue([string]$relative,[string]$section,[string]$key,[string]$value) {
    $path = Join-Path $Root $relative
    if (!(Test-Path -LiteralPath $path)) { throw "Thiếu $relative" }
    $signature = '[DllImport("kernel32.dll", CharSet=CharSet.Ansi, SetLastError=true)] public static extern bool WritePrivateProfileString(string section,string key,string value,string path);'
    if (!('VT.PackageIni' -as [type])) { Add-Type -MemberDefinition $signature -Name PackageIni -Namespace VT | Out-Null }
    if (![VT.PackageIni]::WritePrivateProfileString($section,$key,$value,$path)) { throw "Không cập nhật được $relative" }
}
Set-IniValue 'Server\SwordConfig.ini' 'SwordConfig' 'ServerPath' ($Root+'\Server\')
Set-IniValue 'Server\StartupCfg.ini' 'Client' 'Pacth' ($Root+'\Client')
Set-IniValue 'Server\StartupCfg.ini' 'Server' 'Pacth' ($Root+'\Server\')
Set-IniValue 'Server\vt_population.ini' 'handoff' 'ownership_directory' ($Root+'\BotManager\Ownership')
Set-IniValue 'BotManager\Runtime\vt_dispatcher.ini' 'dispatcher' 'log_file' ($Root+'\BotManager\Runtime\vt_dispatcher_live.log')
Write-Output "PATHS_CONFIGURED=$Root"
