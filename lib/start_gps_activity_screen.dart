import 'package:flutter/material.dart';
import 'dart:async'; // For the timer
import 'dart:math'; // For random points/map

class StartGpsActivityScreen extends StatefulWidget {
  const StartGpsActivityScreen({super.key});

  @override
  State<StartGpsActivityScreen> createState() => _StartGpsActivityScreenState();
}

class _StartGpsActivityScreenState extends State<StartGpsActivityScreen> {
  bool _isTracking = false;
  Timer? _timer;
  int _durationInSeconds = 0;
  double _distanceInKm = 0.0;
  String _selectedActivityType = 'Walking'; // Default activity type

  final List<String> _gpsActivityTypes = ['Walking', 'Running', 'Cycling'];
  final Random _random = Random();

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleTracking() {
    setState(() {
      _isTracking = !_isTracking;
      if (_isTracking) {
        _durationInSeconds = 0;
        _distanceInKm = 0.0;
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          setState(() {
            _durationInSeconds++;
            double speedKps = 0.0;
            if (_selectedActivityType == 'Walking') speedKps = 5.0 / 3600.0; // ~5 km/h
            else if (_selectedActivityType == 'Running') speedKps = 10.0 / 3600.0; // ~10 km/h
            else if (_selectedActivityType == 'Cycling') speedKps = 20.0 / 3600.0; // ~20 km/h
            _distanceInKm += speedKps + (_random.nextDouble() * 0.0005); // Add slight randomness to distance
          });
        });
      } else {
        _timer?.cancel();
        if (_durationInSeconds > 0 && _distanceInKm > 0) { // Only show save dialog if activity has data
            _showSaveDialog();
        } else {
            // Optionally, show a message that activity was too short to save
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Activity too short to log.')),
            );
        }
      }
    });
  }

  String _formatDuration(int totalSeconds) {
    final duration = Duration(seconds: totalSeconds);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _showSaveDialog() {
    showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Activity Complete!'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Type: $_selectedActivityType'),
                Text('Duration: ${_formatDuration(_durationInSeconds)}'),
                Text('Distance: ${_distanceInKm.toStringAsFixed(2)} km'),
                const SizedBox(height: 16),
                const Text('Log this activity?'),
              ],
            ),
            actions: [
              TextButton(
                child: const Text('Discard'),
                onPressed: () {
                   Navigator.of(dialogContext).pop();
                },
              ),
              ElevatedButton(
                child: const Text('Log Activity'),
                onPressed: () {
                  // Calculate points (example logic)
                  int points = 0;
                  if (_selectedActivityType == 'Walking' || _selectedActivityType == 'Running') {
                    points = (_distanceInKm * 10).round(); // 10 points per km
                  } else if (_selectedActivityType == 'Cycling') {
                    points = (_distanceInKm * 5).round(); // 5 points per km
                  }

                  final newActivity = {
                    'id': DateTime.now().millisecondsSinceEpoch.toString(),
                    'type': _selectedActivityType,
                    'description': '$_selectedActivityType - ${_distanceInKm.toStringAsFixed(1)} km',
                    'points': points,
                    'date': DateTime.now(),
                    'isGpsTracked': true,
                    'distance': '${_distanceInKm.toStringAsFixed(2)} km',
                    'duration': _formatDuration(_durationInSeconds),
                    'mapImagePlaceholder': 'assets/map_placeholder_${_random.nextInt(2) + 1}.png' // Randomly pick one of the existing placeholders
                  };

                  Navigator.of(dialogContext).pop(); // Close the dialog
                  Navigator.of(context).pop(newActivity); // Pop screen and return the new activity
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
        title: const Text('Track New Activity'),
        actions: [
          if (_isTracking)
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Center(
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.redAccent[(DateTime.now().second % 2) * 400 + 300], // Blinking effect
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.grey[300],
              child: Center(
                child: Icon(Icons.map_outlined, size: 100, color: Colors.grey[600]),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              width: double.infinity,
              color: Colors.grey[100],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Activity Type',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    value: _selectedActivityType,
                    items: _gpsActivityTypes.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: _isTracking ? null : (String? newValue) {
                      setState(() {
                        _selectedActivityType = newValue!;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatDisplay('Duration', _formatDuration(_durationInSeconds), Icons.timer_outlined),
                      _buildStatDisplay('Distance', '${_distanceInKm.toStringAsFixed(2)} km', Icons.route_outlined),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    icon: Icon(_isTracking ? Icons.stop_circle_outlined : Icons.play_circle_filled_rounded),
                    label: Text(_isTracking ? 'Stop Tracking' : 'Start Tracking'),
                    onPressed: _toggleTracking,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isTracking ? Colors.redAccent : Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDisplay(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Theme.of(context).primaryColorDark),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[700])),
        Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
