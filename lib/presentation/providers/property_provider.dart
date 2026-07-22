import 'package:flutter/material.dart';
import '../../data/models/property_model.dart';

class PropertyProvider extends ChangeNotifier {
  List<PropertyModel> _properties = [];
  bool _isLoading = false;

  List<PropertyModel> get properties => _properties;
  bool get isLoading => _isLoading;

  Future<void> fetchProperties() async {
    _isLoading = true;
    notifyListeners();

    // Mocking an API Network Request Delay
    await Future.delayed(const Duration(seconds: 2));

    _properties = [
      PropertyModel(
        id: '1',
        title: '5 Marla Modern House',
        location: 'DHA Phase 2, Islamabad',
        priceInPKR: 32000000,
        bedrooms: 4,
        bathrooms: 5,
        imageUrl: 'https://images.unsplash.com/photo-1580587771525-7819dd369ed9?q=80&w=600',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        title: '1 Kanal Luxury Villa',
        location: 'Sector F-7/2, Islamabad',
        priceInPKR: 145000000,
        bedrooms: 6,
        bathrooms: 7,
        imageUrl: 'https://images.unsplash.com/photo-1613977257363-b901655b3ea9?q=80&w=600',
        isFeatured: true,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }
}