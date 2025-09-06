import 'package:flutter/material.dart';

class SmartHomeLinkingScreen extends StatefulWidget {
  const SmartHomeLinkingScreen({super.key});

  @override
  State<SmartHomeLinkingScreen> createState() => _SmartHomeLinkingScreenState();
}

class SmartDevice {
  final String id;
  final String name;
  final IconData icon;
  bool isLinked;
  final String description;

  SmartDevice({
    required this.id,
    required this.name,
    required this.icon,
    this.isLinked = false,
    required this.description,
  });
}

class _SmartHomeLinkingScreenState extends State<SmartHomeLinkingScreen> {
  final List<SmartDevice> _availableDevices = [
    SmartDevice(id: 'thermostat', name: 'Smart Thermostat', icon: Icons.thermostat_rounded, description: 'Automatically log energy savings from temperature adjustments.'),
    SmartDevice(id: 'plugs', name: 'Smart Plugs', icon: Icons.power_rounded, description: 'Track energy usage of connected appliances.'),
    SmartDevice(id: 'lighting', name: 'Smart Lighting', icon: Icons.lightbulb_outline_rounded, description: 'Monitor and optimize energy used by lights.'),
    SmartDevice(id: 'google_home', name: 'Google Home', icon: Icons.home_work_outlined, description: 'Link your Google account to import relevant eco-actions.'),
    SmartDevice(id: 'alexa', name: 'Amazon Alexa', icon: Icons.speaker_group_outlined, description: 'Connect with Alexa for voice-controlled logging and tips.'),
  ];

  void _toggleLinkDevice(SmartDevice device) {
    setState(() {
      device.isLinked = !device.isLinked;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${device.name} ${device.isLinked ? "linked" : "unlinked"} successfully (simulated).')),
    );
    // TODO: Implement actual linking/unlinking logic with backend services
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Link Smart Home Devices'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: _availableDevices.length,
        itemBuilder: (context, index) {
          final device = _availableDevices[index];
          return Card(
            elevation: 2,
            child: ListTile(
              leading: Icon(device.icon, size: 40, color: Theme.of(context).primaryColor),
              title: Text(device.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(device.description),
              trailing: ElevatedButton.icon(
                icon: Icon(device.isLinked ? Icons.link_off_rounded : Icons.link_rounded),
                label: Text(device.isLinked ? 'Unlink' : 'Link'),
                onPressed: () => _toggleLinkDevice(device),
                style: ElevatedButton.styleFrom(
                  backgroundColor: device.isLinked ? Colors.grey[400] : Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 10),
      ),
    );
  }
}
