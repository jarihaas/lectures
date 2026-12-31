<#
.SYNOPSIS
    Compila as slides de Geometria Euclidiana Aplicada na Engenharia.
.EXAMPLE
    .\build.ps1            # compila PDF via latexmk
    .\build.ps1 -Clean      # limpa arquivos auxiliares
#>
param([switch]$Clean)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
Push-Location $root
try {
    if ($Clean) {
        if (Test-Path 'latexmkrc') {
            latexmk -C
        } else {
            Get-ChildItem -File | Where-Object {
                $_.Extension -in @('.aux','.log','.out','.toc','.nav','.snm','.vrb','.bbl','.blg','.fls','.fdb_latexmk','.synctex.gz','.xdv')
            } | Remove-Item -Force
        }
        return
    }
    if (-not (Get-Command latexmk -ErrorAction SilentlyContinue)) {
        throw 'latexmk nao encontrado. Instale o MiKTeX (scoop install miktex).'
    }
    latexmk -pdf -interaction=nonstopmode -halt-on-error Geometria-Aplicada.tex
} finally {
    Pop-Location
}
