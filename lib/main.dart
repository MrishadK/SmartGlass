import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
import 'package:telephony/telephony.dart';
import 'dart:async';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;
  int _selectedIndex = 0;
  final stt.SpeechToText _speech = stt.SpeechToText();
  String detectedWord = "";
  List<String> connectedDevices = ["ESP32-Device-1"];
  bool isListening = false;
  Timer? _speechRestartTimer;
  final Telephony telephony = Telephony.instance;
  StreamSubscription<Call>? _callSubscription;

  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    await requestPermissions();
    await initSpeech();
    await _initCallDetection();
  }

  Future<void> requestPermissions() async {
    await [Permission.microphone, Permission.phone].request();
  }

  Future<void> initSpeech() async {
    bool available = await _speech.initialize(
      onStatus: (status) {
        print("Speech status: $status");
        if (status == 'notListening' && isListening) {
          _restartSpeechRecognition();
        }
      },
      onError: (error) {
        print("Speech error: $error");
        _restartSpeechRecognition();
      },
    );

    if (available) {
      _startContinuousListening();
    } else {
      print("Speech recognition not available");
    }
  }

  void _startContinuousListening() {
    _speech.listen(
      onResult: (result) {
        if (result.finalResult) {
          setState(() {
            detectedWord = result.recognizedWords;
          });
          _sendToEsp(result.recognizedWords);
        }
      },
      listenFor: Duration(minutes: 10),
      pauseFor: Duration(seconds: 3),
      partialResults: true,
      localeId: 'en_US',
      onSoundLevelChange: (level) {
        // Optional: handle sound level changes
      },
    );
    setState(() => isListening = true);

    // Setup timer to periodically restart speech recognition
    _speechRestartTimer = Timer.periodic(Duration(minutes: 5), (timer) {
      _restartSpeechRecognition();
    });
  }

  void _restartSpeechRecognition() {
    _speech.stop();
    Timer(Duration(milliseconds: 500), () {
      _startContinuousListening();
    });
  }

  Future<void> _initCallDetection() async {
    final bool? hasPermission = await telephony.requestPhoneAndSmsPermissions;

    if (hasPermission ?? false) {
      _callSubscription = telephony.onCallStateChanged.listen((call) {
        if (call.state == CallState.RINGING) {
          _sendToEsp("INCOMING_CALL:${call.number ?? 'Unknown'}");
        } else if (call.state == CallState.IDLE) {
          _sendToEsp("CALL_ENDED");
        }
      });
    }
  }

  Future<void> _sendToEsp(String message) async {
    try {
      final response = await http
          .get(Uri.parse('http://192.168.1.1/?message=$message'))
          .timeout(Duration(seconds: 2));

      if (response.statusCode != 200) {
        print("Failed to send message to ESP32");
      }
    } catch (e) {
      print("Error sending to ESP32: $e");
      // Implement retry logic if needed
    }
  }

  @override
  void dispose() {
    _speechRestartTimer?.cancel();
    _callSubscription?.cancel();
    _speech.stop();
    super.dispose();
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: Text("Voice Control"),
          actions: [
            IconButton(
              icon: Icon(isDarkMode ? Icons.nightlight_round : Icons.wb_sunny),
              onPressed: () {
                setState(() {
                  isDarkMode = !isDarkMode;
                });
              },
            ),
          ],
        ),
        body: _selectedIndex == 0
            ? HomeScreen(detectedWord, isListening)
            : DeviceScreen(connectedDevices),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onNavItemTapped,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Icons.devices),
              label: "Devices",
            ),
          ],
        ),
      ),
    );
  }
}

extension on Telephony {
  get onCallStateChanged => null;
}

class Call {}

class HomeScreen extends StatelessWidget {
  final String detectedWord;
  final bool isListening;

  HomeScreen(this.detectedWord, this.isListening);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isListening ? Icons.mic : Icons.mic_off,
            size: 48,
            color: isListening ? Colors.green : Colors.red,
          ),
          SizedBox(height: 20),
          Text(
            "Status: ${isListening ? "Listening..." : "Not Listening"}",
            style: TextStyle(fontSize: 22),
          ),
          SizedBox(height: 20),
          Text(
            "Last Detected:",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          Text(
            detectedWord.isEmpty ? "Nothing yet" : detectedWord,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class DeviceScreen extends StatelessWidget {
  final List<String> devices;
  DeviceScreen(this.devices);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            "Connected Devices",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: devices.length,
            itemBuilder: (context, index) {
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: Icon(Icons.device_hub, size: 36),
                  title: Text(devices[index], style: TextStyle(fontSize: 18)),
                  trailing: Icon(Icons.wifi, color: Colors.green),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
