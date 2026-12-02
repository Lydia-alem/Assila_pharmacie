import 'package:flutter_test/flutter_test.dart';
import 'package:pharmacie/models/product.dart';

void main() {
  test('round-trips a product image URL', () {
    final product = Product.fromJson({
      'id': 1,
      'name': 'Medicine',
      'description': 'Test item',
      'price': 2.5,
      'quantity': 4,
      'image_url': 'uploads/medicine.jpg',
    });

    expect(product.imageUrl, 'uploads/medicine.jpg');
    expect(product.toJson()['image_url'], 'uploads/medicine.jpg');
  });

  test('accepts products without an image URL', () {
    final product = Product.fromJson({
      'id': 2,
      'name': 'Medicine without photo',
      'description': '',
      'price': 1,
      'quantity': 0,
    });

    expect(product.imageUrl, isNull);
  });
}
