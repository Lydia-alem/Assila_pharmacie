class OrderItem {
  final int productId;
  final String name;
  final int quantity;
  final double unitPrice;
  final String? imageUrl;

  OrderItem({
    required this.productId,
    required this.name,
    required this.quantity,
    required this.unitPrice,
    this.imageUrl,
  });

  double get lineTotal => unitPrice * quantity;

  factory OrderItem.fromJson(Map<String, dynamic> j) => OrderItem(
    productId: int.parse(j['product_id'].toString()),
    name: j['name'] ?? '',
    quantity: int.parse(j['quantity'].toString()),
    unitPrice: double.parse(j['unit_price'].toString()),
    imageUrl: j['image_url']?.toString(),
  );
}