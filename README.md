# Dbrand Shoes E-Commerce System

A professional three-tier shoes e-commerce system with optimized mobile app size (< 50 MB) and complete admin management.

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

### Technology Stack
- **Framework**: Flutter (latest stable) with Material 3
- **Architecture**: Clean Architecture with BLoC state management
- **Navigation**: Go Router
- **HTTP Client**: Dio for HTTP
- **Local Storage**: SharedPreferences
- **Image Loading**: CachedNetworkImage (optimized)

### Features
- User authentication (JWT)
- Browse shoes with filters
- View shoe details
- Cart management
- Checkout process
- Order tracking
- Delivery date display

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

---

## 🚀 Backend API (Spring Boot)

### Core Responsibilities
- Authentication & authorization
- Business logic & validation
- Delivery date calculation
- Data security
- Performance optimization

### Technology Stack
- **Framework**: Spring Boot 3.4.1 with Java 21
- **Database**: PostgreSQL with jOOQ (no JPA/Hibernate)
- **Authentication**: JWT-based with role-based access control
- **API Documentation**: OpenAPI/Swagger
- **Security**: Spring Security with BCrypt password hashing

## 📁 Project Structure

```
dbrand-system/
├── mobile-app/                    # Flutter Customer App (< 50 MB)
│   ├── lib/
│   │   ├── core/                  # Core utilities
│   │   ├── data/                  # Data layer
│   │   ├── domain/                # Business logic
│   │   └── presentation/          # UI layer
│   ├── pubspec.yaml              # Dependencies (optimized)
│   └── assets/                   # Minimal assets only
│
├── admin-dashboard/              # Web Admin Panel (HTML/CSS/JS)
│   ├── index.html                # Main HTML file
│   ├── styles.css                # CSS styling
│   ├── script.js                 # JavaScript logic
│   └── assets/                   # Admin assets
│
├── backend-api/                   # Spring Boot Backend
│   ├── src/main/java/com/dbrand/
│   │   ├── config/               # Configuration classes
│   │   ├── controller/           # REST controllers
│   │   ├── dto/                  # Data Transfer Objects
│   │   ├── exception/            # Global exception handling
│   │   ├── model/                # Domain models
│   │   ├── repository/           # Data access (jOOQ)
│   │   ├── security/             # Security components
│   │   └── service/              # Business logic
│   ├── src/main/resources/
│   │   ├── application.properties  # Configuration
│   │   └── schema.sql             # Database schema
│   └── pom.xml                    # Maven configuration
│
├── database/                      # Database files
│   ├── schema.sql                 # Complete schema
│   └── migrations/                # Database migrations
│
└── docs/                         # Documentation
    ├── API_DOCUMENTATION.md      # Complete API docs
    ├── SIZE_OPTIMIZATION.md      # Mobile app optimization
    ├── DELIVERY_DATE_LOGIC.md     # Business logic details
    ├── PROJECT_STRUCTURE.md      # Architecture details
    └── PRODUCTION_BEST_PRACTICES.md # Production guidelines
```

### Mobile App Structure (Flutter)
```
lib/
├── core/
│   ├── constants/       # App constants
│   ├── di/             # Dependency injection
│   ├── errors/         # Failure classes
│   ├── network/        # API client
│   └── usecases/       # Base usecase class
├── data/
│   ├── datasources/    # Local and remote data sources
│   ├── models/         # Data models
│   └── repositories/    # Repository implementations
├── domain/
│   ├── repositories/    # Repository interfaces
│   └── usecases/       # Business logic use cases
├── presentation/
│   ├── bloc/           # BLoC state management
│   ├── screens/        # UI screens
│   └── widgets/        # Reusable widgets
├── app.dart
└── main.dart
```

### Backend Structure (Spring Boot)
```
backend/src/main/java/com/dbrand/
├── config/           # Security, JWT, OpenAPI configuration
├── controller/       # REST API controllers
├── dto/             # Data Transfer Objects
├── exception/       # Global exception handling
├── model/           # Domain models
├── repository/      # Data access layer (jOOQ)
├── security/        # JWT filters and entry point
└── service/         # Business logic layer
```

## 🚀 Getting Started

