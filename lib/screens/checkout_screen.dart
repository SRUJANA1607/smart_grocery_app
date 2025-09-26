import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/cart_service.dart';
import '../services/address_service.dart';
import '../services/order_service.dart';
import '../models/order.dart';
import '../models/product.dart';

class CheckoutScreen extends StatefulWidget {
  final CartService cartService;
  final AddressService addressService;

  CheckoutScreen({required this.cartService, required this.addressService});

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedPayment = 0; // 0: COD, 1: Card (mock)
  bool _isPlacing = false;
  final OrderService _orderService = OrderService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildCartReview(),
          SizedBox(height: 16),
          _buildAddressSelection(),
          SizedBox(height: 16),
          _buildPaymentSection(),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: _isPlacing ? null : _placeOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF2E7D32),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: _isPlacing
                ? CircularProgressIndicator(color: Colors.white)
                : Text('Place Order', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  Widget _buildCartReview() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cart Review', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            Divider(),
            ...widget.cartService.items.map((ci) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('${ci.product.name} x${ci.quantity}', maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                      Text('\$${(ci.product.price * ci.quantity).toStringAsFixed(2)}'),
                    ],
                  ),
                )),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('\$${widget.cartService.totalAmount.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressSelection() {
    final selected = widget.addressService.selectedAddress;
    return Card(
      child: ListTile(
        leading: Icon(Icons.location_on, color: Color(0xFF2E7D32)),
        title: Text(selected?.title ?? 'Address'),
        subtitle: Text(selected?.fullAddress ?? ''),
        trailing: Icon(Icons.keyboard_arrow_down),
        onTap: _showAddressPicker,
      ),
    );
  }

  void _showAddressPicker() {
    final addresses = widget.addressService.addresses;
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView(
          children: addresses.map((a) {
            return RadioListTile<int>(
              value: a.id,
              groupValue: widget.addressService.selectedAddress?.id,
              onChanged: (val) {
                if (val != null) {
                  widget.addressService.selectAddress(val);
                  HapticFeedback.lightImpact();
                  Navigator.pop(context);
                  setState(() {});
                }
              },
              title: Text(a.title),
              subtitle: Text(a.fullAddress),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildPaymentSection() {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.payments_outlined, color: Color(0xFF2E7D32)),
            title: Text('Payment Method'),
          ),
          RadioListTile<int>(
            value: 0,
            groupValue: _selectedPayment,
            onChanged: (v) => setState(() => _selectedPayment = v ?? 0),
            title: Text('Cash on Delivery'),
          ),
          RadioListTile<int>(
            value: 1,
            groupValue: _selectedPayment,
            onChanged: (v) => setState(() => _selectedPayment = v ?? 1),
            title: Text('Credit/Debit Card (Mock)'),
          ),
        ],
      ),
    );
  }

  Future<void> _placeOrder() async {
    if (widget.cartService.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cart is empty')));
      return;
    }
    setState(() => _isPlacing = true);
    await Future.delayed(Duration(seconds: 1));

    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: List<CartItem>.from(widget.cartService.items.map((e) => CartItem(product: e.product, quantity: e.quantity))),
      totalAmount: widget.cartService.totalAmount,
      status: 'Confirmed',
      orderDate: DateTime.now(),
      deliveryAddress: widget.addressService.selectedAddress?.fullAddress ?? '',
    );
    await _orderService.addOrder(order);
    widget.cartService.clearCart();
    if (!mounted) return;
    setState(() => _isPlacing = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order placed successfully')));
    Navigator.pop(context);
  }
}


