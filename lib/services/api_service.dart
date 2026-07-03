import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_item.dart';

class ApiService {

  final String url =
      'http://localhost:3000/products';

  Future<List<ProductItem>> fetchProducts() async {

    final response =
    await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final List data =
      jsonDecode(response.body);

      return data
          .map((e) => ProductItem.fromJson(e))
          .toList();

    } else {
      throw Exception('Gagal memuat data');
    }
  }
}