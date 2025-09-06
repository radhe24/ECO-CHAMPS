import 'package:flutter/material.dart';
import 'package:eco/gps_tracked_activity_details_screen.dart';
import 'package:eco/start_gps_activity_screen.dart';

class ActivityLogScreen extends StatefulWidget {
  const ActivityLogScreen({super.key});

  @override
  State<ActivityLogScreen> createState() => _ActivityLogScreenState();
}

class _ActivityLogScreenState extends State<ActivityLogScreen> {
  final List<Map<String, dynamic>> _loggedActivities = [
    {
      'id': '1',
      'type': 'Green Commute',
      'description': 'Cycled 7.2km to work and back',
      'points': 70,
      'date': DateTime.now().subtract(const Duration(days: 1)),
      'isGpsTracked': true,
      'distance': '7.2 km',
      'duration': '35 min',
      'mapImagePlaceholder': 'assets/map_placeholder_1.png'
    },
    {
      'id': '2',
      'type': 'Energy Saving',
      'description': 'Reduced electricity usage by 2kWh',
      'points': 40,
      'date': DateTime.now().subtract(const Duration(days: 2)),
      'isGpsTracked': false,
    },
    {
      'id': '3',
      'type': 'Recycling',
      'description': 'Recycled 1kg of plastic and 2kg of paper',
      'points': 30,
      'date': DateTime.now().subtract(const Duration(days: 3)),
      'isGpsTracked': false,
    },
    {
      'id': '4',
      'type': 'Green Commute',
      'description': 'Morning walk - 3.5km loop',
      'points': 35,
      'date': DateTime.now().subtract(const Duration(days: 4)),
      'isGpsTracked': true,
      'distance': '3.5 km',
      'duration': '45 min',
      'mapImagePlaceholder': 'assets/map_placeholder_2.png'
    },
  ];

  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _pointsController = TextEditingController();
  String? _selectedActivityType;
  final _formKey = GlobalKey<FormState>();

  final List<String> _activityTypes = [
    'Green Commute', 
    'Energy Saving',
    'Recycling',
    'Carpool',
    'Water Conservation',
    'Sustainable Shopping',
    'Outdoor Exercise',
    'Other'
  ];

  @override
  void dispose() {
    _descriptionController.dispose();
    _pointsController.dispose();
    super.dispose();
  }

