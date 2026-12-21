import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
      "Profile",
      style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        
      ),
      body:Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
        
       child:ListView(
        
        padding: const EdgeInsets.all(16),
        children: const [
          ProfileHeader(),
          SizedBox(height: 16),
          ProfileInfoCard(),
          SizedBox(height: 16),
          ProfileActions(),
        ],
      ),
        
      ),
      ),
      );

  }
}

// ---------- Header ----------
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
                  radius: 48,
                backgroundImage: AssetImage("assets/image/profile.jpg"),
                ),

        
        const SizedBox(height: 12),
        Text(
          "Aabiskar Subedi",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          " Bio:Building things",
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// ---------- Info Card ----------
class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            InfoRow(icon: Icons.email, label: "Email", value: "your.email@example.com"),
            Divider(height: 24),
            InfoRow(icon: Icons.phone, label: "Phone", value: "+977 98XXXXXXXX"),
            Divider(height: 24),
            InfoRow(icon: Icons.location_on, label: "Location", value: "Nepal"),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 2),
              Text(value),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------- Actions ----------
class ProfileActions extends StatelessWidget {
  const ProfileActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit),
            label: const Text("Edit Profile"),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width:  double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.settings),
        
            label: const Text("Settings"),
          ),
        ),
      ],
    );
  }
}
