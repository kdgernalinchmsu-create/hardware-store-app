import '../models/hardware_item.dart';

class HardwareService {
  static List<HardwareItem> getSampleHardwareItems() {
    return [
      const HardwareItem(
        id: '1',
        name: 'Hammer',
        description: 'Professional claw hammer for construction work',
        price: 25.99,
        category: 'Tools',
        imageUrl: 'https://via.placeholder.com/150',
      ),
      const HardwareItem(
        id: '2',
        name: 'Screwdriver Set',
        description: 'Complete set of Phillips and flathead screwdrivers',
        price: 19.99,
        category: 'Tools',
        imageUrl: 'https://via.placeholder.com/150',
      ),
      const HardwareItem(
        id: '3',
        name: 'Wood Screws',
        description: 'Pack of 100 wood screws, various sizes',
        price: 12.50,
        category: 'Fasteners',
        imageUrl: 'https://via.placeholder.com/150',
      ),
      const HardwareItem(
        id: '4',
        name: 'Paint Brush Set',
        description: 'Professional paint brushes for interior/exterior painting',
        price: 34.99,
        category: 'Painting',
        imageUrl: 'https://via.placeholder.com/150',
      ),
    ];
  }

  static Future<List<HardwareItem>> fetchHardwareItems() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    return getSampleHardwareItems();
  }
}
