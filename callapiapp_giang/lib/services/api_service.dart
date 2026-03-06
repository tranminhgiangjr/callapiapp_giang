import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products')).timeout(
        const Duration(seconds: 10),
      );

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        List<Product> products = body
            .map(
              (dynamic item) => Product.fromJson(item),
            )
            .toList();
        return products;
      } else {
        throw Exception('Lỗi máy chủ: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Không có kết nối internet. Vui lòng kiểm tra Wifi/4G của bạn.');
    } on http.ClientException {
      throw Exception('Lỗi kết nối mạng. Vui lòng thử lại sau.');
    } catch (e) {
      throw Exception('Đã có lỗi xảy ra: $e');
    }
  }
}
