$targetAliases = @(
  'clear',
  'cp', 
  'rm', 
  'ls',
  'echo',
  'mkdir',
  'mv', 
  'popd',
  'pwd',
  'pushd',
  'cat', 
  'touth'
)

foreach ($alias in $targetAliases) {
  Remove-Item "alias:$alias" -Force -ErrorAction SilentlyContinue
}

function tree {
    & "C:\msys64\usr\bin\tree.exe" @args
}

function ll {
  ls.exe -alF --color=auto @args
}
function la {
  ls.exe -a --color=auto @args
}
function l {
  ls.exe -CF --color=auto @args
}
