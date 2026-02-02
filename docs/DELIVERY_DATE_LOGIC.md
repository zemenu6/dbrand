# 🎯 Delivery Date Calculation Logic

## Business Requirements

The system must calculate delivery dates based on admin-selected delivery duration for each order. This is a **critical business logic** that affects customer experience and order fulfillment.

---

## 📅 Delivery Options

### Standard Delivery Options
1. **Today** (0 days)
2. **After 3 days** (3 days)
3. **After 1 week** (7 days)
4. **After 2 weeks** (14 days)
5. **Custom days** (any positive integer)

### User Interface Options
```javascript
// Admin Dashboard Options
const deliveryOptions = [
    { value: 0, label: 'Today' },
    { value: 3, label: 'After 3 days' },
    { value: 7, label: 'After 1 week' },
    { value: 14, label: 'After 2 weeks' },
    { value: 'custom', label: 'Custom days' }
];
```

---

## 🧮 Core Calculation Logic

### Backend Implementation (Java/Spring Boot)

```java
@Service
public class DeliveryDateService {
    
    /**
     * Calculate delivery date based on order date and delivery days
     */
    public LocalDateTime calculateDeliveryDate(LocalDateTime orderDate, Integer deliveryDays) {
        if (deliveryDays == null || deliveryDays < 0) {
            deliveryDays = 7; // Default to 1 week
        }
        
        return orderDate.plusDays(deliveryDays);
    }
    
    /**
     * Get delivery date with business day consideration
     * (Future enhancement: exclude weekends/holidays)
     */
    public LocalDateTime calculateBusinessDeliveryDate(LocalDateTime orderDate, Integer deliveryDays) {
        LocalDateTime deliveryDate = orderDate;
        int daysToAdd = deliveryDays != null ? deliveryDays : 7;
        
        for (int i = 0; i < daysToAdd; i++) {
            deliveryDate = deliveryDate.plusDays(1);
            // Skip weekends (Saturday = 6, Sunday = 7)
            while (deliveryDate.getDayOfWeek().getValue() > 5) {
                deliveryDate = deliveryDate.plusDays(1);
            }
        }
        
        return deliveryDate;
    }
    
    /**
     * Format delivery date for display
     */
    public String formatDeliveryDate(LocalDateTime deliveryDate) {
        return deliveryDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
    }
}
```

### Order Service Integration

```java
@Service
public class OrderService {
    
    @Autowired
    private DeliveryDateService deliveryDateService;
    
    public Order createOrder(CreateOrderRequest request, UUID userId) {
        // Create order
        Order order = new Order();
        order.setUserId(userId);
        order.setTotalPrice(calculateTotalPrice(request.getItems()));
        order.setStatus("PROCESSING");
        order.setOrderDate(LocalDateTime.now());
        order.setDeliveryDays(request.getDeliveryDays());
        
        // Calculate delivery date
        LocalDateTime deliveryDate = deliveryDateService.calculateDeliveryDate(
            order.getOrderDate(), 
            order.getDeliveryDays()
        );
        order.setDeliveryDate(deliveryDate);
        
        // Save order
        return orderRepository.save(order);
    }
    
    public Order updateOrderDelivery(UUID orderId, UpdateOrderStatusRequest request) {
        Order order = orderRepository.findById(orderId)
            .orElseThrow(() -> new RuntimeException("Order not found"));
        
        // Update status and delivery days
        order.setStatus(request.getStatus());
        order.setDeliveryDays(request.getDeliveryDays());
        
        // Recalculate delivery date
        LocalDateTime deliveryDate = deliveryDateService.calculateDeliveryDate(
            order.getOrderDate(), 
            order.getDeliveryDays()
        );
        order.setDeliveryDate(deliveryDate);
        
        return orderRepository.save(order);
    }
}
```

---

## 📱 Mobile App Integration

### Flutter/Dart Implementation

```dart
class DeliveryDateCalculator {
  static DateTime calculateDeliveryDate(DateTime orderDate, int deliveryDays) {
    if (deliveryDays < 0) deliveryDays = 7; // Default to 1 week
    return orderDate.add(Duration(days: deliveryDays));
  }
  
  static String formatDeliveryDate(DateTime deliveryDate) {
    return DateFormat('yyyy-MM-dd').format(deliveryDate);
  }
  
  static String getDeliveryLabel(int deliveryDays) {
    switch (deliveryDays) {
      case 0:
        return 'Today';
      case 3:
        return 'After 3 days';
      case 7:
        return 'After 1 week';
      case 14:
        return 'After 2 weeks';
      default:
        return 'After $deliveryDays days';
    }
  }
}

// Usage in Order Display
class OrderCard extends StatelessWidget {
  final OrderModel order;
  
  @override
  Widget build(BuildContext context) {
    final deliveryDate = DateTime.parse(order.deliveryDate);
    final deliveryLabel = DeliveryDateCalculator.getDeliveryLabel(order.deliveryDays);
    
    return Card(
      child: ListTile(
        title: Text('Order #${order.orderNumber}'),
        subtitle: Text('Delivery: $deliveryLabel'),
        trailing: Text(
          DeliveryDateCalculator.formatDeliveryDate(deliveryDate),
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
```

