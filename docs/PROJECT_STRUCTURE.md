# Project Structure Overview

## 🏗️ Three-Tier Architecture

```
dbrand-system/
├── mobile-app/                    # Flutter Customer App (< 50 MB)
│   ├── lib/
│   │   ├── core/                  # Core utilities
│   │   │   ├── constants/         # App constants
│   │   │   ├── di/               # Dependency injection
│   │   │   ├── errors/           # Error handling
│   │   │   ├── network/          # API client
│   │   │   └── usecases/         # Base usecase
│   │   ├── data/                 # Data layer
│   │   │   ├── datasources/      # Local & remote data
│   │   │   ├── models/           # Data models
│   │   │   └── repositories/     # Repository implementations
│   │   ├── domain/               # Business logic
│   │   │   ├── repositories/     # Repository interfaces
│   │   │   └── usecases/         # Business use cases
│   │   ├── presentation/         # UI layer
│   │   │   ├── bloc/            # State management
│   │   │   ├── screens/         # App screens
│   │   │   └── widgets/         # Reusable widgets
│   │   ├── app.dart              # App configuration
│   │   └── main.dart             # Entry point
│   ├── pubspec.yaml              # Dependencies (optimized)
│   └── assets/                   # Minimal assets only
│
├── admin-dashboard/              # Web Admin Panel (HTML/CSS/JS)
│   ├── index.html                # Main HTML file
│   ├── styles.css                # CSS styling
│   ├── script.js                 # JavaScript logic
│   └── assets/                   # Admin assets (if needed)
│
├── backend-api/                   # Spring Boot Backend
│   ├── src/main/java/com/dbrand/
│   │   ├── config/               # Configuration classes
│   │   │   ├── SecurityConfig.java
│   │   │   ├── JwtTokenUtil.java
│   │   │   └── OpenApiConfig.java
│   │   ├── controller/           # REST controllers
│   │   │   ├── AuthController.java
│   │   │   ├── ShoeController.java
│   │   │   ├── OrderController.java
│   │   │   └── AdminController.java
│   │   ├── dto/                  # Data Transfer Objects
│   │   │   ├── auth/
│   │   │   ├── shoe/
│   │   │   ├── order/
│   │   │   └── admin/
│   │   ├── exception/            # Global exception handling
│   │   │   └── GlobalExceptionHandler.java
│   │   ├── model/                # Domain models
│   │   │   ├── User.java
│   │   │   ├── Shoe.java
│   │   │   ├── Order.java
│   │   │   └── Payment.java
│   │   ├── repository/           # Data access (jOOQ)
│   │   │   ├── UserRepository.java
│   │   │   ├── ShoeRepository.java
│   │   │   ├── OrderRepository.java
│   │   │   └── PaymentRepository.java
│   │   ├── security/             # Security components
│   │   │   ├── JwtAuthenticationFilter.java
│   │   │   └── JwtAuthenticationEntryPoint.java
│   │   ├── service/              # Business logic
│   │   │   ├── AuthService.java
│   │   │   ├── ShoeService.java
│   │   │   ├── OrderService.java
│   │   │   └── AdminService.java
│   │   └── DbrandApplication.java # Main application
│   ├── src/main/resources/
│   │   ├── application.properties  # Configuration
│   │   └── schema.sql             # Database schema
│   └── pom.xml                    # Maven configuration
│
├── database/                      # Database files
│   ├── schema.sql                 # Complete schema
│   ├── migrations/                # Database migrations
│   └── seeds/                     # Sample data
│
└── docs/                         # Documentation
    ├── API_DOCUMENTATION.md      # Complete API docs
    ├── SIZE_OPTIMIZATION.md      # Mobile app optimization
    ├── SYSTEM_OVERVIEW.md        # System architecture
    └── README.md                 # General documentation
```

---

## 📱 Mobile App Structure (Flutter)

### Clean Architecture Layers

#### 1. Core Layer (`lib/core/`)
- **Constants**: App-wide constants and configuration
- **Dependency Injection**: Service locator setup
- **Error Handling**: Failure classes and error management
- **Network**: HTTP client configuration
- **Use Cases**: Base usecase class

#### 2. Data Layer (`lib/data/`)
- **Data Sources**: Local storage and remote API
- **Models**: Data transfer objects with JSON serialization
- **Repositories**: Implementation of repository interfaces

#### 3. Domain Layer (`lib/domain/`)
- **Repositories**: Abstract repository interfaces
- **Use Cases**: Business logic operations
- **Entities**: Core business objects

#### 4. Presentation Layer (`lib/presentation/`)
- **BLoC**: State management for each feature
- **Screens**: UI screens for different app sections
- **Widgets**: Reusable UI components

