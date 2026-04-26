import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CarDetailScreen extends StatefulWidget {
  final Map<String, dynamic> car;
  const CarDetailScreen({super.key, required this.car});

  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  bool _saved = false;

  String get _imageUrl {
    final make = widget.car['make'] ?? '';
    final model = widget.car['model'] ?? '';
    final year = widget.car['year'] ?? '';
    return 'https://cdn.imagin.studio/getimage?customer=img&make=$make&modelFamily=$model&modelYear=$year&angle=side';
  }

  Future<void> _toggleFavourite() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final carId = '${widget.car['make']}_${widget.car['model']}_${widget.car['year']}';
    final ref = FirebaseFirestore.instance
        .collection('users').doc(user.uid)
        .collection('favourites').doc(carId);

    if (_saved) {
      await ref.delete();
    } else {
      await ref.set({
        'make': widget.car['make'],
        'model': widget.car['model'],
        'year': widget.car['year'],
        'fuel_type': widget.car['fuel_type'],
        'drive': widget.car['drive'],
        'savedAt': FieldValue.serverTimestamp(),
      });
    }
    setState(() => _saved = !_saved);
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 14)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D0D),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text('${car['make']?.toString().toUpperCase()} ${car['model']?.toString().toUpperCase()}',
            style: const TextStyle(color: Colors.white, fontSize: 16)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: _imageUrl,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                height: 220,
                color: const Color(0xFF1A1A1A),
                child: const Center(child: CircularProgressIndicator(color: Color(0xFFE63946))),
              ),
              errorWidget: (_, __, ___) => Container(
                height: 220,
                color: const Color(0xFF1A1A1A),
                child: const Center(child: Icon(Icons.directions_car, color: Colors.white24, size: 80)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${car['year']} ${car['make']?.toString().toUpperCase()}',
                      style: const TextStyle(color: Colors.white54, fontSize: 14)),
                  Text(car['model']?.toString().toUpperCase() ?? '',
                      style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  Text(car['class'] ?? '',
                      style: const TextStyle(color: Color(0xFFE63946), fontSize: 14)),
                  const SizedBox(height: 20),
                  const Divider(color: Colors.white12),
                  _buildSpecRow('Engine', '${car['displacement']}L ${car['cylinders'] != null ? 'V${car['cylinders']}' : ''}'),
                  _buildSpecRow('Drivetrain', car['drive']?.toString().toUpperCase() ?? 'N/A'),
                  _buildSpecRow('Transmission', car['transmission'] == 'a' ? 'Automatic' : 'Manual'),
                  _buildSpecRow('Fuel Type', car['fuel_type'] ?? 'N/A'),
                  _buildSpecRow('City MPG', '${car['city_mpg'] ?? 'N/A'}'),
                  _buildSpecRow('Highway MPG', '${car['highway_mpg'] ?? 'N/A'}'),
                  _buildSpecRow('Combined MPG', '${car['combination_mpg'] ?? 'N/A'}'),
                  const Divider(color: Colors.white12),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _toggleFavourite,
                      icon: Icon(_saved ? Icons.favorite : Icons.favorite_border),
                      label: Text(_saved ? 'Saved!' : 'Save to Favourites'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _saved ? Colors.white12 : const Color(0xFFE63946),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}