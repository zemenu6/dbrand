/**
 * APP CONSTANTS - Mobile app configuration center
 * Purpose: Centralized configuration for Dbrand mobile application
 * Advantages: Environment switching, consistent UI, maintainable code
 */

class AppConstants {
  // API Configuration with environment awareness
  // Purpose: Dynamic URL switching for dev/prod environments
  // Advantage: Single configuration point for all API calls
  static const String baseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'http://10.0.2.2:8080/api');
  
  // Authentication endpoint path
  // Purpose: User login and registration API routes
  static const String authEndpoint = '/auth';
  
  // Product catalog endpoint path
  // Advantage: Centralized product API routing
  static const String shoesEndpoint = '/shoes';
  
  // Order management endpoint path
  // Purpose: Order processing and tracking APIs
  static const String ordersEndpoint = '/orders';
  
  // Local storage keys for data persistence
  // Advantage: Prevents key conflicts and typos
  // Purpose: Secure token and user data storage
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  
  // Application branding configuration
  // Purpose: Consistent app identity across screens
  // Advantage: Easy branding updates
  static const String appName = 'Dbrand Shoes';
  static const String appVersion = '1.0.0';
  
  // UI spacing and design constants
  // Advantage: Consistent spacing across entire app
  // Purpose: Material Design compliance
  static const double defaultPadding = 16.0;
  static const double cardRadius = 12.0;
  static const double buttonRadius = 8.0;
  
  // Business logic constants for delivery
  // Purpose: Consistent delivery time calculations
  // Advantage: Easy business rule modifications
  static const List<int> deliveryDaysOptions = [0, 3, 7, 14];
  static const Map<int, String> deliveryDaysLabels = {
    0: 'Today',
    3: 'After 3 days',
    7: 'After 1 week',
    14: 'After 2 weeks',
  };
}
