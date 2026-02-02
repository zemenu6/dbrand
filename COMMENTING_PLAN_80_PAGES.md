# COMPREHENSIVE COMMENTING PLAN - 80 PAGES TOTAL

## COMMENTING RULES:
- Maximum 3 lines per comment block
- Maximum 15 comments per page (5 areas with 3 comments each)
- Focus on purpose, advantages, and integration points

## COMPLETED PAGES (3/80):
1. ✅ AuthController.java - Authentication endpoints
2. ✅ User.java - User model with role management  
3. ✅ Shoe.java - Product model with inventory
4. ✅ Order.java - Order model with delivery tracking

## REMAINING PAGES TO COMMENT (77/80):

### BACKEND LAYER (25 pages):
5. Payment.java - Payment model with transaction tracking
6. AdminController.java - Admin management endpoints
7. ShoeController.java - Product API endpoints
8. OrderController.java - Order processing endpoints
9. AuthService.java - Authentication business logic
10. UserService.java - User management service
11. ShoeService.java - Product management service
12. OrderService.java - Order processing service
13. PaymentService.java - Payment processing service
14. UserRepository.java - User data access layer
15. ShoeRepository.java - Product data access layer
16. OrderRepository.java - Order data access layer
17. PaymentRepository.java - Payment data access layer
18. OrderItemRepository.java - Order item data access
19. SecurityConfig.java - Security configuration
20. JwtTokenUtil.java - JWT token management
21. JwtAuthenticationFilter.java - JWT request filter
22. JwtAuthenticationEntryPoint.java - JWT error handling
23. GlobalExceptionHandler.java - Global error handling
24. UserDetailsServiceImpl.java - Spring Security integration
25. OpenApiConfig.java - Swagger documentation config
26. AuthResponse.java - Authentication response DTO
27. LoginRequest.java - Login request DTO
28. SignupRequest.java - Signup request DTO
29. ShoeResponse.java - Shoe response DTO

### MOBILE APP LAYER (25 pages):
30. login_screen.dart - User authentication UI
31. signup_screen.dart - User registration UI
32. home_screen.dart - Main dashboard UI
33. shoe_detail_screen.dart - Product details UI
34. cart_screen.dart - Shopping cart UI
35. order_list_screen.dart - Order history UI
36. profile_screen.dart - User profile UI
37. auth_bloc.dart - Authentication state management
38. shoe_bloc.dart - Product state management
39. cart_bloc.dart - Cart state management
40. order_bloc.dart - Order state management
41. auth_event.dart - Authentication events
42. auth_state.dart - Authentication states
43. shoe_event.dart - Product events
44. shoe_state.dart - Product states
45. cart_event.dart - Cart events
46. cart_state.dart - Cart states
47. auth_repository_impl.dart - Auth data repository
48. shoe_repository_impl.dart - Product data repository
49. cart_repository_impl.dart - Cart data repository
50. order_repository_impl.dart - Order data repository
51. auth_remote_datasource.dart - Auth API client
52. shoe_remote_datasource.dart - Product API client
53. cart_remote_datasource.dart - Cart API client
54. order_remote_datasource.dart - Order API client

### ADMIN DASHBOARD LAYER (15 pages):
55. index.html - Admin dashboard structure
56. script.js - Dashboard JavaScript logic
57. styles.css - Dashboard styling
58. Authentication functions - Login/logout logic
59. User management functions - CRUD operations
60. Shoe management functions - Inventory control
61. Order management functions - Order processing
62. Payment management functions - Financial tracking
63. Dashboard statistics - Analytics display
64. Modal management - UI interactions
65. Data loading functions - API integration
66. Error handling - User feedback
67. Navigation functions - Page routing
68. Form validation - Input checking
69. Utility functions - Helper methods

### DATABASE LAYER (10 pages):
70. schema.sql - Complete database structure
71. Users table - Account management
72. Shoes table - Product catalog
73. Orders table - Transaction records
74. Payments table - Financial tracking
75. Shoe_images table - Media management
76. Shoe_sizes table - Inventory tracking
77. Order_items table - Transaction details
78. Database indexes - Performance optimization
79. Database triggers - Automatic operations
80. Database views - Query optimization

## IMPLEMENTATION STRATEGY:

### Phase 1: Critical Backend Files (Pages 5-15)
- Models, Services, Repositories
- Focus on business logic and data flow

### Phase 2: API Layer (Pages 16-29) 
- Controllers, DTOs, Configuration
- Focus on integration and security

### Phase 3: Mobile App Core (Pages 30-45)
- Screens, BLoC, Repositories
- Focus on user experience and state management

### Phase 4: Mobile App Data (Pages 46-54)
- Data sources, models, API clients
- Focus on data flow and error handling

### Phase 5: Admin Dashboard (Pages 55-69)
- HTML, JavaScript, CSS, Functions
- Focus on management capabilities

### Phase 6: Database Layer (Pages 70-80)
- Schema, tables, optimization
- Focus on data integrity and performance

## COMMENT TEMPLATE (Max 3 lines each):

```
/**
 * [COMPONENT NAME] - [Brief purpose]
 * Purpose: [What it does in 1 line]
 * Advantages: [Key benefits in 1 line]
 */

// [Field/Method name]
// Purpose: [What it does]
// Advantage: [Why it's beneficial]
```

This plan ensures comprehensive documentation across all 80 pages while maintaining the 3-line maximum rule and 15 comments per page limit.