### Prerequisites
- Java 21+
- PostgreSQL 12+
- Flutter 3.10.0+
- Maven 3.8+

### Backend Setup

1. **Database Setup**
   ```sql
   CREATE DATABASE dbrand_db;
   -- Run the database/schema.sql file to create tables
   ```

2. **Configuration**
   Update `backend-api/src/main/resources/application.properties` with your database credentials:
   ```properties
   spring.datasource.url=jdbc:postgresql://localhost:5432/dbrand_db
   spring.datasource.username=your_username
   spring.datasource.password=your_password
   ```

3. **Run Backend**
   ```bash
   cd backend-api
   mvn spring-boot:run
   ```

   The API will be available at `http://localhost:8080`

### Mobile App Setup

1. **Install Dependencies**
   ```bash
   cd mobile-app
   flutter pub get
   ```

2. **Generate Code**
   ```bash
   flutter packages pub run build_runner build
   ```

3. **Run App**
   ```bash
   flutter run
   ```

### Admin Dashboard Setup

1. **Open Admin Dashboard**
   ```bash
   cd admin-dashboard
   # Open index.html in a web browser
   ```

2. **Configure API URL**
   Edit `admin-dashboard/script.js` to set the correct API URL:
   ```javascript
   const API_BASE_URL = 'http://localhost:8080/api';
   ```

---

## 📚 API Documentation

### User Endpoints
- `POST /api/auth/signup` - Register new user
- `POST /api/auth/login` - User login
- `GET /api/shoes` - Get all shoes with filters
- `GET /api/shoes/{id}` - Get shoe details
- `POST /api/orders` - Create order
- `GET /api/orders/my` - Get user orders
- `GET /api/orders/{id}` - Get order details

### Admin Endpoints
- `GET /api/admin/users` - View all users
- `PUT /api/admin/users/{id}` - Update user
- `DELETE /api/admin/users/{id}` - Delete user
- `GET /api/admin/shoes` - View all shoes (admin)
- `POST /api/admin/shoes` - Create shoe
- `PUT /api/admin/shoes/{id}` - Update shoe
- `DELETE /api/admin/shoes/{id}` - Delete shoe
- `GET /api/admin/orders` - View all orders
- `PUT /api/admin/orders/{id}/status` - Update order status
- `GET /api/admin/payments` - View payment records

### Interactive Documentation
- Swagger UI: `http://localhost:8080/swagger-ui.html`
- OpenAPI JSON: `http://localhost:8080/api-docs`

---

## 🗄️ Database Design

### Tables
- `users` - User accounts and roles (with admin fields)
- `shoes` - Shoe product information
- `shoe_images` - Product images (separate table)
- `shoe_sizes` - Size and stock information
- `orders` - Order records (with delivery tracking)
- `order_items` - Individual order items
- `payments` - Payment tracking

### Key Features
- **UUID primary keys** for security
- **Foreign key constraints** for data integrity
- **Indexes for performance** optimization
- **Automatic timestamp updates** with triggers
- **Order number generation** with unique format
- **Delivery date calculation** with automatic triggers

---

## 🎯 Delivery Date Logic

### Business Logic
The system calculates delivery dates based on admin-selected delivery duration:

```java
// Backend calculation
LocalDateTime deliveryDate = orderDate.plusDays(deliveryDays);

// Available options
- Today (0 days): delivery_date = order_date
- After 3 days: delivery_date = order_date + 3 days
- After 1 week: delivery_date = order_date + 7 days
- After 2 weeks: delivery_date = order_date + 14 days
- Custom days: delivery_date = order_date + custom_days
```

### Integration
- **Mobile App**: Displays calculated delivery dates
- **Admin Dashboard**: Sets delivery times for orders
- **Backend API**: Handles calculation logic
- **Database**: Stores and triggers updates

---

## 📱 Mobile App Size Optimization

### Target: < 50 MB Android App Bundle

#### Optimization Strategies
- **Removed Heavy Dependencies**: Eliminated `google_fonts` (~3-5 MB saved)
- **Minimal Dependencies**: Only essential packages included
- **Tree Shaking**: Enabled for unused code/assets
- **WebP Images**: Compressed image format
- **System Fonts**: Instead of custom font files
- **No Admin Resources**: Admin UI completely separate

