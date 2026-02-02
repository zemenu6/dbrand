# Dbrand Shoes E-Commerce System

A professional three-tier shoes e-commerce system with optimized mobile app size.

## 🏗️ System Architecture

### Three Separate Parts
1. **Customer Mobile App** - Flutter (< 50 MB)
2. **Admin Web Dashboard** - Pure HTML/CSS/JavaScript
3. **Backend API** - Spring Boot + PostgreSQL

---

## 📱 Customer Mobile App (Flutter)

### Size Optimization Features
- **Target Size**: < 50 MB Android App Bundle
- **Tree-shaking enabled** for unused assets
- **WebP images** for smaller file sizes
- **Minimal dependencies** only
- **No admin UI** or resources bundled
- **Release build optimization**

### Features
- User authentication (JWT)
- Browse shoes with filters
- View shoe details
- Cart management
- Checkout process
- Order tracking
- Delivery date display

### Technology Stack
- Flutter (latest stable)
- Material 3
- Clean Architecture
- BLoC state management
- Dio for HTTP
- SharedPreferences for storage

---

## 🖥️ Admin Web Dashboard

### Separate Web Application
- **Pure HTML/CSS/JavaScript**
- **No framework dependencies**
- **Fetch API** for backend communication
- **JWT authentication**
- **Responsive design**

### Admin Features
- **User Management**: View, enable/disable, delete users, change roles
- **Shoes Management**: Add/update shoes, manage inventory, upload images
- **Order Management**: View orders, set delivery times, update status
- **Payment Management**: View payment records, update status

### Technology Stack
- HTML5
- CSS3 (with modern features)
- Vanilla JavaScript (ES6+)
- Fetch API
- JWT authentication

---

## 🚀 Backend API (Spring Boot)

### Core Responsibilities
- Authentication & authorization
- Business logic & validation
- Delivery date calculation
- Data security
- Performance optimization

### Technology Stack
- Spring Boot 3.x
- PostgreSQL with jOOQ
- JWT authentication
- Role-based access control
- OpenAPI documentation

---

## 📊 Database Design

### Tables
- `users` - User accounts and roles
- `shoes` - Product information
- `shoe_images` - Product images
- `shoe_sizes` - Size and stock data
- `orders` - Order records
- `order_items` - Order line items
- `payments` - Payment tracking

### Features
- UUID primary keys
- Foreign key constraints
- Performance indexes
- Transaction management
- BCrypt password hashing

---

## 🔐 Security Features

### Authentication
- JWT-based authentication
- Role-based authorization (USER/ADMIN)
- Token expiration management
- Secure password storage

### Data Protection
- SQL injection prevention
- Input validation
- CORS configuration
- HTTPS ready

---

## 🚀 Deployment

### Mobile App
- Android App Bundle (AAB) with Play Store splitting
- iOS App Store slicing optimization
- Progressive Web App (PWA) option

### Admin Dashboard
- Static web hosting
- CDN deployment ready
- HTTPS configuration

### Backend API
- Docker containerization
- Cloud deployment ready
- Load balancing support

---

## 📁 Project Structure

```
dbrand-system/
├── mobile-app/           # Flutter customer app
├── admin-dashboard/      # HTML/CSS/JS admin panel
├── backend-api/         # Spring Boot backend
├── database/            # SQL schemas and migrations
└── docs/               # API documentation
```

---

## 🎯 Key Differentiators

1. **Size Optimized**: Mobile app under 50 MB
2. **Separated Concerns**: Clear three-tier architecture
3. **Production Ready**: Security, scalability, maintainability
4. **Admin Independence**: Separate web dashboard
5. **Modern Tech Stack**: Latest stable technologies
6. **Clean Architecture**: Maintainable codebase

---

## 📞 Support

For technical support and questions, contact the development team.

**Built with ❤️ for production use**
