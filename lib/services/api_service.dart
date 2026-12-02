import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/order.dart';
import '../models/user.dart';

class ApiService {
  // Use 10.0.2.2 for Android emulator
  static const String baseUrl = 'http://localhost/pharma_api';

  // -------- Auth --------
  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> register(
      String name, String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/register.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  // -------- Products --------
  static Future<List<Product>> fetchProducts() async {
    final res = await http.get(Uri.parse('$baseUrl/products.php'));
    if (res.statusCode != 200) throw Exception('Failed to load products');
    final List data = jsonDecode(res.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }

  static String productImageUrl(String imagePath) {
    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return imagePath;
    }
    return '$baseUrl/image.php?file=${Uri.encodeComponent(imagePath)}';
  }

  static Future<String> uploadProductImage(
      String filename, List<int> bytes) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/upload.php'),
    )..files.add(http.MultipartFile.fromBytes(
        'image',
        bytes,
        filename: filename,
      ));

    final response = await http.Response.fromStream(await request.send());
    _throwIfUnsuccessful(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final imageUrl = data['image_url']?.toString();
    if (imageUrl == null || imageUrl.isEmpty) {
      throw const FormatException('Image upload response has no image_url');
    }
    return imageUrl;
  }

  static Future<void> addProduct(Product p) async {
    final res = await http.post(
      Uri.parse('$baseUrl/products.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(p.toJson()),
    );
    _throwIfUnsuccessful(res);
  }

  static Future<void> updateProduct(Product p) async {
    final res = await http.put(
      Uri.parse('$baseUrl/product.php?id=${p.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(p.toJson()),
    );
    _throwIfUnsuccessful(res);
  }

  static Future<void> deleteProduct(int id) async {
    await http.delete(Uri.parse('$baseUrl/product.php?id=$id'));
  }

  static void _throwIfUnsuccessful(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final data = jsonDecode(response.body);
      final message = data is Map ? data['error']?.toString() : null;
      throw Exception(
        message ?? 'API request failed (${response.statusCode})',
      );
    }
  }
  // -------- Orders --------
  static Future<Map<String, dynamic>> createOrder(
      int userId, List<Map<String, dynamic>> items) async {
    final res = await http.post(
      Uri.parse('$baseUrl/orders.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'user_id': userId, 'items': items}),
    );
    return jsonDecode(res.body);
  }

  static Future<List<Order>> fetchMyOrders(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/orders.php?user_id=$userId'));
    if (res.statusCode != 200) throw Exception('Failed to load orders');
    final List data = jsonDecode(res.body);
    return data.map((e) => Order.fromJson(e)).toList();
  }

  static Future<Order> fetchOrderDetails(int orderId) async {
    final res = await http.get(Uri.parse('$baseUrl/order.php?id=$orderId'));
    if (res.statusCode != 200) throw Exception('Failed to load order details');
    return Order.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
  static Future<Map<String, dynamic>> updateProfile(
      int userId, Map<String, dynamic> data) async {
    final res = await http.put(
      Uri.parse('$baseUrl/user.php?id=$userId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    return jsonDecode(res.body);
  }

  static Future<User?> fetchUser(int userId, String token) async {
    final res = await http.get(Uri.parse('$baseUrl/user.php?id=$userId'));
    if (res.statusCode != 200) return null;
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return User.fromJson(data, token);
  }
}
