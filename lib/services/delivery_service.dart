import '../models/delivery_order.dart';
import '../models/hardware_item.dart';
import 'hardware_service.dart';

class DeliveryService {
  static Future<String> placeOrder({
    required String customerName,
    required String address,
    required List<HardwareItem> items,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));
    
    final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch}';
    return orderId;
  }

  static Future<List<DeliveryOrder>> getOrderHistory() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    return [
      DeliveryOrder(
        id: 'ORD001',
        customerName: 'John Doe',
        address: '123 Main St, City, State',
        items: HardwareService.getSampleHardwareItems().take(2).toList(),
        totalAmount: 45.98,
        orderDate: DateTime.now().subtract(const Duration(days: 2)),
        status: DeliveryStatus.delivered,
      ),
      DeliveryOrder(
        id: 'ORD002',
        customerName: 'Jane Smith',
        address: '456 Oak Ave, City, State',
        items: HardwareService.getSampleHardwareItems().skip(2).toList(),
        totalAmount: 47.49,
        orderDate: DateTime.now().subtract(const Duration(days: 1)),
        status: DeliveryStatus.shipped,
      ),
    ];
  }
}
