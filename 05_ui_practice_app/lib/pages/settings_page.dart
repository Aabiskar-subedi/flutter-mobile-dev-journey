import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool wifi = true;
  bool autoUpdate = true;
  bool bluetooth = false;
  bool mobileData = true;
  bool airplaneMode = false;
  double sound = 50;
  double brightness = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: const Text("Settings notice")),

      drawer: Drawer(
  child: ListView(
    padding: EdgeInsets.zero,
    children: const [
      UserAccountsDrawerHeader(
        accountName: Text("subedi.aabiskar"),
        accountEmail: Text("your.email@example.com"),
        
        currentAccountPicture: CircleAvatar(
          
       backgroundImage:  AssetImage("assets/image/profile.jpg"),
    
        ),
        decoration: BoxDecoration(color: Color.fromARGB(255, 139, 141, 142)),
      ),

      ListTile(leading: Icon(Icons.home), title: Text("Home")),
      ListTile(leading: Icon(Icons.person), title: Text("Profile")),
      ListTile(leading: Icon(Icons.settings), title: Text("Settings")),
      ListTile(leading: Icon(Icons.logout), title: Text("Logout")),
    ],
  ),
),


      body: ListView(
        padding: const EdgeInsets.all(16),
        
        children: [ ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
        ),
          SwitchListTile(
            secondary: const Icon(Icons.wifi),
            title: const Text("Wi-Fi"),
            subtitle: Text(wifi ? "On" : "Off"),
            value: wifi,
            onChanged: (v) {
              setState(() {
                wifi = v;
              });
            },
          ),


          SwitchListTile(
            secondary: const Icon(Icons.bluetooth),
            title: const Text("Bluetooth"),
            subtitle: Text(bluetooth ? "On" : "Off"),
            value: bluetooth,
            onChanged: (v) {
              setState(() {
                bluetooth = v;
              });
            },
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.volume_up),
            title: const Text("Sound"),
            subtitle: Slider(
              value: sound,
              min: 0,
              max: 100,
              divisions: 10,
              label: sound.toStringAsFixed(0),
              onChanged: (v) {
                setState(() {
                  sound = v;
                });
              },
            ),
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text("Brightness"),
            subtitle: Slider(
              value: brightness,
              min: 0,
              max: 1,
              divisions: 10,
              label: brightness.toStringAsFixed(1),
              onChanged: (v) {
                setState(() {
                  brightness = v;
                });
              },
            ),
          ),

          SwitchListTile(
            secondary: const Icon(Icons.flight),
            title: const Text("Airplane mode"),
            subtitle: Text(airplaneMode ? "On" : "Off"),
            value: airplaneMode,
            onChanged: (v) => setState(() => airplaneMode = v),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.network_cell),
            title: const Text("Mobile data"),
            subtitle: Text(mobileData ? "On" : "Off"),
            value: mobileData,
            onChanged: (v) => setState(() => mobileData = v),
          ),
          CheckboxListTile(
            secondary: const Icon(Icons.system_update),
            title: const Text("Auto update"),
            subtitle: Text(autoUpdate ? "Enabled" : "Disabled"),
            value: autoUpdate,
            onChanged: (v) {
              setState(() {
                autoUpdate = v ?? false; // because v can be null
              });
            },
          ),
        ],
      ),
    );
  }
}
