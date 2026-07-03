Write-Host "========================================="
Write-Host " AI Business Analytics Project Setup"
Write-Host "========================================="

# -------------------------------
# Create folders
# -------------------------------

$folders = @(
    "app",
    "app/api",
    "app/api/v1",
    "app/config",
    "app/core",
    "app/database",
    "app/models",
    "app/schemas",
    "app/services",
    "app/utils",
    "frontend",
    "tests",
    "docs",
    "data",
    "scripts"
)

foreach ($folder in $folders) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

# -------------------------------
# Create Python package files
# -------------------------------

$initFiles = @(
    "app/__init__.py",
    "app/api/__init__.py",
    "app/api/v1/__init__.py",
    "app/config/__init__.py",
    "app/core/__init__.py",
    "app/database/__init__.py",
    "app/models/__init__.py",
    "app/schemas/__init__.py",
    "app/services/__init__.py",
    "app/utils/__init__.py"
)

foreach ($file in $initFiles) {
    New-Item -ItemType File -Force -Path $file | Out-Null
}

# -------------------------------
# Create project files
# -------------------------------

$files = @(
    "app/main.py",
    "README.md",
    "requirements.txt",
    ".env",
    ".env.example",
    ".gitignore",
    "Dockerfile",
    "Dockerfile.frontend",
    "docker-compose.yml",
    "Makefile"
)

foreach ($file in $files) {
    New-Item -ItemType File -Force -Path $file | Out-Null
}

# -------------------------------
# Create virtual environment
# -------------------------------

if (!(Test-Path ".venv")) {
    Write-Host "Creating virtual environment..."
    py -m venv .venv
}

# -------------------------------
# Activate venv (current shell may need manual activation)
# -------------------------------

Write-Host ""
Write-Host "Virtual environment created."

# -------------------------------
# Write requirements.txt
# -------------------------------

@"
fastapi
uvicorn[standard]
streamlit
sqlalchemy
pydantic
pydantic-settings
python-dotenv
loguru
psycopg2-binary
alembic
httpx
pytest
"@ | Set-Content requirements.txt

# -------------------------------
# Write .gitignore
# -------------------------------

@"
.venv/
__pycache__/
*.pyc
.env
.vscode/
.idea/
*.db
*.sqlite3
.pytest_cache/
.coverage
dist/
build/
"@ | Set-Content .gitignore

# -------------------------------
# Write .env.example
# -------------------------------

@"
APP_NAME=AI Business Analytics Platform
DEBUG=True

DATABASE_URL=sqlite:///./business_analytics.db

HOST=0.0.0.0
PORT=8000
"@ | Set-Content .env.example

# Copy .env if it doesn't exist
if (!(Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
}

# -------------------------------
# Install packages
# -------------------------------

Write-Host ""
Write-Host "Installing Python packages..."

& ".\.venv\Scripts\python.exe" -m pip install --upgrade pip
& ".\.venv\Scripts\python.exe" -m pip install -r requirements.txt

Write-Host ""
Write-Host "========================================="
Write-Host " Project setup completed successfully!"
Write-Host "========================================="

Write-Host ""
Write-Host "Next steps:"
Write-Host "1. Activate the virtual environment:"
Write-Host "   .\.venv\Scripts\Activate.ps1"
Write-Host ""
Write-Host "2. Open the project in VS Code."
Write-Host ""
Write-Host "3. Start building Module 1."