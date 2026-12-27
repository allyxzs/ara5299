# ♻️ ARA 5299 · Circular Atlas

[![CI](https://github.com/allyxzs/ara5299/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5299/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5299/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5299/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5299/)

## Acerca de
Agente local-first y trilingüe para **Circular Atlas** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- ♻️ Buscar en el catálogo
- ♻️ Filtrar por tema
- ♻️ Filtrar por rol
- ♻️ Abrir un agente

## Captura
![ARA 5299 screenshot](docs/screenshot.png)

## Demostración
![ARA 5299 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir normas y servicios oficiales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5299.cr` with specs in `spec/ara5299_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
