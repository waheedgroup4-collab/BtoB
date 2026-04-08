#!/bin/bash

echo "=================================="
echo "B2B Marketplace Setup Script"
echo "=================================="
echo ""

# Check if running in correct directory
if [ ! -f "README.md" ]; then
    echo "Error: Please run this script from the project root directory"
    exit 1
fi

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Step 1: Setting up Backend (Laravel)${NC}"
echo "======================================"
cd backend

# Check if composer is installed
if ! command -v composer &> /dev/null; then
    echo -e "${RED}Error: Composer is not installed. Please install Composer first.${NC}"
    exit 1
fi

echo "Installing PHP dependencies..."
composer install --no-interaction

if [ ! -f ".env" ]; then
    echo "Creating .env file..."
    cp .env.example .env
    php artisan key:generate
fi

echo ""
echo -e "${YELLOW}Database Configuration${NC}"
echo "======================"
echo "Please make sure you have:"
echo "1. Created a MySQL database named 'b2b_marketplace'"
echo "2. Updated the DB credentials in backend/.env file"
echo ""
read -p "Press Enter to continue after configuring the database..."

echo ""
echo "Running migrations..."
php artisan migrate --force

echo ""
echo "Seeding database with dummy data..."
php artisan db:seed --force

echo ""
echo -e "${GREEN}Backend setup complete!${NC}"
echo ""

cd ..

echo -e "${YELLOW}Step 2: Setting up Frontend (Next.js)${NC}"
echo "======================================="
cd frontend

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo -e "${RED}Error: npm is not installed. Please install Node.js and npm first.${NC}"
    exit 1
fi

echo "Installing Node.js dependencies..."
npm install

echo "Creating environment file..."
echo "NEXT_PUBLIC_API_URL=http://localhost:8000/api" > .env.local

echo ""
echo -e "${GREEN}Frontend setup complete!${NC}"
echo ""

cd ..

echo "======================================"
echo -e "${GREEN}Setup Complete!${NC}"
echo "======================================"
echo ""
echo "To start the application:"
echo ""
echo "1. Start the backend server:"
echo "   cd backend && php artisan serve"
echo ""
echo "2. In a new terminal, start the frontend:"
echo "   cd frontend && npm run dev"
echo ""
echo "3. Open http://localhost:3000 in your browser"
echo ""
echo "Demo Credentials:"
echo "================="
echo "Admin: admin@b2bmarket.com / password123"
echo "Seller: john@techglobalsolutions.com / password123"
echo "Buyer: robert@retailmart.com / password123"
echo ""