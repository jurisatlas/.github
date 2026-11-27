﻿#!/usr/bin/env pwsh
# JurisAtlas Interactive Country & AI Client Setup (Windows PowerShell — No Git Required)
# Inspect source before running: https://github.com/jurisatlas/.github/blob/main/install.ps1

$ErrorActionPreference = "Stop"

# Ensure TLS 1.2 on Windows PowerShell 5.1
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
} catch {
    # Modern .NET / PowerShell 7+ negotiates TLS automatically
}

function Update-SessionPath {
    $segments = New-Object System.Collections.Generic.List[string]
    foreach ($candidate in @(
        "$env:USERPROFILE\.local\bin",
        "$env:LOCALAPPDATA\uv",
        "$env:USERPROFILE\.cargo\bin"
    )) {
        if ($candidate -and (Test-Path -LiteralPath $candidate)) {
            $segments.Add($candidate)
        }
    }

    foreach ($scope in @("User", "Machine")) {
        try {
            $raw = [Environment]::GetEnvironmentVariable("Path", $scope)
            if ($raw) {
                foreach ($part in ($raw -split ";")) {
                    if ($part) { $segments.Add($part) }
                }
            }
        } catch {
            # Ignore inaccessible registry scopes in restricted environments
        }
    }

    foreach ($part in ($env:PATH -split ";")) {
        if ($part) { $segments.Add($part) }
    }

    $seen = @{}
    $unique = New-Object System.Collections.Generic.List[string]
    foreach ($p in $segments) {
        $norm = $p.Trim().TrimEnd("\")
        if ($norm -and -not $seen.ContainsKey($norm.ToLowerInvariant())) {
            $seen[$norm.ToLowerInvariant()] = $true
            $unique.Add($norm)
        }
    }
    $env:PATH = ($unique -join ";")
}

function Find-UvxExecutable {
    foreach ($candidate in @(
        "$env:USERPROFILE\.local\bin\uvx.exe",
        "$env:LOCALAPPDATA\uv\uvx.exe",
        "$env:USERPROFILE\.cargo\bin\uvx.exe"
    )) {
        if ($candidate -and (Test-Path -LiteralPath $candidate)) {
            return $candidate
        }
    }
    $cmd = Get-Command uvx -ErrorAction SilentlyContinue
    if ($cmd -and $cmd.Source -and (Test-Path -LiteralPath $cmd.Source)) {
        return $cmd.Source
    }
    return $null
}

Update-SessionPath
$UvExe = Find-UvxExecutable

if (-not $UvExe) {
    Write-Host "Installing lightweight uv package runner (no admin rights required)..." -ForegroundColor Cyan
    $uvScript = Invoke-RestMethod -Uri "https://astral.sh/uv/install.ps1" -UseBasicParsing
    Invoke-Expression $uvScript
    if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) {
        throw "uv installer exited with code $LASTEXITCODE."
    }
    Update-SessionPath
    $UvExe = Find-UvxExecutable
}

if (-not $UvExe -or -not (Test-Path -LiteralPath $UvExe)) {
    throw "Could not find uvx.exe after installation. Please restart PowerShell and try again, or see https://jurisatlas.github.io"
}

$UvxArgs = New-Object System.Collections.Generic.List[string]
if ($env:JURISATLAS_REFRESH -eq "1") {
    $UvxArgs.Add("--refresh")
}
$UvxArgs.Add("--from")
$UvxArgs.Add("https://github.com/jurisatlas/cli/archive/refs/heads/main.zip")
$UvxArgs.Add("jurisatlas")

if ($args -and $args.Count -gt 0) {
    foreach ($a in $args) {
        $UvxArgs.Add([string]$a)
    }
} elseif ($env:JURISATLAS_ARGS) {
    foreach ($a in ($env:JURISATLAS_ARGS -split "\s+")) {
        if ($a) { $UvxArgs.Add($a) }
    }
}

& $UvExe @UvxArgs
if ($LASTEXITCODE -ne 0) {
    throw "JurisAtlas installer exited with code $LASTEXITCODE."
}
