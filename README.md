# PicoTrack – Smart IoT GPS Tracking System

A cellular-based asset monitoring system built using Raspberry Pi Pico, GPS, GSM, and a custom Flutter Android application.

---

## Project Overview

PicoTrack is a low-cost IoT GPS tracking system designed to overcome the limitations of commercial tracking solutions. The system collects real-time GPS data and transmits it over GSM to a cloud dashboard, which is then visualized in a custom Android application.

---

## Problem Statement

Commercial GPS trackers:
- Require expensive monthly subscriptions
- Use proprietary systems that restrict user data access
- Fail in areas with unstable internet connectivity

---

## Our Solution

- Open-source hardware (RP2040 – Raspberry Pi Pico)
- Hybrid connectivity:
  - GPRS for telemetry
  - SMS for emergency control
- Custom Flutter Android app
- Cloud telemetry via Ubidots
- Firebase Authentication for secure access

---

## System Architecture

### Hardware Layer
- Raspberry Pi Pico (RP2040)
- Neo-6M GPS Module
- SIM800L GSM Module

### Firmware Layer
- C++ (Arduino IDE)
- MicroPython (Thonny)
- UART communication
- AT command parsing
- NMEA sentence decoding

### Application Layer
- Flutter (Dart) Android App
- Firebase Authentication
- Ubidots Cloud Integration
- WebView dashboard integration

---

## App Features

- Secure Login (Firebase Auth)
- Live GPS Tracking
- Telemetry Visualization
- Trip History
- Real-time Status Monitoring

---

##  Hardware Logic

- GPS communicates via UART
- Pico parses `$GPGGA` NMEA sentences
- Data sent via SIM800L GSM module
- LED indicators:
  -  Red: HTTP send failed
  -  Yellow: GPS OK, same coordinates
  -  Green: GPS OK, new coordinates sent

---

##  How to Run the Android App

1. Install Flutter SDK
2. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/pico_tracker.git
3. Navigate to project:
   ```bash
   cd pico_tracker
   
4. Install dependencies:
   ```bash
   flutter pub get
 
5. Run the app::
   ```bash
   flutter run
