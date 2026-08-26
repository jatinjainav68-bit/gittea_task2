# Task 2: Automate Local Project Setup

## Objective

The objective of this task is to automate the local setup of the Gitea project using a shell script.

Instead of manually executing each command, the `setup.sh` script performs the required checks, builds Gitea from source, verifies the binary, checks port 3000, and starts the Gitea web server automatically.

## Prerequisites

The following tools are required:

- Git
- Go
- GNU Make
- Git Bash

Docker is not used for this task.

## Implementation

### 1. Check Required Tools

The script checks whether the required tools are installed:

- Git
- Go
- Make

The script uses `command -v` to check whether each tool is available.

If a required tool is missing, the script displays an error message and stops.

### 2. Check Dependency Versions

The script displays the installed versions of Git, Go, and Make.

Example output:

Git: git version 2.55.0.windows.5

Go: go version go1.27.0 windows/amd64

Make: GNU Make 4.4.1

### 3. Verify Project Directory

The script verifies that it is running from the Gitea project root.

It checks for the following files:

- `go.mod`
- `Makefile`

If these files are not found, the script displays an error and stops.

### 4. Build Gitea From Source

The script builds Gitea from source using:

```bash
make build