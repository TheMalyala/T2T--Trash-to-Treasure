$root = Split-Path $PSScriptRoot
if (Test-Path "$root\.tools\dart-sdk\bin\dart.exe") {
  $env:PUB_CACHE="$root\.tools\pub-cache"
  $env:Path="$root\.tools\dart-sdk\bin;$env:PUB_CACHE\bin;$env:Path"
}
$env:DART_SUPPRESS_ANALYTICS='true'
