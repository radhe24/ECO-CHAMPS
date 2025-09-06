import 'package:flutter/material.dart';

class TeamDashboardScreen extends StatefulWidget {
  const TeamDashboardScreen({super.key});

  @override
  State<TeamDashboardScreen> createState() => _TeamDashboardScreenState();
}

class _TeamDashboardScreenState extends State<TeamDashboardScreen> {
  bool _hasTeam = false;
  Map<String, dynamic> _teamData = {
    // Initial dummy data for when a team is created or joined
    'name': 'Eco Warriors',
    'description': 'Dedicated to making a difference!',
    'members': [
      {'name': 'Alice', 'points': 1250},
      {'name': 'Bob', 'points': 980},
      {'name': 'Charlie', 'points': 1500},
      {'name': 'You', 'points': 1050},
    ],
    'currentChallenge': 'Reduce plastic usage by 20%',
  };

  final TextEditingController _teamNameController = TextEditingController();
  final TextEditingController _teamDescriptionController = TextEditingController();
  final TextEditingController _joinTeamCodeController = TextEditingController();

  void _showCreateTeamDialog() {
    _teamNameController.clear();
    _teamDescriptionController.clear();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Create a New Team'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                TextField(
                  controller: _teamNameController,
                  decoration: const InputDecoration(hintText: 'Enter team name'),
                  autofocus: true,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _teamDescriptionController,
                  decoration: const InputDecoration(hintText: 'Enter team description (optional)'),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              child: const Text('Create'),
              onPressed: () {
                if (_teamNameController.text.isNotEmpty) {
                  setState(() {
                    _hasTeam = true;
                    _teamData = {
                      'name': _teamNameController.text,
                      'description': _teamDescriptionController.text.isNotEmpty
                          ? _teamDescriptionController.text
                          : 'Welcome to our new team!',
                      'members': [
                        {'name': 'You (Creator)', 'points': 0},
                      ],
                      'currentChallenge': 'No active challenge yet.',
                    };
                  });
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Team "${_teamData['name']}" created!')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Team name cannot be empty.')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  void _showJoinTeamDialog() {
    _joinTeamCodeController.clear();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Join an Existing Team'),
          content: TextField(
            controller: _joinTeamCodeController,
            decoration: const InputDecoration(hintText: 'Enter team code'),
            autofocus: true,
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              child: const Text('Join'),
              onPressed: () {
                if (_joinTeamCodeController.text.isNotEmpty) {
                  setState(() {
                    _hasTeam = true;
                    _teamData = {
                      'name': 'Team "${_joinTeamCodeController.text}"', // Placeholder
                      'description': 'Joined via team code.',
                      'members': [
                        {'name': 'You (New Member)', 'points': 0},
                        {'name': 'Team Captain', 'points': 2000},
                        {'name': 'Veteran Member', 'points': 1500},
                      ],
                      'currentChallenge': 'Community Garden Project',
                    };
                  });
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Successfully joined team: "${_joinTeamCodeController.text}"!')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Team code cannot be empty.')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  void _leaveTeam() {
    // Add a confirmation dialog before leaving
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Leave Team?'),
            content: const Text('Are you sure you want to leave this team?'),
            actions: <Widget>[
              TextButton(
                child: const Text('Cancel'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              TextButton(
                child: const Text('Leave', style: TextStyle(color: Colors.red)),
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                  setState(() {
                    _hasTeam = false;
                    _teamData = {}; // Clear team data
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('You have left the team.')),
                  );
                },
              ),
            ],
          );
        });
  }

  @override
  void dispose() {
    _teamNameController.dispose();
    _teamDescriptionController.dispose();
    _joinTeamCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Simulate being in a team for now to show the team view with leaderboard
    // In a real app, _hasTeam would be determined by user authentication and database state
    // setState(() {
    //  _hasTeam = true;
    // });
    return Scaffold(
      body: _hasTeam ? _buildTeamView() : _buildNoTeamView(),
    );
  }

  Widget _buildNoTeamView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.groups_2_outlined, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            Text(
              'Team Up for Sustainability!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Join an existing team or create a new one to participate in challenges and make a bigger impact together.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Create a New Team'),
              onPressed: _showCreateTeamDialog,
              style: ElevatedButton.styleFrom(minimumSize: const Size(220, 50), textStyle: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 15),
            OutlinedButton.icon(
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Join an Existing Team'),
              onPressed: _showJoinTeamDialog,
              style: OutlinedButton.styleFrom(minimumSize: const Size(220, 50), textStyle: const TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamView() {
    // Ensure members list exists and is of the correct type
    List<Map<String, dynamic>> members = _teamData['members'] is List
        ? List<Map<String, dynamic>>.from(_teamData['members'])
        : [];

    // Sort members by points in descending order for the leaderboard
    members.sort((a, b) => (b['points'] as int? ?? 0).compareTo(a['points'] as int? ?? 0));

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            _teamData['name'] ?? 'Team Name',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.green[700], fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(_teamData['description'] ?? 'No description.', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Text(
            'Current Team Challenge:',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(_teamData['currentChallenge'] ?? 'N/A', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 24),
          Text(
            'Leaderboard (${members.length} members):',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: members.isEmpty
                ? const Center(child: Text('No members yet. Add some!'))
                : ListView.builder(
                    itemCount: members.length,
                    itemBuilder: (context, index) {
                      final member = members[index];
                      final rank = index + 1;
                      final isCurrentUser = member['name'] == 'You' || member['name'] == 'You (Creator)' || member['name'] == 'You (New Member)'; // Basic check
                      return Card(
                        elevation: 1,
                        margin: const EdgeInsets.symmetric(vertical: 4.0),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: isCurrentUser ? Colors.amber[700] : Colors.green[600],
                            child: Text('$rank', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          title: Text(member['name'] ?? 'Unknown Member', style: TextStyle(fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal)),
                          trailing: Text('${member['points'] ?? 0} pts', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                        ),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton.icon(
              icon: const Icon(Icons.exit_to_app, color: Colors.white),
              label: const Text('Leave Team', style: TextStyle(color: Colors.white)),
              onPressed: _leaveTeam,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red[400], padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
            ),
          )
        ],
      ),
    );
  }
}
