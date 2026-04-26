import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'car_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final String? initialMake;
  const SearchScreen({super.key, this.initialMake});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  List<dynamic> _results = [];
  bool _loading = false;
  String _selectedFuel = 'any';
  String _selectedDrive = 'any';

  final List<String> fuels = ['any', 'gasoline', 'diesel', 'electric', 'hybrid'];
  final List<String> drives = ['any', 'fwd', 'rwd', 'awd', '4wd'];

  @override
  void initState() {
    super.initState();
    if (widget.initialMake != null) {
      _searchController.text = widget.initialMake!;
      _search();
    }
  }

  Future<void> _search() async {
    setState(() { _loading = true; });
    final make = _searchController.text.trim();
    if (make.isEmpty) {
      setState(() { _loading = false; _results = []; });
      return;
    }
    String url = 'https://api.api-ninjas.com/v1/cars?make=$make&limit=20';
    if (_selectedFuel != 'any') url += '&fuel_type=$_selectedFuel';
    if (_selectedDrive != 'any') url += '&drive=$_selectedDrive';

    final response = await http.get(Uri.parse(url),
        headers: {'X-Api-Key': '6BSUrG3itd3cI9EDpMLDCYT22oTs38rxwW5RsrZS'});

    if (response.statusCode == 200) {
      setState(() { _results = jsonDecode(response.body); });
    }
    setState(() { _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Search by make...',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(Icons.search, color: Colors.white38),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward, color: Color(0xFFE63946)),
                  onPressed: _search,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.white24),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFFE63946)),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedFuel,
                    dropdownColor: const Color(0xFF1A1A1A),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Fuel',
                      labelStyle: const TextStyle(color: Colors.white54),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.white24),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xFFE63946)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items: fuels.map((f) => DropdownMenuItem(value: f, child: Text(f))).toList(),
                    onChanged: (v) => setState(() => _selectedFuel = v!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedDrive,
                    dropdownColor: const Color(0xFF1A1A1A),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Drive',
                      labelStyle: const TextStyle(color: Colors.white54),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.white24),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xFFE63946)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items: drives.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                    onChanged: (v) => setState(() => _selectedDrive = v!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_loading)
              const Center(child: CircularProgressIndicator(color: Color(0xFFE63946)))
            else
              Expanded(
                child: _results.isEmpty
                    ? const Center(child: Text('Search for a car above',
                    style: TextStyle(color: Colors.white38)))
                    : ListView.builder(
                  itemCount: _results.length,
                  itemBuilder: (context, index) {
                    final car = _results[index];
                    return GestureDetector(
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => CarDetailScreen(car: car))),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.directions_car, color: Color(0xFFE63946), size: 40),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('${car['year']} ${car['make'].toString().toUpperCase()} ${car['model'].toString().toUpperCase()}',
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  Text('${car['drive']?.toString().toUpperCase() ?? 'N/A'} · ${car['fuel_type'] ?? 'N/A'}',
                                      style: const TextStyle(color: Colors.white54, fontSize: 12)),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: Colors.white38),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}