---

## 🌐 Admin Dashboard Integration

### JavaScript Implementation

```javascript
class DeliveryDateCalculator {
    static calculateDeliveryDate(orderDate, deliveryDays) {
        const date = new Date(orderDate);
        const days = deliveryDays || 7; // Default to 1 week
        date.setDate(date.getDate() + days);
        return date;
    }
    
    static formatDeliveryDate(date) {
        return date.toISOString().split('T')[0]; // YYYY-MM-DD format
    }
    
    static getDeliveryLabel(deliveryDays) {
        const options = {
            0: 'Today',
            3: 'After 3 days',
            7: 'After 1 week',
            14: 'After 2 weeks'
        };
        return options[deliveryDays] || `After ${deliveryDays} days`;
    }
}

// Usage in Order Management
function updateOrderDelivery(orderId, deliveryDays) {
    const orderData = {
        status: document.getElementById('orderStatus').value,
        deliveryDays: parseInt(deliveryDays),
        trackingNumber: document.getElementById('trackingNumber').value
    };
    
    fetchWithAuth(`/admin/orders/${orderId}/status`, {
        method: 'PUT',
        body: JSON.stringify(orderData)
    })
    .then(response => {
        // Refresh orders table
        loadOrders();
        showMessage('Order updated successfully', 'success');
    })
    .catch(error => {
        showMessage('Error updating order', 'error');
    });
}
```

---

## 🗄️ Database Schema Support

### Order Table Structure

```sql
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id),
    order_number VARCHAR(50) UNIQUE NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PROCESSING',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    delivery_date TIMESTAMP,                    -- Calculated field
    delivery_days INTEGER DEFAULT 7,           -- Admin selected
    tracking_number VARCHAR(100),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trigger to automatically calculate delivery date
CREATE OR REPLACE FUNCTION calculate_delivery_date_trigger()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.delivery_days IS NOT NULL THEN
        NEW.delivery_date = NEW.order_date + (NEW.delivery_days || ' days')::INTERVAL;
    END IF;
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER order_delivery_date_trigger
    BEFORE INSERT OR UPDATE ON orders
    FOR EACH ROW
    EXECUTE FUNCTION calculate_delivery_date_trigger();
```

---

## 🔄 API Integration

### Order Creation API

```json
// POST /api/orders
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

// Response
{
  "id": "550e8400-e29b-41d4-a716-446655440001",
  "orderNumber": "ORD20240115000001",
  "totalPrice": 120.00,
  "status": "PROCESSING",
  "orderDate": "2024-01-15T10:30:00",
  "deliveryDate": "2024-01-22T10:30:00",    // Calculated
  "deliveryDays": 7,                         // User selected
  "items": [...]
}
```

### Order Update API

```json
// PUT /api/admin/orders/{id}/status
{
  "status": "SHIPPED",
  "deliveryDays": 3,                          // Admin updated
  "trackingNumber": "TRACK123456789"
}

// Response
{
  "id": "550e8400-e29b-41d4-a716-446655440001",
  "orderDate": "2024-01-15T10:30:00",
  "deliveryDate": "2024-01-18T10:30:00",    // Recalculated
  "deliveryDays": 3,                          // Updated
  "status": "SHIPPED"
}
```

---

## 🎨 User Interface Examples

### Mobile App UI

```dart
// Order Status Screen
class OrderStatusScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order Status')),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order #${order.orderNumber}'),
                  Text('Status: ${order.status}'),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.local_shipping),
                      SizedBox(width: 8),
                      Text('Delivery: ${DeliveryDateCalculator.getDeliveryLabel(order.deliveryDays)}'),
                    ],
                  ),
                  Text(
                    'Expected: ${DeliveryDateCalculator.formatDeliveryDate(DateTime.parse(order.deliveryDate))}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
```

### Admin Dashboard UI

