class Product {
  final int? id;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final String? imageUrl;

  Product({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'],
        name: j['name'],
        description: j['description'] ?? '',
        price: double.parse(j['price'].toString()),
        quantity: int.parse(j['quantity'].toString()),
        imageUrl: j['image_url']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'price': price,
        'quantity': quantity,
        'image_url': imageUrl,
      };
}
