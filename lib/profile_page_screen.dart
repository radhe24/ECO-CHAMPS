import 'package:flutter/material.dart';
import 'package:eco/edit_profile_screen.dart';
import 'package:eco/carbon_footprint_questionnaire_screen.dart';
import 'package:eco/smart_home_linking_screen.dart';

class ProfilePageScreen extends StatefulWidget {
  const ProfilePageScreen({super.key});

  @override
  State<ProfilePageScreen> createState() => _ProfilePageScreenState();
}

class _ProfilePageScreenState extends State<ProfilePageScreen> {
  String _name = "Vibrant User"; // Updated name
  String _email = "vibrant.user@example.com"; // Updated email
  List<String> _interests = ['Sustainable Living', 'Eco-Tech', 'Gardening']; // Updated interests
  int? _carbonFootprintScore;

  final List<Map<String, dynamic>> _allBadges = [
    {'name': 'Recycling Rookie', 'icon': Icons.recycling, 'earned': true, 'description': 'Recycled 10 items'},
    {'name': 'Commuter Champ', 'icon': Icons.directions_bike, 'earned': true, 'description': 'Commuted 50km green'},
    {'name': 'Energy Saver Lv.1', 'icon': Icons.lightbulb_outline, 'earned': true, 'description': 'Saved 100 kWh'},
    {'name': 'Waste Warrior', 'icon': Icons.delete_sweep_outlined, 'earned': false, 'description': 'Zero waste week'},
    {'name': 'Water Guardian', 'icon': Icons.water_drop_outlined, 'earned': true, 'description': 'Reduced water usage'},
  ];

