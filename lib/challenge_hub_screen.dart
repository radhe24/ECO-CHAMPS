import 'package:flutter/material.dart';
import 'package:eco/challenge_details_screen.dart';

class ChallengeHubScreen extends StatefulWidget {
  const ChallengeHubScreen({super.key});

  @override
  State<ChallengeHubScreen> createState() => _ChallengeHubScreenState();
}

class _ChallengeHubScreenState extends State<ChallengeHubScreen> {
  final List<Map<String, dynamic>> _allChallenges = [
    {
      'title': 'No-AC Weekend',
      'category': 'Sprint',
      'description': 'Go the entire weekend without using your Air Conditioner.',
      'points': '100'
    },
    {
      'title': 'Bike to Work Week',
      'category': 'Sprint',
      'description': 'Commute to work by bike every day for a week.',
      'points': '150'
    },
    {
      'title': 'Quarterly Kilowatt Reduction',
      'category': 'Marathon',
      'description': 'Reduce your home electricity consumption by 10% this quarter.',
      'points': '500'
    },
    {
      'title': 'Community Cleanup Drive',
      'category': 'Collaborative',
      'description': 'Join your local community in cleaning up a park or public space.',
      'points': '200'
    },
    {
      'title': 'Recycling Rumble',
      'category': 'Head-to-Head',
      'description': 'Which team can recycle the most kilograms this week?',
      'team1_name': 'Eco Eagles',
      'team1_score': 125,
      'team1_avatar': '🦅',
      'team2_name': 'Green Giants',
      'team2_score': 110,
      'team2_avatar': '🌳',
      'points': '300'
    },
    {
      'title': 'Green Commute Clash',
      'category': 'Head-to-Head',
      'description': 'Most eco-friendly commute kilometers logged in a month.',
      'team1_name': 'Carbon Crushers',
      'team1_score': 350, 
      'team1_avatar': '🚴',
      'team2_name': 'Transit Titans',
      'team2_score': 320, 
      'team2_avatar': '🚌',
      'points': '400'
    },
  ];

  Map<String, List<Map<String, dynamic>>> _groupedChallenges = {};

  // Category Styles
  final Map<String, Color> _categoryColors = {
    'Sprint': Colors.teal.shade400,
    'Marathon': Colors.deepOrange.shade400,
    'Collaborative': Colors.indigo.shade400,
    'Head-to-Head': Colors.red.shade600, 
  };

  final Map<String, Color> _categoryTitleTextColors = {
    'Sprint': Colors.teal.shade700,
    'Marathon': Colors.deepOrange.shade700,
    'Collaborative': Colors.indigo.shade700,
    'Head-to-Head': Colors.red.shade700,
  };

  final Map<String, IconData> _categoryIcons = {
    'Sprint': Icons.rocket_launch_outlined,
    'Marathon': Icons.flag_outlined,
    'Collaborative': Icons.groups_2_outlined,
    'Head-to-Head': Icons.local_fire_department_outlined,
  };

  @override
  void initState() {
    super.initState();
    _groupChallenges();
  }

  void _groupChallenges() {
    _groupedChallenges = {};
    for (var challenge in _allChallenges) {
      final category = challenge['category']! as String;
      if (_groupedChallenges[category] == null) {
        _groupedChallenges[category] = [];
      }
      _groupedChallenges[category]!.add(challenge);
    }
  }

