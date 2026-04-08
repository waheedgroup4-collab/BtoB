# B2B Marketplace Platform

A complete production-ready multi-vendor B2B marketplace platform similar to Alibaba, built with Laravel (Backend) and Next.js (Frontend).

## Features

- **Multi-role Authentication**: Admin, Seller, and Buyer accounts
- **Product Management**: Sellers can list, manage products with images, pricing, MOQ
- **Order System**: Complete order lifecycle from cart to delivery
- **RFQ System**: Buyers can post requests for quotations, sellers can respond
- **Real-time Chat**: Direct messaging between buyers and sellers
- **Payment Integration**: Multiple payment methods (COD, Bank Transfer, Credit Card, PayPal)
- **Admin Dashboard**: Comprehensive analytics and management tools
- **Seller Dashboard**: Order management, product analytics, revenue tracking
- **Search & Filter**: Advanced product search with filters

## Tech Stack

### Backend
- **Framework**: Laravel 10.x
- **Database**: MySQL
- **Authentication**: Laravel Sanctum (API Tokens)
- **API**: RESTful API

### Frontend
- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **State Management**: Zustand
- **Data Fetching**: React Query
- **UI Components**: Headless UI

## Prerequisites

- PHP 8.1 or higher
- Composer
- Node.js 18+ and npm
- MySQL 5.7+ or MariaDB
- XAMPP/Laragon (for Windows) or LAMP (for Linux/Mac)

## Project Structure

```
b2b-marketplace/
├── backend/                 # Laravel API
│   ├── app/
│   │   ├── Http/
│   │   │   ├── Controllers/Api/    # API Controllers
│   │   │   └── Middleware/         # Custom Middleware
│   │   └── Models/                 # Eloquent Models
│   ├── database/
│   │   ├── migrations/             # Database Migrations
│   │   └── seeders/                # Database Seeders
│   ├── routes/
│   │   └── api.php                 # API Routes
│   └── config/                     # Configuration Files
│
├── frontend/                # Next.js Application
│   ├── app/                        # Next.js App Router
│   │   ├── auth/                   # Auth Pages
│   │   ├── seller/dashboard/       # Seller Dashboard
│   │   ├── admin/dashboard/        # Admin Dashboard
│   │   ├── products/               # Product Pages
│   │   ├── dashboard/              # Buyer Dashboard
│   │   ├── messages/               # Chat System
│   │   └── rfq/                    # RFQ Pages
│   ├── components/                 # Reusable Components
│   └── lib/                        # Utilities & Store
│
└── README.md
```

## Installation Guide

### Step 1: Clone and Setup Backend (Laravel)

```bash
# Navigate to backend directory
cd backend

# Install PHP dependencies
composer install

# Copy environment file
cp .env.example .env

# Generate application key
php artisan key:generate
```

### Step 2: Configure Database

1. Create a MySQL database named `b2b_marketplace`
2. Update `.env` file with your database credentials:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=b2b_marketplace
DB_USERNAME=root
DB_PASSWORD=your_password
```

### Step 3: Run Migrations and Seeders

```bash
# Run migrations
php artisan migrate

# Seed database with dummy data
php artisan db:seed
```

This will create:
- 1 Admin user
- 5 Seller users with companies
- 10 Buyer users
- 8 Main categories with 32 subcategories
- 50+ Products
- 20+ Orders
- 10 RFQs with quotations
- Sample chat messages

### Step 4: Start Laravel Server

```bash
php artisan serve
```

The API will be available at `http://localhost:8000`

### Step 5: Setup Frontend (Next.js)

```bash
# Navigate to frontend directory
cd ../frontend

# Install dependencies
npm install

# Create environment file
echo "NEXT_PUBLIC_API_URL=http://localhost:8000/api" > .env.local
```

### Step 6: Start Next.js Development Server

```bash
npm run dev
```

The frontend will be available at `http://localhost:3000`

## Demo Credentials

### Admin
- **Email**: admin@b2bmarket.com
- **Password**: password123

### Sellers
1. **Email**: john@techglobalsolutions.com / password123
2. **Email**: sarah@orientaltextiles.com / password123
3. **Email**: mike@industrialmachinery.com / password123
4. **Email**: emma@greenearthorganics.com / password123
5. **Email**: david@koreancosmetics.com / password123

### Buyers
- **Email**: robert@retailmart.com / password123
- **Email**: lisa@fashionboutique.com / password123
- **Email**: james@techstore.com / password123
- And 7 more buyers...

## API Endpoints

### Authentication
- `POST /api/register` - Register new user
- `POST /api/login` - Login user
- `POST /api/logout` - Logout user
- `GET /api/me` - Get current user
- `PUT /api/profile` - Update profile
- `PUT /api/company` - Update company (sellers)

### Products
- `GET /api/products` - List products
- `GET /api/products/featured` - Featured products
- `GET /api/products/categories` - Product categories
- `GET /api/products/{slug}` - Product details
- `POST /api/products` - Create product (seller)
- `PUT /api/products/{id}` - Update product
- `DELETE /api/products/{id}` - Delete product
- `GET /api/my-products` - Seller's products

