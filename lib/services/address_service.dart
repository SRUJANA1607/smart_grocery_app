import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/user.dart' as user_models;

class AddressService extends ChangeNotifier {
  List<Address> _addresses = [
    Address(
      id: 1,
      title: 'Home',
      fullAddress: '123 Main Street, Chennai, Tamil Nadu 600001',
      type: 'Home',
      isSelected: true,
    ),
    Address(
      id: 2,
      title: 'Office',
      fullAddress: '456 IT Park, OMR, Chennai, Tamil Nadu 600096',
      type: 'Office',
    ),
  ];

  List<Address> get addresses => _addresses;
  
  Address? get selectedAddress => _addresses.firstWhere(
    (addr) => addr.isSelected,
    orElse: () => _addresses.isNotEmpty ? _addresses.first : Address(
      id: 0,
      title: 'Default',
      fullAddress: 'Please add an address',
      type: 'Default',
    ),
  );

  void addAddress(Address address) {
    _addresses.add(address);
    notifyListeners();
  }

  void selectAddress(int addressId) {
    for (var addr in _addresses) {
      addr.isSelected = addr.id == addressId;
    }
    user_models.UserSession.setSelectedAddress(selectedAddress?.fullAddress ?? '');
    notifyListeners();
  }

  void removeAddress(int addressId) {
    _addresses.removeWhere((addr) => addr.id == addressId);
    if (_addresses.isNotEmpty && selectedAddress?.id == addressId) {
      _addresses.first.isSelected = true;
    }
    notifyListeners();
  }
}
