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
