# OpenDesign ChatGPT Portable

Portable Docker setup for running OpenDesign locally with Codex / ChatGPT-style agent workflow.

## What is this

This repository contains a cleaned portable version of a working OpenDesign setup.

The goal is simple: run OpenDesign on another machine without manually fixing Node, pnpm, Docker, Poppler, daemon, web frontend, ports and local environment issues.

## What it can be used for

- AI-assisted presentation design
- PPTX and PDF based design experiments
- Local OpenDesign testing
- Running OpenDesign through Docker
- Reproducing the same setup on another computer
- Using Codex CLI or another local AI agent with OpenDesign

## Tech stack

- OpenDesign
- Docker
- Docker Compose
- Node.js 24
- pnpm
- Codex CLI support
- Poppler / pdftotext for PDF processing

## Run with Docker

Build containers:

    docker compose build

Start the app:

    docker compose up

Open web UI:

    http://127.0.0.1:3002

Check daemon:

    curl http://127.0.0.1:7457/api/health

## Ports

This setup uses separate ports to avoid conflicts with another local OpenDesign installation.

Web:

    3002

Daemon:

    7457

## Authorization

No personal authorization data is included in this repository.

This repository does not include:

- Codex auth
- OpenAI tokens
- .env files
- local OpenDesign projects
- .od data
- .tmp data
- SQLite project databases
- private generated PPTX/PDF files

Each user must authorize their own Codex / AI agent separately on their own machine.

## Why this exists

Local AI design tools often break because of small environment differences:

- wrong Node.js version
- missing pnpm
- missing pdftotext
- broken daemon/web connection
- CORS/origin issues
- port conflicts
- hidden local state

This repository is a practical attempt to make the setup portable and reproducible.

## Contact

Roman Kovalev

GitHub:

    https://github.com/romangithub

Email:

    kovalevrm@gmail.com

## Status

Experimental portable setup.

Use at your own risk. Always check credentials and local files before publishing or sharing.
