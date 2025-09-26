import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/order.dart';
import '../models/product.dart';

class OrderService {
  static const String _ordersKey = 'orders';

  Future<List<Order>> loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_ordersKey);
    if (raw == null || raw.isEmpty) return [];
    final List<dynamic> data = json.decode(raw);
    return data.map<Order>((o) => _fromJson(o)).toList();
  }

  Future<void> saveOrders(List<Order> orders) async {
    final prefs = await SharedPreferences.getInstance();
    final data = orders.map((o) => _toJson(o)).toList();
    await prefs.setString(_ordersKey, json.encode(data));
  }

  Future<void> addOrder(Order order) async {
    final existing = await loadOrders();
    existing.insert(0, order);
    await saveOrders(existing);
  }

  Map<String, dynamic> _toJson(Order order) {
    return {
      'id': order.id,
      'items': order.items.map((ci) => {
            'product': {
              'id': ci.product.id,
              'name': ci.product.name,
              'description': ci.product.description,
              'price': ci.product.price,
              'image': ci.product.image,
              'category': ci.product.category,
              'rating': ci.product.rating,
              'inStock': ci.product.inStock,
            },
            'quantity': ci.quantity,
          }).toList(),
      'totalAmount': order.totalAmount,
      'status': order.status,
      'orderDate': order.orderDate.toIso8601String(),
      'deliveryAddress': order.deliveryAddress,
    };
  }

  Order _fromJson(Map<String, dynamic> jsonMap) {
    final items = (jsonMap['items'] as List<dynamic>).map((it) {
      final p = it['product'];
      final product = Product(
        id: p['id'],
        name: p['name'],
        description: p['description'],
        price: (p['price'] as num).toDouble(),
        image: p['image'],
        category: p['category'],
        rating: (p['rating'] as num).toDouble(),
        inStock: p['inStock'],
      );
      return CartItem(product: product, quantity: it['quantity']);
    }).toList();
    return Order(
      id: jsonMap['id'],
      items: items,
      totalAmount: (jsonMap['totalAmount'] as num).toDouble(),
      status: jsonMap['status'],
      orderDate: DateTime.parse(jsonMap['orderDate']),
      deliveryAddress: jsonMap['deliveryAddress'],
    );
  }
}