#### Build Configuration
```bash
# Optimized build command
flutter build appbundle --release --shrink --tree-shake-icons
```

#### Expected Results
- **Android App Bundle**: < 50 MB
- **Download Size**: < 30 MB (after Play Store compression)
- **Install Size**: < 45 MB (on device)

---

## 🔐 Security Features

### Authentication & Authorization
- **JWT-based authentication** with token expiration
- **Role-based access control** (USER/ADMIN)
- **BCrypt password hashing** (strength 12)
- **SQL injection prevention** with jOOQ
- **CORS configuration** for cross-origin requests
- **Input validation** on all endpoints

### Admin Security
- **Admin-only endpoints** with role verification
- **Secure token storage** in localStorage
- **Automatic token refresh** mechanism
- **Session management** with proper logout

### Mobile App Security
- **Secure token storage** with SharedPreferences
- **Automatic token injection** in API calls
- **Request/response interceptors** for security
- **Input validation** on all forms

---

## 🛒 Business Features

### Customer Features
- **User Registration & Login** with email verification
- **Shoe Browsing** with filters (brand, size, price)
- **Detailed Product Views** with multiple images
- **Shopping Cart** with size selection
- **Checkout Process** with delivery options
- **Order History** with tracking
- **Delivery Date Display** (calculated by backend)

### Admin Features
- **User Management**: View, enable/disable, delete users, change roles
- **Shoe Management**: Add/update shoes, manage inventory, upload images
- **Order Management**: View orders, set delivery times, update status
- **Payment Management**: View payment records, update status
- **Delivery Settings**: Configure delivery options per order

---

## 🧪 Testing

### Backend Tests
```bash
cd backend-api
mvn test
```

### Mobile App Tests
```bash
cd mobile-app
flutter test
```

### Admin Dashboard Tests
- Manual testing in web browser
- Automated testing with browser automation tools

---

## 🚀 Deployment

### Backend Deployment
1. **Build JAR**: `mvn clean package`
2. **Docker**: `docker build -t dbrand/api .`
3. **Deploy**: To cloud server with PostgreSQL
4. **Configure**: Environment variables for production
5. **Run**: `java -jar dbrand-app.jar`

### Mobile App Deployment
1. **Build Release**: `flutter build appbundle --release`
2. **Google Play**: Upload AAB to Play Console
3. **App Store**: Build iOS version for App Store
4. **Configure**: Production API endpoint

### Admin Dashboard Deployment
1. **Static Hosting**: Deploy to web server or CDN
2. **HTTPS**: Configure SSL certificate
3. **Domain**: Set up subdomain (e.g., admin.dbrand.com)

---

## 📊 Monitoring & Performance

### Backend Monitoring
- **Application Metrics**: Spring Boot Actuator
- **Database Performance**: Connection pooling, query optimization
- **API Performance**: Response time monitoring
- **Error Tracking**: Comprehensive logging

### Mobile App Performance
- **Memory Management**: Proper dispose patterns
- **Network Optimization**: Efficient API calls
- **Image Loading**: Progressive loading with caching
- **State Management**: Efficient BLoC patterns

---

## 🤝 Contributing

1. **Fork** the repository
2. **Create** feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** changes (`git commit -m 'Add amazing feature'`)
4. **Push** to branch (`git push origin feature/amazing-feature`)
5. **Create** Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 📞 Support

For technical support and questions:
- **Documentation**: Check the `docs/` folder
- **Issues**: Create GitHub issue
- **Contact**: Development team

---

## 📚 Additional Documentation

- **[API Documentation](docs/API_DOCUMENTATION.md)** - Complete API reference
- **[Size Optimization Guide](docs/SIZE_OPTIMIZATION.md)** - Mobile app optimization
- **[Delivery Date Logic](docs/DELIVERY_DATE_LOGIC.md)** - Business logic details
- **[Project Structure](docs/PROJECT_STRUCTURE.md)** - Architecture details
- **[Production Best Practices](docs/PRODUCTION_BEST_PRACTICES.md)** - Production guidelines

---

**Built with ❤️ for production use - Three-tier architecture with optimized mobile app**
# dbrand
# dbrand2
# dbrand
# dbrand
# dbrand
