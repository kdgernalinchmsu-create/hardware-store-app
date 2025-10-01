import 'hardware_item.dart';

class DeliveryOrder {
  final String id;
  final String customerName;
  final String address;
  final List<HardwareItem> items;
  final double totalAmount;
  final DateTime orderDate;
  final DeliveryStatus status;

  const DeliveryOrder({
    required this.id,
    required this.customerName,
    required this.address,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    this.status = DeliveryStatus.pending,
  });
}

enum DeliveryStatus {
  pending,
  processing,
  shipped,
  delivered,
  cancelled,
}
