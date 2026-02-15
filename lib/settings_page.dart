import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  final String? userId;

  const SettingsPage({super.key, this.userId});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final TextEditingController bloodTypeController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController allergiesController = TextEditingController();
  final TextEditingController medicationsController = TextEditingController();

  String selectedCondition = 'None';
  final List<String> conditions = [
    'None',
    'Diabetes',
    'Hypertension',
    'Asthma',
    'Others',
  ];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final id = widget.userId ?? 'guest';
    setState(() {
      bloodTypeController.text = prefs.getString('${id}_bloodType') ?? '';
      dobController.text = prefs.getString('${id}_dob') ?? '';
      heightController.text = prefs.getString('${id}_height') ?? '';
      weightController.text = prefs.getString('${id}_weight') ?? '';
      String savedCondition =
          prefs.getString('${id}_medicalCondition') ?? 'None';
      if (!conditions.contains(savedCondition)) {
        selectedCondition = 'None';
      } else {
        selectedCondition = savedCondition;
      }
      allergiesController.text = prefs.getString('${id}_allergies') ?? '';
      medicationsController.text = prefs.getString('${id}_medications') ?? '';
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final id = widget.userId ?? 'guest';
    await prefs.setString('${id}_bloodType', bloodTypeController.text);
    await prefs.setString('${id}_dob', dobController.text);
    await prefs.setString('${id}_height', heightController.text);
    await prefs.setString('${id}_weight', weightController.text);
    await prefs.setString('${id}_medicalCondition', selectedCondition);
    await prefs.setString('${id}_allergies', allergiesController.text);
    await prefs.setString('${id}_medications', medicationsController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.grey[200],
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFFE3F2FD),
              child: Icon(Icons.person, size: 40, color: Color(0xFF1976D2)),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  widget.userId ?? 'Guest User',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: bloodTypeController,
              decoration: InputDecoration(
                labelText: "Blood Type",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: dobController,
              decoration: InputDecoration(
                labelText: "Date of Birth",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: heightController,
                    decoration: InputDecoration(
                      labelText: "Height (cm)",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.grey[50],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: weightController,
                    decoration: InputDecoration(
                      labelText: "Weight (kg)",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.grey[50],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedCondition,
              decoration: InputDecoration(
                labelText: "Medical Condition",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              items: conditions.map((String condition) {
                return DropdownMenuItem<String>(
                  value: condition,
                  child: Text(condition),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedCondition = newValue!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: allergiesController,
              decoration: InputDecoration(
                labelText: "Allergies",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: medicationsController,
              decoration: InputDecoration(
                labelText: "Medications",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  await _saveSettings();
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Settings Saved')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Save Changes',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
