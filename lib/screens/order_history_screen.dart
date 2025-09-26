import 'package:flutter/material.dart';
import '../services/order_service.dart';
import '../models/order.dart';

class OrderHistoryScreen extends StatefulWidget {
  @override
  _OrderHistoryScreenState createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  final OrderService _orderService = OrderService();
  List<Order> _orders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final orders = await _orderService.loadOrders();
    setState(() {
      _orders = orders;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order History', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : _orders.isEmpty
              ? Center(child: Text('No orders yet'))
              : ListView.separated(
                  itemCount: _orders.length,
                  separatorBuilder: (_, __) => Divider(height: 0),
                  itemBuilder: (context, index) {
                    final o = _orders[index];
                    return ListTile(
                      title: Text('Order #${o.id} - ${o.status}'),
                      subtitle: Text('${o.items.length} items • ${o.orderDate}'),
                      trailing: Text('\$${o.totalAmount.toStringAsFixed(2)}'),
                    );
                  },
                ),
    );
  }
}


