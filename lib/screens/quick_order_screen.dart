import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../services/mock_api.dart';
import '../models/product.dart';

class QuickOrderScreen extends StatefulWidget {
  final CartService cartService;
  QuickOrderScreen({required this.cartService});

  @override
  _QuickOrderScreenState createState() => _QuickOrderScreenState();
}

class _QuickOrderScreenState extends State<QuickOrderScreen> {
  List<Product> _frequent = [];
  final Set<int> _selected = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final products = await ApiService.getProducts();
    setState(() {
      _frequent = products.take(6).toList();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quick Order', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _frequent.length,
              itemBuilder: (context, index) {
                final p = _frequent[index];
                final selected = _selected.contains(p.id);
                return CheckboxListTile(
                  value: selected,
                  onChanged: (v) => setState(() {
                    if (v == true) _selected.add(p.id); else _selected.remove(p.id);
                  }),
                  title: Text(p.name),
                  subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
                );
              },
            ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: _selected.isEmpty ? null : _addSelected,
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF2E7D32)),
            child: Text('Add Selected to Cart', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }

  void _addSelected() {
    for (final id in _selected) {
      final p = _frequent.firstWhere((e) => e.id == id);
      widget.cartService.addItem(p);
    }
    Navigator.pop(context);
  }
}


