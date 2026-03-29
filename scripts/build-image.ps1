param(
    [string]$Tag = "tp-time:latest"
)

$ErrorActionPreference = "Stop"

docker build -t $Tag .
