#!/bin/bash

# QuizMaster Quick Setup Script
# This script helps set up the QuizMaster application

set -e  # Exit on error

echo "============================================================"
echo "  QuizMaster Quick Setup Script"
echo "============================================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "→ $1"
}

# Check if Python 3 is installed
echo "Checking Python installation..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    print_success "Python is installed: $PYTHON_VERSION"
else
    print_error "Python 3 is not installed"
    echo "Please install Python 3.8 or higher"
    exit 1
fi

# Check if PostgreSQL is installed
echo ""
echo "Checking PostgreSQL installation..."
if command -v psql &> /dev/null; then
    PSQL_VERSION=$(psql --version)
    print_success "PostgreSQL is installed: $PSQL_VERSION"
else
    print_error "PostgreSQL is not installed"
    echo ""
    echo "Install PostgreSQL:"
    echo "  Ubuntu/Debian: sudo apt install postgresql postgresql-contrib"
    echo "  macOS: brew install postgresql"
    exit 1
fi

# Create virtual environment
echo ""
echo "Setting up Python virtual environment..."
if [ ! -d "venv" ]; then
    python3 -m venv venv
    print_success "Virtual environment created"
else
    print_warning "Virtual environment already exists"
fi

# Activate virtual environment
source venv/bin/activate
print_success "Virtual environment activated"

# Install Python dependencies
echo ""
echo "Installing Python dependencies..."
if [ -f "requirements.txt" ]; then
    pip install -q --upgrade pip
    pip install -q -r requirements.txt
    print_success "Dependencies installed"
else
    print_error "requirements.txt not found"
    exit 1
fi

# Setup database
echo ""
echo "Setting up database..."
echo "This will attempt to create the database and user"
echo ""

# Check if we can connect to PostgreSQL
if sudo -u postgres psql -c '\q' 2>/dev/null; then
    print_success "PostgreSQL is accessible"
    
    # Create database and user
    echo ""
    print_info "Creating database and user..."
    
    sudo -u postgres psql << EOF
-- Create database
CREATE DATABASE quiz_db;

-- Create user
CREATE USER quiz_user WITH PASSWORD 'thinkpad';

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE quiz_db TO quiz_user;

-- Grant schema privileges
\c quiz_db
GRANT ALL ON SCHEMA public TO quiz_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO quiz_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO quiz_user;
EOF
    
    if [ $? -eq 0 ]; then
        print_success "Database and user created"
    else
        print_warning "Database or user may already exist (this is okay)"
    fi
else
    print_warning "Cannot access PostgreSQL as superuser"
    print_info "You may need to create the database manually:"
    echo ""
    echo "  sudo -u postgres psql"
    echo "  CREATE DATABASE quiz_db;"
    echo "  CREATE USER quiz_user WITH PASSWORD 'thinkpad';"
    echo "  GRANT ALL PRIVILEGES ON DATABASE quiz_db TO quiz_user;"
    echo ""
fi

# Run database setup script
echo ""
echo "Setting up database tables..."
if [ -f "database_setup.sql" ]; then
    PGPASSWORD=thinkpad psql -U quiz_user -d quiz_db -h localhost -f database_setup.sql
    
    if [ $? -eq 0 ]; then
        print_success "Database tables created"
    else
        print_error "Failed to create database tables"
        exit 1
    fi
else
    print_error "database_setup.sql not found"
    exit 1
fi

# Create templates directory if it doesn't exist
echo ""
echo "Checking file structure..."
if [ ! -d "templates" ]; then
    mkdir -p templates
    print_success "Created templates directory"
else
    print_success "Templates directory exists"
fi

# Create static directory if it doesn't exist
if [ ! -d "static" ]; then
    mkdir -p static
    print_success "Created static directory"
else
    print_success "Static directory exists"
fi

# Run verification script
echo ""
echo "Running setup verification..."
python verify_setup.py

if [ $? -eq 0 ]; then
    echo ""
    echo "============================================================"
    echo "  ✓ SETUP COMPLETED SUCCESSFULLY!"
    echo "============================================================"
    echo ""
    echo "To start the application:"
    echo "  1. Activate virtual environment: source venv/bin/activate"
    echo "  2. Run application: python app.py"
    echo "  3. Open browser: http://localhost:5000"
    echo ""
    echo "Default admin credentials:"
    echo "  Username: admin"
    echo "  Password: Admin@123"
    echo ""
    echo "============================================================"
else
    echo ""
    echo "============================================================"
    echo "  ⚠ SETUP COMPLETED WITH WARNINGS"
    echo "============================================================"
    echo ""
    echo "Please check the verification results above and fix any issues"
    echo ""
fi