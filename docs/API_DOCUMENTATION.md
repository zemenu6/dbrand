# Complete API Documentation

## Base URL
```
http://localhost:8080/api
```

## Authentication
All protected endpoints require JWT token:
```
Authorization: Bearer <token>
```

---

## USER ENDPOINTS

### Authentication

#### POST /api/auth/signup
Register new user account.

**Request:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "phone": "+1234567890",
  "password": "password123"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "type": "Bearer",
  "role": "USER",
  "name": "John Doe",
  "email": "john@example.com"
}
```

#### POST /api/auth/login
Authenticate user.

**Request:**
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "type": "Bearer",
  "role": "USER",
  "name": "John Doe",
  "email": "john@example.com"
}
```

### Shoes

#### GET /api/shoes
Get all shoes with filters.

**Query Parameters:**
- `brand` (optional): Filter by brand
- `minSize` (optional): Minimum size
- `maxSize` (optional): Maximum size
- `minPrice` (optional): Minimum price
- `maxPrice` (optional): Maximum price

**Response:**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "name": "Air Max 90",
    "brand": "Nike",
    "description": "Classic running shoe",
    "price": 120.00,
    "primaryImageUrl": "https://example.com/airmax90.jpg",
    "sizes": [
      {
        "size": 8,
        "stockCount": 15
      }
    ]
  }
]
```

#### GET /api/shoes/{id}
Get shoe details.

**Response:**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "name": "Air Max 90",
  "brand": "Nike",
  "description": "Classic running shoe",
  "price": 120.00,
  "images": [
    {
      "id": "img1",
      "imageUrl": "https://example.com/airmax90-1.jpg",
      "isPrimary": true,
      "displayOrder": 1
    }
  ],
  "sizes": [
    {
      "size": 8,
      "stockCount": 15
    }
  ]
}
```

### Orders

#### POST /api/orders
Create new order.

**Request:**
```json
{
  "items": [
    {
      "shoeId": "550e8400-e29b-41d4-a716-446655440000",
      "size": 8,
      "quantity": 1
    }
  ],
  "deliveryDays": 7
}
```

**Response:**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440001",
  "orderNumber": "ORD20240115000001",
  "userId": "550e8400-e29b-41d4-a716-446655440002",
  "totalPrice": 120.00,
  "status": "PROCESSING",
  "orderDate": "2024-01-15T10:30:00",
  "deliveryDate": "2024-01-22T10:30:00",
  "deliveryDays": 7,
  "items": [
    {
      "shoeId": "550e8400-e29b-41d4-a716-446655440000",
      "shoeName": "Air Max 90",
      "shoeBrand": "Nike",
      "size": 8,
      "quantity": 1,
      "price": 120.00,
      "imageUrl": "https://example.com/airmax90.jpg"
    }
  ]
}
```

#### GET /api/orders/my
Get user's orders.

**Response:**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440001",
    "orderNumber": "ORD20240115000001",
    "totalPrice": 120.00,
    "status": "PROCESSING",
    "orderDate": "2024-01-15T10:30:00",
    "deliveryDate": "2024-01-22T10:30:00",
    "deliveryDays": 7,
    "items": [...]
  }
]
```

#### GET /api/orders/{id}
Get order details.

---

## ADMIN ENDPOINTS

### Users Management

#### GET /api/admin/users
Get all users.

**Response:**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440002",
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "+1234567890",
    "role": "USER",
    "isEnabled": true,
    "isDeleted": false,
    "createdAt": "2024-01-15T10:30:00",
    "lastLogin": "2024-01-15T11:00:00"
  }
]
```

#### GET /api/admin/users/{id}
Get user details.

#### PUT /api/admin/users/{id}
Update user.

**Request:**
```json
{
  "name": "John Smith",
  "email": "johnsmith@example.com",
  "phone": "+1234567890",
  "role": "USER",
  "isEnabled": true
}
```

#### DELETE /api/admin/users/{id}
Delete user.

#### POST /api/admin/users/{id}/force-password-change
Force password change.

**Request:**
```json
{
  "newPassword": "temporaryPassword123"
}
```

#### GET /api/admin/users/count
Get total users count.

**Response:**
```json
{
  "count": 150
}
```

### Shoes Management

#### GET /api/admin/shoes
Get all shoes (admin view).

**Response:**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "name": "Air Max 90",
    "brand": "Nike",
    "description": "Classic running shoe",
    "price": 120.00,
    "isActive": true,
    "isDeleted": false,
    "createdAt": "2024-01-15T10:30:00",
    "imageCount": 3,
    "totalStock": 45
  }
]
```

#### POST /api/admin/shoes
Create new shoe.

