import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'dart:io';
import 'login.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: LoginScreen()),
  );
}

class FleetMainScreen extends StatefulWidget {
  final String userEmail;

  const FleetMainScreen({super.key, required this.userEmail});

  @override
  State<FleetMainScreen> createState() => _FleetMainScreenState();
}

class _FleetMainScreenState extends State<FleetMainScreen> {
  int _currentIndex = 0;
  late List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    // Initialize tabs here so we can pass the email to VehicleStatusTab
    _tabs = [
      const MapViewTab(),
      const GaugeViewTab(),
      const HistoryTab(),
      VehicleStatusTab(email: widget.userEmail), 
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue[800],
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: "Speed"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Status"),
        ],
      ),
    );
  }
}


//STATUS TAB 
class VehicleStatusTab extends StatelessWidget {
  final String email;
  const VehicleStatusTab({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vehicle ID: PICO-01"),
        backgroundColor: Colors.blue[800],
      ),
      body: Container(
        color: Colors.grey[100],
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // SHOW THE EMAIL HERE
            _buildStatusCard(Icons.person, "Driver ID", email, Colors.blue),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildStatusCard(
                    Icons.battery_std,
                    "Battery",
                    "84%",
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildStatusCard(
                    Icons.cell_tower,
                    "Signal",
                    "4G LTE",
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _buildStatusCard(
              Icons.check_circle,
              "System Status",
              "All Systems Nominal",
              Colors.teal,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                icon: const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.white,
                ),
                label: const Text(
                  "REPORT INCIDENT",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Alert sent to HQ (Simulation)"),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
//TAB 1: LIVE MAP
class MapViewTab extends StatefulWidget {
  const MapViewTab({super.key});
  @override
  State<MapViewTab> createState() => _MapViewTabState();
}

class _MapViewTabState extends State<MapViewTab> {
  late final WebViewController _controller;
  final String mapUrl =
      'https://stem.ubidots.com/app/dashboards/public/widget/nEsJIS1VizaP4SgwhxPcco7MkSENln3l';

  @override
  void initState() {
    super.initState();
    if (Platform.isWindows) return;
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..loadRequest(Uri.parse(mapUrl));
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isWindows) return const Center(child: Text("Android Only"));
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Tracking"),
        backgroundColor: Colors.blue[800],
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _controller.reload(),
          ),
        ],
      ),
      body: WebViewWidget(controller: _controller),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _controller.reload(),
        backgroundColor: Colors.blue[800],
        child: const Icon(Icons.my_location),
      ),
    );
  }
}

// TAB 2: GAUGE
class GaugeViewTab extends StatefulWidget {
  const GaugeViewTab({super.key});
  @override
  State<GaugeViewTab> createState() => _GaugeViewTabState();
}

class _GaugeViewTabState extends State<GaugeViewTab> {
  late final WebViewController _controller;
  final String gaugeUrl =
      'https://stem.ubidots.com/app/dashboards/public/widget/F36Hl0S97UylkFI_fc8Iq6y2oTFna34x';

  @override
  void initState() {
    super.initState();
    if (Platform.isWindows) return;
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(gaugeUrl));
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isWindows) return const SizedBox();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Telemetry"),
        backgroundColor: Colors.blue[800],
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}

//TAB 3: HISTORY 
class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Trip History"),
        backgroundColor: Colors.blue[800],
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("Route: Bucharest Central -> UPB"),
            subtitle: Text("Today, 08:30 AM • 4.2 km"),
            trailing: Text("COMPLETE"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("Route: Depot -> Sector 6"),
            subtitle: Text("Yesterday, 14:15 PM • 12.5 km"),
            trailing: Text("COMPLETE"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.warning, color: Colors.orange),
            title: Text("Alert: Harsh Braking Event"),
            subtitle: Text("Yesterday, 14:45 PM"),
            trailing: Text("LOGGED"),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("Route: Maintenance Run"),
            subtitle: Text("20 Jan, 09:00 AM • 1.1 km"),
            trailing: Text("COMPLETE"),
          ),
        ],
      ),
    );
  }
}