  Widget _buildStandardChallengeCard(Map<String, dynamic> challenge) {
    final category = challenge['category']! as String;
    final Color cardColor = _categoryColors[category] ?? Colors.grey.shade300;
    final IconData cardIcon = _categoryIcons[category] ?? Icons.help_outline;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: InkWell(
        onTap: () {
          final Map<String, String> challengeDetails = challenge.map((key, value) => MapEntry(key, value.toString()));
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChallengeDetailsScreen(challenge: challengeDetails),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12.0),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            gradient: LinearGradient(
              colors: [cardColor.withOpacity(0.1), cardColor.withOpacity(0.05)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: cardColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Icon(cardIcon, size: 30, color: cardColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge['title']! as String, 
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)
                    ),
                    const SizedBox(height: 4),
                    Text(
                      challenge['description']! as String, 
                      maxLines: 2, 
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    challenge['points']! as String,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: cardColor),
                  ),
                  Text('pts', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cardColor.withOpacity(0.8))),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeadToHeadChallengeCard(Map<String, dynamic> challenge) {
    double team1Progress = (challenge['team1_score'] as int).toDouble();
    double team2Progress = (challenge['team2_score'] as int).toDouble();
    double maxScore = (team1Progress > team2Progress ? team1Progress : team2Progress) + 50;
    final Color categoryColor = _categoryColors['Head-to-Head'] ?? Colors.red.shade400;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: InkWell(
        onTap: () {
           final Map<String, String> challengeDetails = challenge.map((key, value) => MapEntry(key, value.toString()));
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChallengeDetailsScreen(challenge: challengeDetails),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(_categoryIcons['Head-to-Head']!, color: categoryColor, size: 28),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(challenge['title']! as String, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: categoryColor)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(challenge['description']! as String, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTeamDisplay(challenge['team1_name'] as String, challenge['team1_score'] as int, challenge['team1_avatar'] as String, team1Progress / maxScore, Colors.blue),
                  Padding(
                    padding: const EdgeInsets.only(top: 30.0),
                    child: Text("VS", style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: categoryColor, fontWeight: FontWeight.bold)),
                  ),
                  _buildTeamDisplay(challenge['team2_name'] as String, challenge['team2_score'] as int, challenge['team2_avatar'] as String, team2Progress / maxScore, Colors.orange),
                ],
              ),
              const SizedBox(height: 16),
              Center(
                child: Chip(
                  label: Text('Winner: ${challenge['points']!} pts', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), // Corrected typo
                  backgroundColor: categoryColor,
                  avatar: const Icon(Icons.emoji_events, color: Colors.white, size: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Changed teamColor parameter to teamBaseColor (MaterialColor)
  Widget _buildTeamDisplay(String name, int score, String avatar, double progress, MaterialColor teamBaseColor) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: teamBaseColor.shade300.withOpacity(0.25), // Adjusted opacity slightly
            child: Text(avatar, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(height: 8),
          Text(name, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text('$score pts', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: teamBaseColor.shade700, fontWeight: FontWeight.bold)), // Used shade700 for text
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(teamBaseColor.shade300), // Used shade300 for progress bar
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = _groupedChallenges.keys.toList();
    categories.sort((a, b) {
      if (a == 'Head-to-Head') return 1;
      if (b == 'Head-to-Head') return -1;
      return a.compareTo(b);
    });

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {
          final category = categories[index];
          final challengesInCategory = _groupedChallenges[category]!;
          final Color categoryColor = _categoryColors[category] ?? Colors.grey.shade400;
          final Color categoryTitleColor = _categoryTitleTextColors[category] ?? Colors.grey.shade700;
          final IconData categoryIcon = _categoryIcons[category] ?? Icons.help_outline;

          return Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              leading: CircleAvatar(
                backgroundColor: categoryColor.withOpacity(0.15),
                child: Icon(categoryIcon, color: categoryColor, size: 28),
              ),
              title: Text(
                '$category Challenges',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold, 
                  color: categoryTitleColor // Used new title text color map
                ),
              ),
              iconColor: categoryColor, // Main category color for icon
              collapsedIconColor: categoryColor.withOpacity(0.7), // Slightly faded for collapsed state
              initiallyExpanded: true, 
              childrenPadding: const EdgeInsets.only(bottom: 8.0),
              children: challengesInCategory.map((challenge) {
                if (category == 'Head-to-Head') {
                  return _buildHeadToHeadChallengeCard(challenge);
                }
                return _buildStandardChallengeCard(challenge);
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
