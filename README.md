<div align="center">

# 👓 Voice-to-Text Smart Glasses

**Live captions and call alerts for deaf and hard-of-hearing people**

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![ESP32](https://img.shields.io/badge/ESP32-Compatible-green.svg)
![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B.svg)
![Platform](https://img.shields.io/badge/platform-Android-brightgreen.svg)

[Features](#-features) • [Hardware](#-hardware) • [Setup](#-quick-start) • [Usage](#-usage) • [Troubleshooting](#-troubleshooting)

<img width="375" alt="Finished smart glasses" src="https://github.com/user-attachments/assets/35b87477-3d22-4765-99d9-d830cf9c250a" />

</div>

---

## 💡 How It Works

**🗣️ Speech** → **📱 Flutter app** → **📶 WiFi** → **🔲 ESP32** → **👓 OLED display**

The phone recognizes speech and sends the text to the glasses over the ESP32's own WiFi network.

<img width="790" alt="System architecture" src="https://github.com/user-attachments/assets/5bdcf777-fabb-4450-abf7-37296db8e2b8" />

## ✨ Features

| Feature | What you get |
|:--|:--|
| 🎙️ **Live captions** | Speech shown as text, with automatic restart after timeouts |
| 📞 **Call alerts** | Incoming caller number shown on the glasses |
| ↔️ **Smart text layout** | Short messages centered, long messages scroll |
| 🌗 **Themes** | Dark and light mode in the app |
| 📟 **Device management** | View connected ESP32 devices |

## 🛠️ Hardware

| Part | Specification |
|:--|:--|
| Microcontroller | ESP32 development board |
| Display | SSD1306 OLED, 128×64, I2C |
| Power | 3.7 V Li-ion battery with TP4056 charger |
| Frame | Glasses frame for mounting |
| Phone | Android 6.0+ with WiFi |

### Wiring

| OLED | ESP32 |
|:--|:--|
| VCC | 3.3V |
| GND | GND |
| SCL | GPIO 22 |
| SDA | GPIO 21 |

<img width="830" alt="Wiring diagram" src="https://github.com/user-attachments/assets/46afbfa1-350b-44e3-8910-9dbedab4b980" />

> [!IMPORTANT]
> The TP4056 only charges the battery. Check that your board and wiring give the ESP32 a suitable, protected supply.

## 🚀 Quick Start

### 1. Flash the ESP32

1. Install the Arduino IDE and ESP32 board support.
2. Install **Adafruit GFX**, **Adafruit SSD1306**, **ESPAsyncWebServer** and **AsyncTCP**.
3. Select **ESP32 Dev Module** and upload `esp32_smart_glasses.ino`.

### 2. Run the app

```bash
git clone <your-repository-url>
cd <project-folder>
flutter pub get
flutter run
```

### 3. Connect

| Setting | Value |
|:--|:--|
| Network | `ESP32_AP` |
| Password | `12345678` |
| Glasses IP | `192.168.1.1` |

> [!WARNING]
> Change the default password before everyday use.

## 📖 Usage

1. Power on the glasses.
2. Connect your phone to `ESP32_AP`.
3. Open the app and allow microphone and phone permissions.
4. Speak near the phone. The text appears on the glasses.

## 🔧 Configuration

**WiFi name and password** (ESP32):

```cpp
const char *ssid = "YourNetworkName";
const char *password = "YourPassword";
```

**Scroll speed** (ESP32):

```cpp
x -= 2;    // Larger step = faster
delay(50); // Longer delay = slower
```

**Sending text** (Flutter). This encodes characters such as `&` and `#` safely:

```dart
final uri = Uri.http('192.168.1.1', '/', {'message': message});
```

**Speech timing** (Flutter):

```dart
listenFor: Duration(minutes: 10),
pauseFor: Duration(seconds: 3),
```

Android may stop listening sooner than these values.

## ⚠️ Limitations

- Speech recognition may need internet, which `ESP32_AP` does not provide.
- Words can be missed while recognition restarts.
- Noise and overlapping speakers reduce accuracy.
- Phone calls show alerts only, not captions of the conversation.

## 🐛 Troubleshooting

| Problem | Try this |
|:--|:--|
| Glasses not connecting | Join `ESP32_AP`, then restart the ESP32. If it still fails, turn mobile data off as a test. |
| Blank display | Check wiring and the I2C address (usually `0x3C`). |
| Speech not recognized | Check microphone permission and internet access. |
| Crash on incoming call | Check phone permissions and `telephony` package compatibility. |
| Text not scrolling | Check the text is wider than 128 px and `display.display()` is called. |

## 🗺️ Roadmap

- [ ] Bluetooth connectivity
- [ ] Offline speech recognition
- [ ] Multi-language support
- [ ] Adjustable font size
- [ ] Battery level indicator
- [ ] Message history

## 🤝 Contributing

Fork the repository, create a feature branch, commit your changes and open a pull request.

## 📄 License

MIT. See `LICENSE`.