### Size Optimization Features
- Minimal dependencies only
- No admin UI components
- Optimized assets (WebP images)
- Tree shaking enabled
- System fonts instead of custom fonts

---

## 🖥️ Admin Dashboard Structure (Web)

### Pure HTML/CSS/JavaScript
- **No framework dependencies**
- **Vanilla JavaScript ES6+**
- **Fetch API** for backend communication
- **CSS Grid/Flexbox** for responsive design
- **JWT authentication** with secure storage

### Key Features
- **User Management**: CRUD operations, role management
- **Shoe Management**: Inventory, images, pricing
- **Order Management**: Status updates, delivery settings
- **Payment Management**: Status tracking, revenue reports

---

## 🚀 Backend API Structure (Spring Boot)

### Layered Architecture

#### 1. Configuration Layer
- **Security**: JWT authentication, role-based access
- **Database**: PostgreSQL with jOOQ configuration
- **API**: OpenAPI/Swagger documentation

#### 2. Controller Layer
- **REST endpoints** for all operations
- **Input validation** with proper error handling
- **Role-based access control** for admin endpoints

#### 3. Service Layer
- **Business logic** implementation
- **Transaction management**
- **Security checks** and validation

#### 4. Repository Layer
- **jOOQ for database operations**
- **No JPA/Hibernate** for better performance
- **SQL injection prevention**

#### 5. Model Layer
- **Domain entities** with proper relationships
- **DTOs** for request/response handling
- **Validation annotations**

---

## 🗄️ Database Structure

### Tables with Relationships
```
users (1) ──────── (∞) orders
users (1) ──────── (∞) payments
shoes (1) ──────── (∞) shoe_images
shoes (1) ──────── (∞) shoe_sizes
orders (1) ──────── (∞) order_items
orders (1) ──────── (1) payments
```

### Key Features
- **UUID primary keys** for security
- **Foreign key constraints** for data integrity
- **Indexes** for performance optimization
- **Triggers** for automatic timestamp updates
- **Views** for complex queries

---

## 🔐 Security Architecture

### Authentication Flow
1. **User Login** → JWT token generation
2. **Token Storage** → Secure local storage
3. **API Requests** → Bearer token in headers
4. **Token Validation** → Backend verification
5. **Role Check** → Authorization based on user role

### Security Features
- **BCrypt password hashing**
- **JWT token expiration**
- **Role-based access control**
- **SQL injection prevention**
- **CORS configuration**
- **Input validation**

---

## 📊 Data Flow Architecture

### Mobile App Flow
```
UI Screen → BLoC → Use Case → Repository → Data Source → API
```

### Admin Dashboard Flow
```
UI → JavaScript → Fetch API → Backend API → Database
```

### Backend Flow
```
Controller → Service → Repository → jOOQ → PostgreSQL
```

---

## 🚀 Deployment Architecture

### Mobile App Deployment
- **Android**: App Bundle (AAB) with Play Store splitting
- **iOS**: App Store slicing optimization
- **Progressive Web App**: Optional PWA version

### Admin Dashboard Deployment
- **Static Hosting**: CDN deployment
- **HTTPS**: Secure connection
- **Domain**: Separate subdomain

### Backend API Deployment
- **Docker**: Containerized deployment
- **Cloud Platform**: AWS/Azure/GCP
- **Load Balancer**: High availability
- **Database**: Managed PostgreSQL service

---

## 📈 Scalability Considerations

### Mobile App
- **Lazy Loading**: On-demand content loading
- **Caching**: Local storage for offline access
- **Image Optimization**: Progressive loading
- **State Management**: Efficient BLoC patterns

### Admin Dashboard
- **Pagination**: Large dataset handling
- **Search/Filter**: Efficient data retrieval
- **Real-time Updates**: WebSocket integration (future)
- **Export Features**: CSV/PDF generation

### Backend API
- **Connection Pooling**: Database optimization
- **Caching**: Redis for frequently accessed data
- **Microservices**: Future service separation
- **Monitoring**: Performance metrics

---

## 🧪 Testing Architecture

### Mobile App Testing
- **Unit Tests**: Business logic validation
- **Widget Tests**: UI component testing
- **Integration Tests**: API communication
- **Performance Tests**: Memory and speed

### Admin Dashboard Testing
- **Unit Tests**: JavaScript functions
- **Integration Tests**: API communication
- **E2E Tests**: User workflow testing
- **Security Tests**: Authentication flows

### Backend API Testing
- **Unit Tests**: Service layer testing
- **Integration Tests**: Database operations
- **API Tests**: Endpoint validation
- **Security Tests**: Authentication and authorization

---

This architecture ensures **clean separation of concerns**, **scalability**, **maintainability**, and **optimal performance** for a production-ready e-commerce system.
