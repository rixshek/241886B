import 'package:flutter/material.dart';

class MyData {
  final IconData icon;
  final List<String> names;
  final List<String> locations;
  final List<String> avenues;
  final List<String> postalCodes;

  MyData({
    required this.icon,
    required this.names,
    required this.locations,
    required this.avenues,
    required this.postalCodes,
  });
}

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  final MyData appData = MyData(
    icon: Icons.medical_services_rounded,
    names: [
      'Healthway Medical (Bukit Merah)',
      'Healthway Medical (Tiong Bahru)',
      'Raffles Medical (Bugis)',
      'SingHealth Polyclinic (Outram)',
      'National University Hospital',
      'Mount Elizabeth Hospital',
      'Healthway Medical (Jurong East)',
      'Parkway Shenton (Tampines)',
      'Healthway Medical (Clementi)',
      'Khoo Teck Puat Hospital',
    ],
    locations: [
      '163 Bukit Merah Central',
      '18 Tiong Bahru Road',
      '1 North Bridge Road',
      '3 Second Hospital Avenue',
      '5 Lower Kent Ridge Road',
      '3 Mount Elizabeth',
      '134 Jurong Gateway Road',
      '1 Tampines Central 5',
      '451 Clementi Avenue 3',
      '90 Yishun Central',
    ],
    avenues: [
      '#01-3585',
      '#01-01',
      '#01-01',
      '',
      '',
      '',
      '#01-307',
      '#03-12',
      '#01-307',
      '',
    ],
    postalCodes: [
      'Singapore 150163',
      'Singapore 168724',
      'Singapore 179094',
      'Singapore 168937',
      'Singapore 119074',
      'Singapore 228510',
      'Singapore 600134',
      'Singapore 529508',
      'Singapore 120451',
      'Singapore 768828',
    ],
  );

  List<int> _filteredIndices = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredIndices = List.generate(appData.names.length, (index) => index);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterLocations(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredIndices =
            List.generate(appData.names.length, (index) => index);
      } else {
        _filteredIndices = [];
        for (int i = 0; i < appData.names.length; i++) {
          final name = appData.names[i].toLowerCase();
          final location = appData.locations[i].toLowerCase();
          final postal = appData.postalCodes[i].toLowerCase();
          final q = query.toLowerCase();

          if (name.contains(q) || location.contains(q) || postal.contains(q)) {
            _filteredIndices.add(i);
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        title: const Text(
          "Location Services",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[200],
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _filterLocations,
                decoration: InputDecoration(
                  hintText: "Search locations...",
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  suffixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _filteredIndices.length,
              itemBuilder: (context, index) {
                final int originalIndex = _filteredIndices[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Icon(
                          appData.icon,
                          color: Colors.blue,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appData.names[originalIndex],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              appData.locations[originalIndex],
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            if (appData.avenues[originalIndex].isNotEmpty)
                              Text(
                                appData.avenues[originalIndex],
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            const SizedBox(height: 4),
                            Text(
                              appData.postalCodes[originalIndex],
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.blue[400],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