```html
<!-- Order Edit Modal -->
<div class="modal-content">
    <h3>Update Order Delivery</h3>
    <form id="orderEditForm">
        <div class="form-group">
            <label for="deliveryDays">Delivery Time</label>
            <select id="deliveryDays" onchange="handleDeliveryDaysChange()">
                <option value="0">Today</option>
                <option value="3">After 3 days</option>
                <option value="7">After 1 week</option>
                <option value="14">After 2 weeks</option>
                <option value="custom">Custom days</option>
            </select>
        </div>
        <div class="form-group" id="customDaysGroup" style="display: none;">
            <label for="customDays">Custom Days</label>
            <input type="number" id="customDays" min="0">
        </div>
        <div class="form-group">
            <label>Expected Delivery Date</label>
            <input type="text" id="expectedDeliveryDate" readonly>
        </div>
    </form>
</div>

<script>
function handleDeliveryDaysChange() {
    const select = document.getElementById('deliveryDays');
    const customGroup = document.getElementById('customDaysGroup');
    const expectedDate = document.getElementById('expectedDeliveryDate');
    
    if (select.value === 'custom') {
        customGroup.style.display = 'block';
    } else {
        customGroup.style.display = 'none';
        updateExpectedDeliveryDate(parseInt(select.value));
    }
}

function updateExpectedDeliveryDate(deliveryDays) {
    const orderDate = new Date(/* current order date */);
    const deliveryDate = DeliveryDateCalculator.calculateDeliveryDate(orderDate, deliveryDays);
    document.getElementById('expectedDeliveryDate').value = 
        DeliveryDateCalculator.formatDeliveryDate(deliveryDate);
}
</script>
```

---

## 🧪 Testing Logic

### Unit Tests (Java)

```java
@Test
public void testDeliveryDateCalculation() {
    // Given
    LocalDateTime orderDate = LocalDateTime.of(2024, 1, 15, 10, 30);
    Integer deliveryDays = 7;
    
    // When
    LocalDateTime result = deliveryDateService.calculateDeliveryDate(orderDate, deliveryDays);
    
    // Then
    LocalDateTime expected = LocalDateTime.of(2024, 1, 22, 10, 30);
    assertEquals(expected, result);
}

@Test
public void testTodayDelivery() {
    // Given
    LocalDateTime orderDate = LocalDateTime.of(2024, 1, 15, 10, 30);
    Integer deliveryDays = 0;
    
    // When
    LocalDateTime result = deliveryDateService.calculateDeliveryDate(orderDate, deliveryDays);
    
    // Then
    assertEquals(orderDate, result);
}
```

### Integration Tests (JavaScript)

```javascript
describe('Delivery Date Calculator', () => {
    test('should calculate delivery date correctly', () => {
        const orderDate = '2024-01-15T10:30:00';
        const deliveryDays = 7;
        const result = DeliveryDateCalculator.calculateDeliveryDate(orderDate, deliveryDays);
        const expected = '2024-01-22T10:30:00';
        expect(result.toISOString()).toBe(expected);
    });
    
    test('should handle same-day delivery', () => {
        const orderDate = '2024-01-15T10:30:00';
        const deliveryDays = 0;
        const result = DeliveryDateCalculator.calculateDeliveryDate(orderDate, deliveryDays);
        expect(result.getTime()).toBe(new Date(orderDate).getTime());
    });
});
```

---

## 📈 Performance Considerations

### Database Optimization
- **Index** on delivery_date for order queries
- **Trigger** for automatic calculation
- **View** for delivery date queries

### API Performance
- **Cache** delivery date calculations
- **Batch** updates for multiple orders
- **Async** processing for large datasets

### Frontend Performance
- **Client-side** calculation for immediate feedback
- **Server-side** validation for accuracy
- **Debounce** user input for custom days

---

## 🔮 Future Enhancements

### Business Days Only
```java
public LocalDateTime calculateBusinessDeliveryDate(LocalDateTime orderDate, Integer deliveryDays) {
    // Exclude weekends and holidays
    // Implementation for business day calculation
}
```

### Time-Based Delivery
```java
public LocalDateTime calculateTimeBasedDelivery(LocalDateTime orderDate, Integer deliveryDays, String deliveryTime) {
    // Consider specific delivery times (morning, afternoon, evening)
}
```

### Multiple Delivery Options
```java
public Map<String, LocalDateTime> calculateMultipleDeliveryOptions(LocalDateTime orderDate) {
    // Calculate standard, express, economy options
}
```

This delivery date calculation system ensures **accurate, flexible, and user-friendly** delivery scheduling for the e-commerce platform.
