# 🎧 Voice-to-Text Smart Glasses for Deaf People

> **An innovative assistive technology that converts speech and phone calls into real-time visual text using ESP32 and Flutter**

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![ESP32](https://img.shields.io/badge/ESP32-Compatible-green.svg)
![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B.svg)
![Platform](https://img.shields.io/badge/platform-Android-brightgreen.svg)

## 📋 Overview

This project provides an affordable, real-time communication solution for deaf and hard-of-hearing individuals by converting spoken words and incoming phone calls into visual text displayed on smart glasses. The system uses speech recognition on a Flutter mobile app and transmits the text wirelessly to ESP32-powered smart glasses with an OLED display.

### ✨ Key Features

- **Real-time Speech-to-Text Conversion**: Continuous voice recognition with automatic restart functionality
- **Incoming Call Notifications**: Displays caller information directly on the glasses
- **Scrolling Text Display**: Automatically scrolls long messages for better readability
- **Low Latency Communication**: Direct WiFi connection between phone and glasses
- **Dark/Light Mode**: Theme toggle for comfortable viewing in different environments
- **Device Management**: Track and manage connected ESP32 devices

## 🛠️ Hardware Requirements

| Component | Specification |
|:----------|:--------------|
| **Microcontroller** | ESP32 Development Board |
| **Display** | SSD1306 OLED Display (128x64) |
| **Connection** | I2C Wires (SDA/SCL) |
| **Power** | 3.7V Li-ion Battery Pack |
| **Frame** | Glasses Frame for mounting |
| **Mobile Device** | Android 6.0+ with WiFi |
| **Battery Charger** | TP4056 Charge controller |

## 📱 Software Stack

### Mobile App

| Component | Technology |
|:----------|:-----------|
| **Framework** | Flutter 3.0+ |
| **Language** | Dart |
| **Speech Recognition** | `speech_to_text` |
| **HTTP Client** | `http` |
| **Call Detection** | `telephony` |
| **Permissions** | `permission_handler` |

### ESP32 Firmware

| Component | Library |
|:----------|:--------|
| **Graphics** | Adafruit_GFX |
| **Display Driver** | Adafruit_SSD1306 |
| **WiFi** | WiFi (AP Mode) |
| **Web Server** | ESPAsyncWebServer |
| **Async TCP** | AsyncTCP |

## 🚀 Getting Started

### ESP32 Setup

**1. Install Arduino IDE** and add ESP32 board support

**2. Install Required Libraries:**
Tools → Manage Libraries → Search and Install:

- Adafruit GFX Library
- Adafruit SSD1306
- ESPAsyncWebServer
- AsyncTCP


**3. Hardware Connections:**

| SSD1306 OLED | ESP32 Pin |
|:-------------|:----------|
| VCC | 3.3V |
| GND | GND |
| SCL | GPIO 22 |
| SDA | GPIO 21 |

<img width="830" height="455" alt="image" src="https://github.com/user-attachments/assets/46afbfa1-350b-44e3-8910-9dbedab4b980" />



**4. Upload the Code:**
- Connect ESP32 via USB
- Select board: "ESP32 Dev Module"
- Upload the provided `esp32_smart_glasses.ino`

**5. WiFi Configuration:**
- **Network Name**: `ESP32_AP`
- **Password**: `12345678`
- **Static IP**: `192.168.1.1`


**4. Configure Permissions** (already set in AndroidManifest.xml):
- ✅ Microphone access
- ✅ Phone state access
- ✅ Internet access

**5. Run the App:**
'''bash 
flutter run
'''



## 📖 Usage

### Initial Setup
1. Power on the ESP32 smart glasses
2. Connect your phone to WiFi network `ESP32_AP` (password: `12345678`)
3. Launch the Flutter app
4. Grant microphone and phone permissions when prompted

### Normal Operation
1. The app automatically starts listening for speech
2. Speak naturally near your phone's microphone
3. Recognized text appears instantly on the OLED display
4. Long messages automatically scroll across the screen
5. Incoming calls display "CALLING..." with caller information

### Navigation
- **Home Tab**: View listening status and last detected speech
- **Devices Tab**: Monitor connected ESP32 devices
- **Theme Toggle**: Switch between dark and light modes

## 🔧 Configuration

### Customizing ESP32 Settings

**Change WiFi Credentials** (in ESP32 code):

- const char *ssid = "YourNetworkName";
- const char *password = "YourPassword";


**Adjust Scroll Speed** (in ESP32 code):
'''bash
x -= 2; // Decrease for slower, increase for faster
delay(50); // Increase for slower, decrease for faster
'''


### Customizing Flutter App

**Change ESP32 IP Address** (in Flutter code):
'''bash
Uri.parse('http://YOUR_ESP32_IP/?message=$message')
'''


**Adjust Speech Recognition Settings:**
'''bash
listenFor: Duration(minutes: 10), // Max listening duration
pauseFor: Duration(seconds: 3), // Pause before stopping
''' 


## 🎯 Features in Detail

### Continuous Speech Recognition
The app uses a sophisticated restart mechanism to maintain 24/7 listening capability:
- ✅ Automatic restart on speech timeout
- ✅ Error recovery with 500ms delay
- ✅ Periodic 5-minute refresh for stability

### Call Detection
Real-time phone state monitoring displays caller information instantly:
- 📞 Incoming call: Shows "INCOMING_CALL" + number
- 📵 Call ended: Shows "CALL_ENDED"
- ❓ Unknown numbers: Shows "Unknown"

### Text Scrolling Algorithm
Smart text handling based on content length:
- 📏 Short text: Centered display
- ↔️ Long text: Smooth left-to-right scrolling
- 📐 Automatic bounds calculation

## 🤝 Contributing

Contributions are welcome! This project aims to improve accessibility for the deaf community.

### How to Contribute
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Ideas for Enhancement
- [ ] Bluetooth connectivity option
- [ ] Multi-language support
- [ ] Gesture control integration
- [ ] Battery level indicator
- [ ] Message history storage
- [ ] Adjustable font sizes
- [ ] Voice profiles for multiple speakers
- [ ] Offline speech recognition

## 🐛 Troubleshooting

| Problem | Solution |
|:--------|:---------|
| **ESP32 Not Connecting** | Verify WiFi credentials, ensure phone is connected to `ESP32_AP`, check IP is `192.168.1.1`, restart ESP32 |
| **No Text on Display** | Confirm OLED connections (SDA/SCL on GPIO 21/22), check I2C address is `0x3C`, verify display init in Serial Monitor |
| **Speech Recognition Not Working** | Grant microphone permissions, test microphone in other apps, check internet connection, restart Flutter app |
| **App Crashes on Call** | Enable phone permissions in app settings, update telephony package, check Android version (min API 23) |
| **Text Not Scrolling** | Verify message length > 128px, check scroll speed settings, ensure display.display() is called |

## 📊 System Architecture

<img width="790" height="471" alt="image" src="https://github.com/user-attachments/assets/5bdcf777-fabb-4450-abf7-37296db8e2b8" />

## Final Product 
<img width="375" height="324" alt="image" src="https://github.com/user-attachments/assets/35b87477-3d22-4765-99d9-d830cf9c250a" />