**Request:**
```json
{
  "name": "New Shoe Model",
  "brand": "Nike",
  "description": "Latest running shoe",
  "price": 150.00,
  "images": [
    {
      "imageUrl": "https://example.com/newshoe1.jpg",
      "isPrimary": true,
      "displayOrder": 1
    }
  ],
  "sizes": [
    {
      "size": 8,
      "stockCount": 20
    }
  ]
}
```

#### PUT /api/admin/shoes/{id}
Update shoe.

#### DELETE /api/admin/shoes/{id}
Delete shoe.

#### POST /api/admin/shoes/{id}/images
Add shoe image.

**Request:**
```json
{
  "imageUrl": "https://example.com/newimage.jpg",
  "isPrimary": false,
  "displayOrder": 2
}
```

#### PUT /api/admin/shoes/{id}/sizes/{size}
Update shoe size stock.

**Request:**
```json
{
  "stockCount": 25,
  "isActive": true
}
```

#### GET /api/admin/shoes/count
Get total shoes count.

### Orders Management

#### GET /api/admin/orders
Get all orders.

**Response:**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440001",
    "orderNumber": "ORD20240115000001",
    "userName": "John Doe",
    "userEmail": "john@example.com",
    "totalPrice": 120.00,
    "status": "PROCESSING",
    "orderDate": "2024-01-15T10:30:00",
    "deliveryDate": "2024-01-22T10:30:00",
    "deliveryDays": 7,
    "trackingNumber": null,
    "itemCount": 1
  }
]
```

#### GET /api/admin/orders/{id}
Get order details.

#### PUT /api/admin/orders/{id}/status
Update order status.

**Request:**
```json
{
  "status": "SHIPPED",
  "deliveryDays": 3,
  "trackingNumber": "TRACK123456789"
}
```

#### GET /api/admin/orders/count
Get total orders count.

### Payments Management

#### GET /api/admin/payments
Get all payments.

**Response:**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440003",
    "orderNumber": "ORD20240115000001",
    "paymentReference": "PAY20240115000001",
    "amount": 120.00,
    "status": "PENDING",
    "paymentMethod": "CREDIT_CARD",
    "paymentDate": null,
    "createdDate": "2024-01-15T10:30:00"
  }
]
```

#### PUT /api/admin/payments/{id}/status
Update payment status.

**Request:**
```json
{
  "status": "PAID",
  "paymentDate": "2024-01-15T11:00:00"
}
```

#### GET /api/admin/payments/total
Get total revenue.

**Response:**
```json
{
  "total": 15420.50,
  "paidTotal": 14200.00,
  "pendingTotal": 1220.50
}
```

---

## DELIVERY DATE CALCULATION

### Logic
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

### Example
```json
{
  "orderDate": "2024-01-15T10:30:00",
  "deliveryDays": 7,
  "deliveryDate": "2024-01-22T10:30:00"
}
```

---

## ERROR RESPONSES

### Validation Error (400)
```json
{
  "timestamp": "2024-01-15T10:30:00",
  "status": 400,
  "error": "Validation Error",
  "message": {
    "email": "Email should be valid",
    "password": "Password must be at least 6 characters"
  },
  "path": "/api/auth/signup"
}
```

### Unauthorized (401)
```json
{
  "timestamp": "2024-01-15T10:30:00",
  "status": 401,
  "error": "Unauthorized",
  "message": "Invalid credentials",
  "path": "/api/auth/login"
}
```

### Forbidden (403)
```json
{
  "timestamp": "2024-01-15T10:30:00",
  "status": 403,
  "error": "Forbidden",
  "message": "Access denied. Admin role required.",
  "path": "/api/admin/users"
}
```

### Not Found (404)
```json
{
  "timestamp": "2024-01-15T10:30:00",
  "status": 404,
  "error": "Not Found",
  "message": "Shoe not found",
  "path": "/api/shoes/invalid-id"
}
```

### Internal Server Error (500)
```json
{
  "timestamp": "2024-01-15T10:30:00",
  "status": 500,
  "error": "Internal Server Error",
  "message": "Unexpected error occurred",
  "path": "/api/shoes"
}
```

---

## SWAGGER DOCUMENTATION

Interactive API documentation available at:
- **Swagger UI**: `http://localhost:8080/swagger-ui.html`
- **OpenAPI JSON**: `http://localhost:8080/api-docs`

---

## RATE LIMITING

- **Authentication endpoints**: 5 requests per minute
- **User endpoints**: 100 requests per minute
- **Admin endpoints**: 200 requests per minute

---

## PAGINATION

List endpoints support pagination:
```
?page=0&size=20&sort=createdAt,desc
```

**Response:**
```json
{
  "content": [...],
  "totalElements": 150,
  "totalPages": 8,
  "size": 20,
  "number": 0,
  "first": true,
  "last": false
}
```