  Future<void> _navigateToEditProfile(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          currentName: _name,
          currentEmail: _email,
          currentInterests: _interests,
        ),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _name = result['name'] as String? ?? _name;
        _email = result['email'] as String? ?? _email;
        _interests = result['interests'] as List<String>? ?? _interests;
      });
      ScaffoldMessenger.of(context)
        ..removeCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Profile updated!'), backgroundColor: Colors.teal));
    }
  }

  Future<void> _navigateToCarbonFootprintQuiz(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CarbonFootprintQuestionnaireScreen()),
    );

    if (result != null && result is int) {
      setState(() {
        _carbonFootprintScore = result;
      });
      ScaffoldMessenger.of(context)
        ..removeCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Carbon footprint score updated: $_carbonFootprintScore'), backgroundColor: Colors.teal));
    }
  }

  Future<void> _navigateToSmartHomeLinking(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SmartHomeLinkingScreen()),
    );
    // Potentially show a SnackBar or confirmation here if needed
  }

  Widget _buildBadgeWidget(Map<String, dynamic> badge) {
    final bool earned = badge['earned'] as bool? ?? false;
    final icon = badge['icon'] as IconData? ?? Icons.star_border;
    final name = badge['name'] as String? ?? 'Unnamed Badge';
    final description = badge['description'] as String? ?? 'No description';
    final String earnedStatus = earned ? ' (Earned)' : ' (Not Earned)';

    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$name: $description$earnedStatus'), backgroundColor: Colors.teal.withOpacity(0.9)),
        );
      },
      borderRadius: BorderRadius.circular(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28, // Slightly increased size
            backgroundColor: earned ? Colors.amber[600] : Colors.grey[300],
            child: Icon(
              icon,
              size: 28,
              color: earned ? Colors.white : Colors.grey[700],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.5, // Slightly adjusted
              color: earned ? Colors.black87 : Colors.grey[800],
              fontWeight: earned ? FontWeight.bold : FontWeight.normal,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
  
  Tuple2<String, TextStyle> _getFootprintDisplayData(BuildContext context) {
    if (_carbonFootprintScore == null) {
      return Tuple2(
        'Calculate your carbon footprint to see your impact!',
        TextStyle(color: Colors.teal[600], fontStyle: FontStyle.italic, fontSize: 15) // Updated color
      );
    }

    String category;
    Color categoryColor;
    String advice;

    if (_carbonFootprintScore! <= 7) {
      category = 'Low Footprint';
      categoryColor = Colors.green[600]!;
      advice = 'Great job! Keep up the sustainable habits.';
    } else if (_carbonFootprintScore! <= 12) {
      category = 'Medium Footprint';
      categoryColor = Colors.orange[600]!;
      advice = 'Good start! Explore more ways to reduce your impact.';
    } else if (_carbonFootprintScore! <= 16) {
      category = 'High Footprint';
      categoryColor = Colors.red[500]!;
      advice = 'There are opportunities to lower your footprint. Let\'s work on it!';
    } else {
      category = 'Very High Footprint';
      categoryColor = Colors.red[800]!;
      advice = 'Significant changes can make a big difference. Start with small steps!';
    }

    return Tuple2(
      'Your Score: $_carbonFootprintScore ($category)\n$advice',
      TextStyle(color: categoryColor, fontWeight: FontWeight.bold, fontSize: 15)
    );
  }

  @override
  Widget build(BuildContext context) {
    final footprintDisplayData = _getFootprintDisplayData(context);
    final footprintText = footprintDisplayData.item1;
    final footprintStyle = footprintDisplayData.item2;

    return Scaffold(
      backgroundColor: Colors.white, // Brighter background
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16.0, 40.0, 16.0, 16.0), // Added top padding for status bar
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            CircleAvatar(
              radius: 55, // Slightly larger avatar
              backgroundColor: Colors.teal[100], // Updated color
              child: Icon(Icons.eco, size: 65, color: Colors.teal[700]), // Changed icon & Updated color
            ),
            const SizedBox(height: 16),
            Text(
              _name,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.teal[800]), // Updated color
            ),
            const SizedBox(height: 4),
            Text(
              _email,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[700]), // Slightly darker grey
            ),
            const SizedBox(height: 24),
            Divider(color: Colors.teal[100], thickness: 1), // Updated color
            const SizedBox(height: 20),
            Card(
              elevation: 2,
              color: footprintStyle.color?.withOpacity(0.08) ?? Colors.teal[50], // Updated default color
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // More rounded
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Icon(Icons.eco_outlined, color: footprintStyle.color ?? Colors.teal[600], size: 32), // Changed icon back
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        footprintText,
                        style: Theme.of(context).textTheme.bodyMedium?.merge(footprintStyle),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.calculate_outlined, size: 20),
              label: Text(_carbonFootprintScore == null ? 'Carbon Footprint Quiz' : 'Retake Footprint Quiz'),
              onPressed: () => _navigateToCarbonFootprintQuiz(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.teal[700], // Updated color
                side: BorderSide(color: Colors.teal[600]!, width: 1.5), // Updated color & thicker border
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                minimumSize: const Size(220, 45)
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.home_work_outlined, size: 20),
              label: const Text('Link Smart Home Devices'),
              onPressed: () => _navigateToSmartHomeLinking(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.deepPurple[600], // Updated color
                side: BorderSide(color: Colors.deepPurple[500]!, width: 1.5), // Updated color & thicker border
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                minimumSize: const Size(220, 45)
              ),
            ),
            const SizedBox(height: 24),
            Divider(color: Colors.teal[100], thickness: 1), // Updated color
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Interests:',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.teal[700], fontWeight: FontWeight.w600), // Updated color
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: _interests.isEmpty
                  ? const Text('No interests added yet. Edit your profile to add some!')
                  : Wrap(
                      spacing: 10.0, // Increased spacing
                      runSpacing: 6.0,
                      children: _interests.map((interest) => Chip(
                                              label: Text(interest, style: TextStyle(color: Colors.teal[800], fontWeight: FontWeight.w500)), // Updated color
                                              backgroundColor: Colors.teal[50], // Updated color
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                            )).toList(),
                    ),
            ),
            const SizedBox(height: 28),
            Divider(color: Colors.teal[100], thickness: 1), // Updated color
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Badges & Achievements:',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.orange[700], fontWeight: FontWeight.w600), // Updated color
              ),
            ),
            const SizedBox(height: 16),
            _allBadges.isEmpty
                ? const Center(child: Text('No badges earned yet. Keep up the good work!', style: TextStyle(color: Colors.grey)))
                : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 16.0, // Increased spacing
                      mainAxisSpacing: 16.0, // Increased spacing
                      childAspectRatio: 0.78, // Adjusted for slightly larger badges
                    ),
                    itemCount: _allBadges.length,
                    itemBuilder: (context, index) {
                      return _buildBadgeWidget(_allBadges[index]);
                    },
                  ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit Profile'),
              onPressed: () {
                _navigateToEditProfile(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal[600], // Updated color
                foregroundColor: Colors.white, // For text and icon color
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))
              ),
            ),
            const SizedBox(height: 16), 
          ],
        ),
      ),
    );
  }
}

class Tuple2<T1, T2> {
  final T1 item1;
  final T2 item2;
  const Tuple2(this.item1, this.item2);
}
