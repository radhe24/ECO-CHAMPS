import 'package:flutter/material.dart';

class ChallengeDetailsScreen extends StatefulWidget {
  final Map<String, String> challenge;

  const ChallengeDetailsScreen({super.key, required this.challenge});

  @override
  State<ChallengeDetailsScreen> createState() => _ChallengeDetailsScreenState();
}

class _ChallengeDetailsScreenState extends State<ChallengeDetailsScreen> {
  bool _isChallengeAccepted = false;
  double _challengeProgress = 0.0; // Placeholder for progress

  void _acceptChallenge() {
    setState(() {
      _isChallengeAccepted = true;
      _challengeProgress = 0.1; // Simulate initial progress
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Challenge "${widget.challenge['title']}" accepted!')),
    );
  }

  void _abandonChallenge() {
    // Add a confirmation dialog
    showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: const Text('Abandon Challenge?'),
            content: Text('Are you sure you want to abandon the "${widget.challenge['title']}" challenge?'),
            actions: <Widget>[
              TextButton(
                child: const Text('Cancel'),
                onPressed: () {
                  Navigator.of(dialogContext).pop(); // Close the dialog
                },
              ),
              TextButton(
                child: const Text('Abandon', style: TextStyle(color: Colors.red)),
                onPressed: () {
                  Navigator.of(dialogContext).pop(); // Close the dialog
                  setState(() {
                    _isChallengeAccepted = false;
                    _challengeProgress = 0.0;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Challenge "${widget.challenge['title']}" abandoned.')),
                  );
                },
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.challenge['title'] ?? 'Challenge Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              widget.challenge['title'] ?? 'N/A',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(widget.challenge['category'] ?? 'N/A'),
                  avatar: Icon(Icons.category_outlined, color: Colors.green[700]),
                  backgroundColor: Colors.green[100],
                ),
                Row(
                  children: [
                    Icon(Icons.star_outline_rounded, color: Colors.amber[700]),
                    const SizedBox(width: 4),
                    Text(
                      '${widget.challenge['points'] ?? '0'} points',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(
              'Description:',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(widget.challenge['description'] ?? 'No description available.', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 20),
            // --- Placeholder sections for more details ---
            _buildDetailSection('Rules', '- Rule 1: Do this.\n- Rule 2: Don\'t do that.\n- Rule 3: Be eco-friendly!'),
            _buildDetailSection('Duration', 'This challenge runs for the entire week/month.'),
            _buildDetailSection('Specific Tasks', '- Task A: Log activity related to this task.\n- Task B: Achieve a certain metric.'),
            // --- End placeholder sections ---
            if (_isChallengeAccepted)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your Progress:', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.blue[700])),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: _challengeProgress, // TODO: Update this based on actual user progress
                      minHeight: 10,
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text('${(_challengeProgress * 100).toStringAsFixed(0)}% complete'),
                    ),
                    const SizedBox(height: 10),
                    Text('Keep logging activities to make progress!', style: Theme.of(context).textTheme.bodySmall)
                  ],
                ),
              ),
            const SizedBox(height: 24),
            Center(
              child: _isChallengeAccepted
                  ? Column(
                      children: [
                        ElevatedButton.icon(
                          icon: const Icon(Icons.assessment_outlined),
                          label: const Text('Log Progress for this Challenge'), // Placeholder for specific logging
                          onPressed: () {
                            // TODO: Navigate to a specific logging screen for this challenge or guide user
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Navigate to activity log. Filter by challenge later.')),
                            );
                          },
                           style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)),
                        ),
                        const SizedBox(height: 10),
                        TextButton.icon(
                          icon: const Icon(Icons.cancel_outlined, color: Colors.red),
                          label: const Text('Abandon Challenge', style: TextStyle(color: Colors.red)),
                          onPressed: _abandonChallenge,
                        ),
                      ],
                    )
                  : ElevatedButton.icon(
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Accept Challenge'),
                      onPressed: _acceptChallenge,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                    ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title + ':',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
