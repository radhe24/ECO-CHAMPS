import 'package:flutter/material.dart';

class GpsTrackedActivityDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> activity;

  const GpsTrackedActivityDetailsScreen({super.key, required this.activity});

  // Helper to get a specific icon for activity types, could be moved to a utility class
  IconData _getIconForActivityType(String? activityType) {
    switch (activityType) {
      case 'Green Commute': return Icons.directions_bike;
      case 'Outdoor Exercise': return Icons.fitness_center_rounded;
      // Add other relevant GPS-trackable types
      default: return Icons.route_outlined; // Default for GPS tracked
    }
  }


  @override
  Widget build(BuildContext context) {
    final String description = activity['description'] as String? ?? 'No Description';
    final String type = activity['type'] as String? ?? 'N/A';
    final DateTime date = activity['date'] as DateTime? ?? DateTime.now();
    final int points = activity['points'] as int? ?? 0;
    final String distance = activity['distance'] as String? ?? 'N/A';
    final String duration = activity['duration'] as String? ?? 'N/A';
    final String mapImagePlaceholder = activity['mapImagePlaceholder'] as String? ?? 'assets/default_map.png'; // Ensure you have a default map placeholder

    return Scaffold(
      appBar: AppBar(
        title: Text(description),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Map Placeholder
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey[300],
                  image: DecorationImage(
                    // TODO: Replace with actual map image loading if available
                    image: AssetImage(mapImagePlaceholder), // Using the placeholder from activity data
                    fit: BoxFit.cover,
                    onError: (exception, stackTrace) {
                      // Handle image load error, e.g. show a default icon/color
                       print('Error loading map image: $exception');
                    },
                  ),
                ),
                child: Center(
                  child: Icon(Icons.map_outlined, size: 80, color: Colors.grey[600]),
                ), // Fallback icon if image fails or for basic placeholder
              ),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                     Text(
                      description,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(_getIconForActivityType(type), color: Theme.of(context).primaryColor, size: 20),
                        const SizedBox(width: 8),
                        Text(type, style: Theme.of(context).textTheme.titleMedium),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, color: Colors.grey[700], size: 20),
                        const SizedBox(width: 8),
                        Text(MaterialLocalizations.of(context).formatFullDate(date), style: Theme.of(context).textTheme.titleMedium),
                      ],
                    ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatColumn(context, 'Distance', distance, Icons.space_dashboard_outlined),
                        _buildStatColumn(context, 'Duration', duration, Icons.timer_outlined),
                        _buildStatColumn(context, 'Points', '$points pts', Icons.star_outline_rounded),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Details'),
                  onPressed: () {
                    // TODO: Implement editing for GPS tracked activities (might be complex)
                    // For now, can show a dialog or navigate to a simplified edit screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Editing GPS-tracked activities is not fully implemented yet.')),
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, foregroundColor: Colors.white),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.delete_outline, color: Colors.white),
                  label: const Text('Delete Activity', style: TextStyle(color: Colors.white)),
                  onPressed: () {
                    // TODO: Implement delete functionality - this needs to update the list in ActivityLogScreen
                    // This typically involves passing a callback or using a state management solution.
                    // For now, just pop and show a message.
                    Navigator.of(context).pop(); // Pop this screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('"$description" delete action initiated (needs state update).')),
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(BuildContext context, String label, String value, IconData icon) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Theme.of(context).primaryColor, size: 28),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600])),
        const SizedBox(height: 2),
        Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
