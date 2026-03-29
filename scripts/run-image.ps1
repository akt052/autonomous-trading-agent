param(
    [string]$Tag = "tp-time:latest",
    [switch]$KeepAliveOnExit,
    [switch]$DebugShell
)

$ErrorActionPreference = "Stop"

if ($DebugShell) {
    docker run --rm -it --entrypoint bash $Tag
    exit $LASTEXITCODE
}

$dockerArgs = @("run", "--rm")

if ($KeepAliveOnExit) {
    $dockerArgs += "-e"
    $dockerArgs += "KEEP_ALIVE_ON_EXIT=1"
}

$dockerArgs += $Tag

& docker @dockerArgs
exit $LASTEXITCODE