  void _showAddActivityOptions() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.edit_note_rounded),
                title: const Text('Log Activity Manually'),
                onTap: () {
                  Navigator.pop(context); // Close the bottom sheet
                  _showLogActivityDialog();
                },
              ),
              ListTile(
                leading: const Icon(Icons.share_location_rounded),
                title: const Text('Start GPS Tracked Activity'),
                onTap: () async { // Made onTap async
                  Navigator.pop(context); // Close the bottom sheet
                  final newActivity = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StartGpsActivityScreen()),
                  );
                  if (newActivity != null && newActivity is Map<String, dynamic>) {
                    setState(() {
                      _loggedActivities.insert(0, newActivity);
                    });
                    ScaffoldMessenger.of(context)
                      ..removeCurrentSnackBar()
                      ..showSnackBar(SnackBar(content: Text('Activity "${newActivity['description']}" logged!')));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLogActivityDialog({Map<String, dynamic>? activityToEdit, int? index}) {
    bool isEditing = activityToEdit != null;
    bool wasGpsTracked = activityToEdit?['isGpsTracked'] ?? false;

    if (isEditing) {
      _descriptionController.text = activityToEdit!['description'] as String;
      _pointsController.text = (activityToEdit['points'] as int).toString();
      _selectedActivityType = activityToEdit['type'] as String?;
    } else {
      _descriptionController.clear();
      _pointsController.clear();
      _selectedActivityType = null;
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(isEditing ? 'Edit Activity' : 'Log New Activity'),
            content: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Activity Type'),
                      value: _selectedActivityType,
                      hint: const Text('Select type'),
                      items: _activityTypes.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setDialogState(() {
                          _selectedActivityType = newValue;
                        });
                      },
                      validator: (value) => value == null ? 'Please select an activity type' : null,
                    ),
                    TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(labelText: 'Description'),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter a description' : null,
                    ),
                    TextFormField(
                      controller: _pointsController,
                      decoration: const InputDecoration(labelText: 'Points Earned'),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter points';
                        if (int.tryParse(value) == null) return 'Please enter a valid number';
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('Cancel'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              ElevatedButton(
                child: Text(isEditing ? 'Save Changes' : 'Log Activity'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final activityData = {
                      'id': isEditing ? activityToEdit!['id'] : DateTime.now().millisecondsSinceEpoch.toString(),
                      'type': _selectedActivityType!,
                      'description': _descriptionController.text,
                      'points': int.parse(_pointsController.text),
                      'date': isEditing ? activityToEdit!['date'] : DateTime.now(),
                      'isGpsTracked': isEditing ? wasGpsTracked : false, 
                    };
                    setState(() {
                      if (isEditing && index != null) {
                        _loggedActivities[index] = activityData;
                      } else {
                        _loggedActivities.insert(0, activityData);
                      }
                    });
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Activity "${activityData['description']}" ${isEditing ? 'updated' : 'logged'}!')),
                    );
                  }
                },
              ),
            ],
          );
        });
      },
    );
  }

  void _deleteActivity(int index, Map<String, dynamic> activity) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Delete Activity?'),
            content: Text('Are you sure you want to delete "${activity['description']}"?'),
            actions: <Widget>[
              TextButton(
                child: const Text('Cancel'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              TextButton(
                child: const Text('Delete', style: TextStyle(color: Colors.red)),
                onPressed: () {
                  setState(() {
                    _loggedActivities.removeAt(index);
                  });
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Activity "${activity['description']}" deleted.')),
                  );
                },
              ),
            ],
          );
        });
  }

  void _showActivityOptions(int index, Map<String, dynamic> activity) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: const Text('Edit Activity'),
                onTap: () {
                  Navigator.pop(context);
                  _showLogActivityDialog(activityToEdit: activity, index: index);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text('Delete Activity', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  _deleteActivity(index, activity);
                },
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _loggedActivities.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event_note_outlined, size: 60, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No activities logged yet.', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  Text('Tap the + button to add your first eco-action!', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                ],
              ))
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 80), // Padding for the FAB
              itemCount: _loggedActivities.length,
              itemBuilder: (context, index) {
                final activity = _loggedActivities[index];
                final bool isGpsTracked = activity['isGpsTracked'] as bool? ?? false;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  elevation: 1,
                  child: ListTile(
                    leading: CircleAvatar(
                        backgroundColor: Theme.of(context).primaryColorLight,
                        child: Icon(
                          isGpsTracked ? Icons.route_outlined : _getIconForActivityType(activity['type'] as String?),
                          color: Theme.of(context).primaryColorDark
                        ),
                    ),
                    title: Text(activity['description'] as String? ?? 'No description', style: const TextStyle(fontWeight: FontWeight.w500)),
                    subtitle: Text(
                        // Corrected string interpolation for subtitle
                        '${activity['type']} - ${MaterialLocalizations.of(context).formatShortDate(activity['date'] as DateTime)}${isGpsTracked ? '\n${activity['distance'] ?? ''} - ${activity['duration'] ?? ''}' : ''}'
                    ),
                    trailing: Chip(
                      label: Text('+${activity['points']} pts'),
                      backgroundColor: Colors.green[100],
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 0),
                    ),
                    onTap: () {
                      if (isGpsTracked) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => GpsTrackedActivityDetailsScreen(activity: activity),
                          ),
                        );
                      } else {
                        _showActivityOptions(index, activity);
                      }
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddActivityOptions, // Updated FAB onPressed
        tooltip: 'Log Activity',
        child: const Icon(Icons.add),
      ),
    );
  }

  IconData _getIconForActivityType(String? activityType) {
    switch (activityType) {
      case 'Green Commute': return Icons.directions_bike;
      case 'Energy Saving': return Icons.lightbulb_outline;
      case 'Recycling': return Icons.recycling;
      case 'Carpool': return Icons.directions_car;
      case 'Water Conservation': return Icons.water_drop_outlined;
      case 'Sustainable Shopping': return Icons.shopping_bag_outlined;
      case 'Outdoor Exercise': return Icons.fitness_center_rounded;
      default: return Icons.eco_outlined;
    }
  }
}
