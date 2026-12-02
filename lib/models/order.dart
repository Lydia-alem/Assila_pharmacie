import 'order_item.dart';

class Order {
  final int id;
  final int userId;
  final double totalPrice;
  final DateTime createdAt;
  final String status;
  final List<OrderItem> items;  // empty when listing (loaded only in details)

  Order({
    required this.id,
    required this.userId,
    required this.totalPrice,
    required this.createdAt,
    required this.status,
    this.items = const [],
  });

  factory Order.fromJson(Map<String, dynamic> j) => Order(
    id: int.parse(j['id'].toString()),
    userId: int.parse(j['user_id'].toString()),
    totalPrice: double.parse(j['total_price'].toString()),
    createdAt: DateTime.parse(j['created_at'].toString()),
    status: j['status'] ?? 'pending',
    items: (j['items'] as List?)
        ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
        .toList() ??
        const [],
  );
}