### Orders
- `GET /api/orders` - List orders
- `GET /api/orders/{id}` - Order details
- `POST /api/orders` - Create order
- `PUT /api/orders/{id}/status` - Update order status
- `POST /api/orders/{id}/tracking` - Add tracking
- `GET /api/orders/statistics` - Order statistics

### RFQ
- `GET /api/rfqs` - List RFQs
- `GET /api/rfqs/{id}` - RFQ details
- `POST /api/rfqs` - Create RFQ (buyer)
- `PUT /api/rfqs/{id}` - Update RFQ
- `DELETE /api/rfqs/{id}` - Delete RFQ
- `POST /api/rfqs/{id}/close` - Close RFQ
- `POST /api/rfqs/{rfqId}/quotations` - Submit quotation (seller)
- `POST /api/rfqs/{rfqId}/quotations/{id}/award` - Award quotation

### Messages
- `GET /api/messages` - List conversations
- `GET /api/messages/conversation/{userId}` - Get messages
- `POST /api/messages` - Send message
- `PUT /api/messages/{id}/read` - Mark as read
- `GET /api/messages/unread-count` - Get unread count

### Admin
- `GET /api/admin/dashboard` - Dashboard stats
- `GET /api/admin/users` - List users
- `PUT /api/admin/users/{id}` - Update user
- `GET /api/admin/products` - All products
- `GET /api/admin/orders` - All orders
- `GET /api/admin/categories` - List categories
- `POST /api/admin/categories` - Create category
- `PUT /api/admin/categories/{id}` - Update category
- `DELETE /api/admin/categories/{id}` - Delete category

## Features Overview

### For Buyers
- Browse products by category
- Search and filter products
- View product details and reviews
- Add to cart and place orders
- Post RFQs for custom requirements
- Message sellers directly
- Track orders
- Manage wishlist

### For Sellers
- Manage product catalog
- Receive and process orders
- Respond to RFQs with quotations
- Chat with potential buyers
- View sales analytics
- Manage company profile
- Track revenue and performance

### For Admins
- Manage all users
- Manage categories
- View all orders and transactions
- Monitor platform activity
- Manage featured products
- Handle disputes
- View platform analytics

## Payment Methods

1. **Cash on Delivery (COD)** - Pay when receiving goods
2. **Bank Transfer** - Manual bank transfer with admin confirmation
3. **Credit Card** - Simulated credit card processing
4. **PayPal** - Simulated PayPal integration

## Database Schema

### Core Tables
- `users` - User accounts (admin, seller, buyer)
- `companies` - Seller company profiles
- `categories` - Product categories (nested)
- `products` - Product listings
- `orders` - Order records
- `order_items` - Order line items
- `rfqs` - Request for quotations
- `quotations` - Seller quotations on RFQs
- `messages` - User messages
- `reviews` - Product reviews
- `payments` - Payment records

## Customization

### Changing Colors
Edit `frontend/tailwind.config.js`:
```javascript
colors: {
  primary: {
    50: '#fff7ed',
    100: '#ffedd5',
    // ... your colors
  },
}
```

### Adding New Categories
Use the admin panel or run a seeder to add new categories.

### Configuring Email
Update `.env` with your SMTP settings:
```env
MAIL_MAILER=smtp
MAIL_HOST=smtp.mailtrap.io
MAIL_PORT=2525
MAIL_USERNAME=your_username
MAIL_PASSWORD=your_password
```

## Troubleshooting

### Common Issues

1. **CORS Errors**
   - Ensure `config/cors.php` has correct settings
   - Check `FRONTEND_URL` in backend `.env`

2. **Database Connection Failed**
   - Verify MySQL is running
   - Check database credentials in `.env`
   - Ensure database exists

3. **API Not Responding**
   - Check if Laravel server is running (`php artisan serve`)
   - Verify API URL in frontend `.env.local`

4. **Images Not Loading**
   - Check image URLs in database
   - Ensure placeholder service is accessible

## Production Deployment

### Backend
1. Set `APP_ENV=production` and `APP_DEBUG=false`
2. Configure proper database credentials
3. Set up SSL certificate
4. Configure web server (Nginx/Apache)
5. Set up queue worker for background jobs
6. Configure cron jobs for scheduled tasks

### Frontend
1. Build for production: `npm run build`
2. Configure environment variables
3. Deploy to Vercel, Netlify, or your server
4. Set up CDN for static assets

## Security Considerations

- All passwords are hashed with bcrypt
- API uses Sanctum token authentication
- CSRF protection enabled
- SQL injection prevention via Eloquent ORM
- XSS protection via React's built-in escaping
- Input validation on all endpoints

## License

This project is open-source and available under the MIT License.

## Support

For issues and feature requests, please create an issue in the repository.

---

Built with ❤️ using Laravel & Next.js