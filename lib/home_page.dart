import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'settings_page.dart';
import 'about_page.dart';
import 'location_page.dart';
import 'doctor_details_page.dart';
import 'health_tips_page.dart';

class HomePage extends StatefulWidget {
  final String userId;

  const HomePage({super.key, required this.userId});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String bloodType = '';
  String dob = '';
  String height = '';
  String weight = '';
  String medicalCondition = '';
  String allergies = '';
  String medications = '';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final id = widget.userId;
    setState(() {
      bloodType = prefs.getString('${id}_bloodType') ?? '';
      dob = prefs.getString('${id}_dob') ?? '';
      height = prefs.getString('${id}_height') ?? '';
      weight = prefs.getString('${id}_weight') ?? '';
      medicalCondition = prefs.getString('${id}_medicalCondition') ?? '';
      allergies = prefs.getString('${id}_allergies') ?? '';
      medications = prefs.getString('${id}_medications') ?? '';
    });
  }

  List<Map<String, String>> _getSuggestions() {
    final List<Map<String, String>> suggestions = [];

    if (medicalCondition.isNotEmpty) {
      final condition = medicalCondition.toLowerCase();
      if (condition.contains('diabetes')) {
        suggestions.add({
          'icon': 'medical',
          'title': 'Diabetes Management',
          'subtitle':
              'Monitor your blood sugar levels regularly and maintain a balanced diet low in refined sugars.',
          'details': 'Managing diabetes effectively requires a combination of monitoring, healthy eating, and physical activity. \n\n'
              '1. Monitor Blood Sugar: Check your levels as recommended by your doctor.\n'
              '2. Healthy Eating: Focus on whole grains, leafy greens, and lean proteins. Limit sugary drinks and processed snacks.\n'
              '3. Regular Exercise: Aim for at least 150 minutes of moderate-intensity aerobic activity per week.\n'
              '4. Medication Adherence: Take any prescribed medications or insulin exactly as directed.\n'
              '5. Foot Care: Check your feet daily for any cuts or sores, as diabetes can affect healing.'
        });
      } else if (condition.contains('hypertension') ||
          condition.contains('high blood pressure')) {
        suggestions.add({
          'icon': 'medical',
          'title': 'Blood Pressure Care',
          'subtitle':
              'Reduce sodium intake, exercise regularly, and monitor your blood pressure daily.',
          'details': 'Hypertension can often be managed with lifestyle changes and medication. \n\n'
              '1. DASH Diet: Follow the Dietary Approaches to Stop Hypertension (DASH) diet, which emphasizes fruits, vegetables, and low-fat dairy.\n'
              '2. Reduce Salt: Aim for less than 2,300 mg of sodium per day (about one teaspoon of salt).\n'
              '3. Exercise: Regular physical activity can help lower your blood pressure and manage your weight.\n'
              '4. Limit Alcohol: Reducing alcohol consumption can help lower blood pressure.\n'
              '5. Stress Management: Practice relaxation techniques like deep breathing or yoga.'
        });
      } else if (condition.contains('asthma')) {
        suggestions.add({
          'icon': 'medical',
          'title': 'Asthma Care',
          'subtitle':
              'Always carry your inhaler and avoid known triggers like dust and smoke.',
          'details': 'Living with asthma involves recognizing triggers and having a clear action plan. \n\n'
              '1. Know Your Triggers: Common triggers include pollen, dust mites, pet dander, and cold air.\n'
              '2. Adherence: Use your preventer inhaler as prescribed, even when you feel well.\n'
              '3. Action Plan: Work with your doctor to create an asthma action plan so you know what to do when symptoms worsen.\n'
              '4. Inhaler Technique: Ensure you are using your inhaler correctly. Ask your pharmacist to check your technique.\n'
              '5. Stay Active: Most people with asthma can exercise safely. Talk to your doctor about managing asthma during sports.'
        });
      } else {
        suggestions.add({
          'icon': 'medical',
          'title': 'Condition: $medicalCondition',
          'subtitle':
              'Schedule regular checkups with your doctor to manage your condition.',
          'details': 'Managing any chronic condition requires ongoing communication with your healthcare team. \n\n'
              '1. Regular Appointments: Don\'t skip scheduled checkups.\n'
              '2. Prepare Questions: Write down any concerns or symptoms you have between visits.\n'
              '3. Medication Logs: Keep a list of all medications and supplements you take.\n'
              '4. Symptom Tracking: Note when your symptoms flare up to help identify patterns.\n'
              '5. Support Systems: Don\'t hesitate to reach out to family, friends, or support groups for better mental well-being.'
        });
      }
    }

    if (height.isNotEmpty && weight.isNotEmpty) {
      try {
        final h = double.parse(height) / 100;
        final w = double.parse(weight);
        final bmiValue = w / (h * h);
        final bmi = bmiValue.toStringAsFixed(1);

        if (bmiValue < 18.5) {
          suggestions.add({
            'icon': 'fitness',
            'title': 'Your BMI: $bmi (Underweight)',
            'subtitle':
                'Consider a nutrient-rich diet with more protein and healthy fats to reach a healthy weight.',
            'details': 'Being underweight can affect your energy levels and immune system. \n\n'
                '1. Nutrient Density: Focus on foods rich in vitamins, minerals, and calories.\n'
                '2. More Protein: Include lean meats, eggs, beans, and nuts to help build muscle.\n'
                '3. Healthy Fats: Avocado, olive oil, and nuts are great ways to add healthy calories.\n'
                '4. Frequent Meals: Try eating 5 or 6 smaller meals throughout the day instead of 3 large ones.\n'
                '5. Strength Training: Exercise can help you build muscle and stimulate your appetite.'
          });
        } else if (bmiValue < 25) {
          suggestions.add({
            'icon': 'fitness',
            'title': 'Your BMI: $bmi (Normal)',
            'subtitle':
                'Great job! Maintain your healthy weight with regular exercise and a balanced diet.',
            'details': 'Maintaining a healthy weight is key to long-term health and preventing chronic diseases. \n\n'
                '1. Balance: Keep a balance between the calories you consume and the calories you burn.\n'
                '2. Variety: Eat a wide range of different foods to ensure you get all necessary nutrients.\n'
                '3. Hydration: Drink plenty of water throughout the day.\n'
                '4. Sleep: Quality sleep is essential for weight maintenance and overall health.\n'
                '5. Consistency: Stick to healthy habits even on weekends or busy days.'
          });
        } else if (bmiValue < 30) {
          suggestions.add({
            'icon': 'fitness',
            'title': 'Your BMI: $bmi (Overweight)',
            'subtitle':
                'Try to include 30 minutes of physical activity daily and reduce processed food intake.',
            'details': 'Small, sustainable changes can lead to significant improvements in your health. \n\n'
                '1. Portion Control: Be mindful of serving sizes, especially for calorie-dense foods.\n'
                '2. Move More: Aim for at least 30 minutes of moderate activity most days of the week.\n'
                '3. Less Sugar: Reduce your intake of sugary drinks, candies, and refined carbohydrates.\n'
                '4. Fiber-Rich Foods: Whole grains, fruits, and vegetables can help you feel full longer.\n'
                '5. Track Progress: Keep a food or exercise diary to stay motivated and aware of your habits.'
          });
        } else {
          suggestions.add({
            'icon': 'fitness',
            'title': 'Your BMI: $bmi (Obese)',
            'subtitle':
                'Consult a healthcare professional for a personalised weight management plan.',
            'details': 'Managing obesity is important for reducing the risk of conditions like diabetes and heart disease. \n\n'
                '1. Professional Guidance: Consult a doctor or registered dietitian for a safe and effective plan.\n'
                '2. Gradual Change: Focus on losing weight slowly and steadily for long-term success.\n'
                '3. Holistic Approach: Address diet, physical activity, sleep, and emotional health.\n'
                '4. Support: Consider joining a weight-loss group or working with a coach.\n'
                '5. Small Wins: Celebrate small milestones in your health journey to stay encouraged.'
          });
        }
      } catch (_) {}
    }

    return suggestions;
  }

  IconData _getIcon(String type) {
    switch (type) {
      case 'medical':
        return Icons.local_hospital_rounded;
      case 'fitness':
        return Icons.fitness_center_rounded;
      default:
        return Icons.info_outline_rounded;
    }
  }

  Color _getColor(String type) {
    switch (type) {
      case 'medical':
        return Colors.red;
      case 'fitness':
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPaintSizeEnabled = false;
    final suggestions = _getSuggestions();
    return Scaffold(
      backgroundColor: Colors.blue[100],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userId,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Logout",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Quick Actions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.purple.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.location_pin,
                                  color: Colors.purple, size: 30),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LocationPage(),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text("Locations",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Suggested for You",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DoctorDetailsPage(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: Colors.blue, size: 28),
                      ),
                      const SizedBox(width: 15),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Dr. Sarah Smith",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "General Checkup",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.arrow_forward_ios_rounded,
                          color: Colors.grey, size: 20),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HealthTipsPage(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.orange[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.healing_rounded,
                            color: Colors.orange, size: 28),
                      ),
                      const SizedBox(width: 15),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Health Tips",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Stay healthy daily",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.arrow_forward_ios_rounded,
                          color: Colors.grey, size: 20),
                    ],
                  ),
                ),
              ),
              if (suggestions.isNotEmpty) ...[
                const SizedBox(height: 25),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Suggested Information",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...suggestions.map((s) => Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SuggestionDetailPage(
                                title: s['title']!,
                                subtitle: s['subtitle']!,
                                details: s['details']!,
                                icon: _getIcon(s['icon']!),
                                color: _getColor(s['icon']!),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: _getColor(s['icon']!).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(_getIcon(s['icon']!),
                                    color: _getColor(s['icon']!), size: 28),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s['title']!,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      s['subtitle']!,
                                      style: const TextStyle(
                                          color: Colors.grey, fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(Icons.arrow_forward_ios_rounded,
                                  color: Colors.grey.withOpacity(0.5),
                                  size: 16),
                            ],
                          ),
                        ),
                      ),
                    )),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: IconButton(
                icon: const Icon(Icons.info_outline_rounded),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AboutUsPage(),
                    ),
                  );
                }),
            label: "About Us",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SettingsPage(userId: widget.userId),
                    ),
                  ).then((_) => _loadSettings());
                }),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}

class SuggestionDetailPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String details;
  final IconData icon;
  final Color color;

  const SuggestionDetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.details,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 60),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "Recommendation",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.black54,
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              "Detailed Information",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              details,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 40),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Got it",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
