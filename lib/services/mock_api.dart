import '../models/product.dart';
import 'dart:math';

class ApiService {
  static List<Product> _products = [
    Product(
      id: 1,
      name: 'Fresh Bananas',
      description: 'Organic bananas, rich in potassium',
      price: 2.99,
      image: 'assets/images/banana.jpg',
      category: 'Fruits',
      rating: 4.5,
      inStock: true,
    ),
    Product(
      id: 2,
      name: 'Red Apples',
      description: 'Crispy red apples, perfect for snacking',
      price: 3.49,
      image: 'assets/images/apple.jpg',
      category: 'Fruits',
      rating: 4.7,
      inStock: true,
    ),
    Product(
      id: 3,
      name: 'Whole Milk',
      description: 'Fresh whole milk, 1 gallon',
      price: 4.29,
      image: 'assets/images/milk.jpg',
      category: 'Dairy',
      rating: 4.3,
      inStock: true,
    ),
    Product(
      id: 4,
      name: 'White Bread',
      description: 'Soft white bread loaf',
      price: 2.79,
      image: 'assets/images/bread.jpg',
      category: 'Bakery',
      rating: 4.1,
      inStock: true,
    ),
    Product(
      id: 5,
      name: 'Chicken Breast',
      description: 'Fresh boneless chicken breast',
      price: 8.99,
      image: 'assets/images/chicken.jpg',
      category: 'Meat',
      rating: 4.6,
      inStock: true,
    ),
    Product(
      id: 6,
      name: 'Broccoli',
      description: 'Fresh green broccoli',
      price: 3.29,
      image: 'assets/images/broccoli.jpg',
      category: 'Vegetables',
      rating: 4.4,
      inStock: true,
    ),
    Product(
      id: 7,
      name: 'Cheddar Cheese',
      description: 'Sharp cheddar cheese block',
      price: 5.49,
      image: 'assets/images/cheese.jpg',
      category: 'Dairy',
      rating: 4.8,
      inStock: false,
    ),
    Product(
      id: 8,
      name: 'Salmon Fillet',
      description: 'Fresh Atlantic salmon',
      price: 12.99,
      image: 'assets/images/salmon.jpg',
      category: 'Seafood',
      rating: 4.9,
      inStock: true,
    ),
  ];

  static Future<List<Product>> getProducts() async {
    // Simulate network delay
    await Future.delayed(Duration(seconds: 1, milliseconds: 500));
    return _products;
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    await Future.delayed(Duration(milliseconds: 300));
    return _products.where((product) => product.category == category).toList();
  }

  static Future<List<Product>> searchProducts(String query) async {
    await Future.delayed(Duration(milliseconds: 300));
    return _products
        .where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase()) ||
            product.description.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  static List<String> getCategories() {
    return _products.map((product) => product.category).toSet().toList();
  }

  // FAQ
  static Future<List<FAQItem>> getFAQ() async {
    // Simulate 1–2 second delay
    final delayMs = 1000 + Random().nextInt(1000);
    await Future.delayed(Duration(milliseconds: delayMs));

    // Return sample FAQs
    return [
      FAQItem(
        question: 'How do I track my order?',
        answer: 'Go to Profile > Order History to view real-time order updates.',
      ),
      FAQItem(
        question: 'What is the return policy?',
        answer: 'You can return most items within 7 days of delivery in original condition.',
      ),
      FAQItem(
        question: 'Do you offer same-day delivery?',
        answer: 'Yes, same-day delivery is available in select areas for eligible items.',
      ),
      FAQItem(
        question: 'How can I contact support?',
        answer: 'Use Help & Support in Profile or email support@example.com.',
      ),
    ];
  }

  // Alerts
  static Future<List<AlertItem>> getAlerts() async {
    // Simulate 1–2 second delay
    final delayMs = 1000 + Random().nextInt(1000);
    await Future.delayed(Duration(milliseconds: delayMs));

    final now = DateTime.now();
    return [
      AlertItem(
        title: 'Order Shipped',
        description: 'Your order #1234 has been shipped and is on its way!',
        timestamp: now.subtract(Duration(hours: 2)),
      ),
      AlertItem(
        title: 'Limited-Time Offer',
        description: 'Save 20% on dairy products today only.',
        timestamp: now.subtract(Duration(days: 1, hours: 3)),
      ),
      AlertItem(
        title: 'New Arrival',
        description: 'Freshly baked bread now in stock.',
        timestamp: now.subtract(Duration(days: 2, minutes: 25)),
      ),
    ];
  }

  // Chatbot
  static Future<String> getChatbotResponse(String message) async {
    // Simulate 1–2 second delay
    final delayMs = 1000 + Random().nextInt(1000);
    await Future.delayed(Duration(milliseconds: delayMs));

    final text = message.trim().toLowerCase();
    if (text.isEmpty) {
      return 'Hi there! Ask me about orders, delivery, returns, or products.';
    }
    if (text.contains('order')) {
      return 'You can track orders via Profile > Order History.';
    }
    if (text.contains('return')) {
      return 'Most items can be returned within 7 days of delivery.';
    }
    if (text.contains('delivery') || text.contains('ship')) {
      return 'Same-day delivery is available in select areas for eligible items.';
    }
    if (text.contains('hello') || text.contains('hi')) {
      return 'Hello! How can I help you today?';
    }
    return 'Thanks for your message! I\'m here to help with orders, delivery, returns, and products.';
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});
}

class AlertItem {
  final String title;
  final String description;
  final DateTime timestamp;

  AlertItem({required this.title, required this.description, required this.timestamp});
}
