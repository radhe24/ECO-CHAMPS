import 'package:flutter/material.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  String _selectedFilter = 'Global'; // Default filter

  // Dummy data for leaderboard
  final List<Map<String, dynamic>> _leaderboardData = [
    {'rank': 1, 'name': 'EcoWarriorPrime', 'points': 12500, 'avatar': 'assets/avatars/avatar1.png'},
    {'rank': 2, 'name': 'GreenGuardian', 'points': 11800, 'avatar': 'assets/avatars/avatar2.png'},
    {'rank': 3, 'name': 'CaptainPlanetoid', 'points': 11500, 'avatar': 'assets/avatars/avatar3.png'},
    {'rank': 4, 'name': 'RecycleRita', 'points': 10200, 'avatar': 'assets/avatars/avatar4.png'},
    {'rank': 5, 'name': 'SolarSam', 'points': 9800, 'avatar': 'assets/avatars/avatar5.png'},
    {'rank': 6, 'name': 'CompostKing', 'points': 9500, 'avatar': 'assets/avatars/avatar6.png'},
    {'rank': 7, 'name': 'WaterWiseWendy', 'points': 9200, 'avatar': 'assets/avatars/avatar7.png'},
    {'rank': 8, 'name': 'You', 'points': 8900, 'avatar': 'assets/avatars/default.png'}, // Highlight current user
    {'rank': 9, 'name': 'BicycleBen', 'points': 8500, 'avatar': 'assets/avatars/avatar8.png'},
    {'rank': 10, 'name': 'EnergySaverElla', 'points': 8200, 'avatar': 'assets/avatars/avatar9.png'},
  ];

  // TODO: Implement actual filtering logic and data fetching based on filters

  @override
  Widget build(BuildContext context) {
    // Simulate filtering - in a real app, this would refetch or filter data
    List<Map<String, dynamic>> filteredData = List.from(_leaderboardData);
    if (_selectedFilter == 'Weekly') {
      // filteredData = _leaderboardData.where((d) => d['isWeeklyActive'] == true).toList(); // Example
      // For now, just shuffle for visual difference
      filteredData.shuffle(); 
    } else if (_selectedFilter == 'Monthly') {
      filteredData.shuffle(); 
      filteredData.sort((a,b) => (b['points'] as int).compareTo(a['points'] as int));
    }

    return Scaffold(
      // appBar: AppBar( // AppBar is in HomeScreen if this becomes a tab
      //   title: const Text('Leaderboard'),
      // ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildFilterButton('Global'),
                _buildFilterButton('Weekly'),
                _buildFilterButton('Monthly'),
                // TODO: Add filter by challenge type if needed
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredData.length,
              itemBuilder: (context, index) {
                final entry = filteredData[index];
                final bool isCurrentUser = entry['name'] == 'You';
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                  color: isCurrentUser ? Colors.green[100] : null,
                  elevation: isCurrentUser ? 3 : 1,
                  child: ListTile(
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${entry['rank']}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isCurrentUser ? Theme.of(context).primaryColorDark : Colors.grey[700],
                          ),
                        ),
                        const SizedBox(width: 12),
                        CircleAvatar(
                          // TODO: Replace with actual user avatars if available, or use placeholder logic
                          // backgroundImage: AssetImage(entry['avatar'] as String),
                          backgroundColor: Colors.accents[index % Colors.accents.length].withOpacity(0.7),
                          child: Text((entry['name'] as String).substring(0,1).toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    title: Text(
                        entry['name'] as String? ?? 'N/A',
                        style: TextStyle(fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal),
                    ),
                    trailing: Text(
                      '${entry['points']} pts',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Theme.of(context).primaryColor),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String filterName) {
    final bool isActive = _selectedFilter == filterName;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _selectedFilter = filterName;
          // TODO: Add logic to refetch or filter data based on the new selection
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$filterName leaderboard selected'), duration: const Duration(seconds: 1)),
          );
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? Colors.green : Colors.grey[300],
        foregroundColor: isActive ? Colors.white : Colors.black87,
      ),
      child: Text(filterName),
    );
  }
}
