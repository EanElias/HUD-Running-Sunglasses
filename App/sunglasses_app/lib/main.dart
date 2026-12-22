import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  runApp(const SmartGlassesApp());
}

class SmartGlassesApp extends StatelessWidget {
  const SmartGlassesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SmartGlassesPage(),
    );
  }
}

class SmartGlassesPage extends StatefulWidget {
  const SmartGlassesPage({super.key});

  @override
  State<SmartGlassesPage> createState() => _SmartGlassesPageState();
}

class _SmartGlassesPageState extends State<SmartGlassesPage> {
  String status = "Starting...";

  StreamSubscription<List<ScanResult>>? scanSubscription;
  StreamSubscription<BluetoothAdapterState>? adapterSubscription;

  @override
  void initState() {
    super.initState();

    // Listen for Bluetooth state changes
    adapterSubscription =
        FlutterBluePlus.adapterState.listen((BluetoothAdapterState state) {
      print("Bluetooth State: $state");
    });

    // Listen for scan results
    scanSubscription =
        FlutterBluePlus.scanResults.listen((List<ScanResult> results) {
      print("Found ${results.length} devices");

      for (final result in results) {
        print("====================================");
        print("Platform Name : ${result.device.platformName}");
        print("Advertisement : ${result.advertisementData.advName}");
        print("Remote ID     : ${result.device.remoteId}");
        print("RSSI          : ${result.rssi}");
        print("Service UUIDs : ${result.advertisementData.serviceUuids}");
      }
    });

    startBleScan();
  }

  Future<void> requestPermissions() async {
    await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.location,
    ].request();

    print("Bluetooth Scan: ${await Permission.bluetoothScan.status}");
    print("Bluetooth Connect: ${await Permission.bluetoothConnect.status}");
    print("Location: ${await Permission.location.status}");
  }

  Future<void> startBleScan() async {
    try {
      // Request Android permissions
      await requestPermissions();

      setState(() {
        status = "Scanning...";
      });

      print("Starting BLE scan...");

      await FlutterBluePlus.startScan(
        timeout: const Duration(seconds: 10),
      );

      await Future.delayed(const Duration(seconds: 10));

      await FlutterBluePlus.stopScan();

      setState(() {
        status = "Scan Complete";
      });

      print("Scan finished.");
    } catch (e) {
      print("Scan Error: $e");

      setState(() {
        status = "Scan Failed";
      });
    }
  }

  @override
  void dispose() {
    scanSubscription?.cancel();
    adapterSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BLE Debugger"),
      ),
      body: Center(
        child: Text(
          status,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}