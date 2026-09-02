# RFID Access Control System

An embedded RFID-based access control prototype built using an **Arduino Mega 2560**, **RC522 RFID reader**, **LCD1602 display**, **servo motor**, LEDs, and buzzer.

The system reads an RFID card's unique identifier (UID), checks it against a predefined list of authorized cards, and controls a servo-based locking mechanism based on the authentication result.

## Overview

The project demonstrates the integration of:

* RFID identification
* UID-based authentication
* SPI communication
* Servo motor control
* LCD interfacing
* LED status indicators
* Audio feedback
* Serial debugging
* Embedded system control logic


## Features

* RFID card detection using RC522
* UID-based authentication
* Multiple authorized RFID cards
* Named authorized cards
* Servo-controlled locking mechanism
* Green LED for successful authentication
* Red LED for denied access
* Buzzer feedback
* LCD1602 status display
* Automatic relocking
* Serial Monitor debugging
* Modular helper functions for system control

## Hardware

| Component         | Purpose                              |
| ----------------- | ------------------------------------ |
| Arduino Mega 2560 | Main microcontroller                 |
| RC522 RFID Reader | Reads RFID cards/tags                |
| RFID cards/tags   | User authentication                  |
| Servo motor       | Simulates the door locking mechanism |
| LCD1602           | Displays system status               |
| Green LED         | Indicates authorized access          |
| Red LED           | Indicates denied access              |
| Buzzer            | Provides audio feedback              |
| Resistors         | LED current limiting                 |
| Breadboard        | Hardware prototyping                 |
| Jumper wires      | Circuit connections                  |

## Pin Configuration

### RC522 → Arduino Mega 2560

| RC522    | Arduino Mega |
| -------- | -----------: |
| SDA / SS |          D53 |
| SCK      |          D52 |
| MOSI     |          D51 |
| MISO     |          D50 |
| RST      |           D5 |
| 3.3V     |         3.3V |
| GND      |          GND |

> **Important:** The RC522 is powered from 3.3 V. Do not connect its power input directly to 5 V.

### Servo, LEDs and Buzzer

| Component    | Arduino Mega |
| ------------ | -----------: |
| Servo signal |           D6 |
| Green LED    |           D7 |
| Red LED      |           D8 |
| Buzzer       |           D9 |

### LCD1602 → Arduino Mega

The LCD is operated in **4-bit mode**.

| LCD1602 |     Arduino Mega |
| ------- | ---------------: |
| GND     |              GND |
| VDD     |               5V |
| V0      | Contrast control |
| RS      |              D22 |
| RW      |              GND |
| E       |              D23 |
| D4      |              D24 |
| D5      |              D25 |
| D6      |              D26 |
| D7      |              D27 |
| BLA     |               5V |
| BLK     |              GND |

LCD pins D0–D3 are not used.

## Authorized Cards

The current version contains two authorized RFID cards:

| Card       | UID           | Role       |
| ---------- | ------------- | ---------- |
| Blue Tag   | `C5 5E 97 3F` | Authorized |
| White Card | `43 5A 04 E2` | Authorized |

The card database is implemented using a C++ `struct`:

```cpp
struct AuthorizedCard {
  byte uid[4];
  const char* name;
};
```

Each card contains its UID and a corresponding name.

## Authentication Process

When an RFID card is detected, the RC522 reads its UID.

The Arduino then searches through the authorized-card database using the `findAuthorizedCard()` function.


## Authorized Access

When an authorized RFID card is detected:

1. The UID is printed to the Serial Monitor.
2. The UID is compared with the authorized-card database.
3. The LCD displays `ACCESS GRANTED`.
4. The name associated with the card is displayed.
5. The green LED turns on.
6. The buzzer produces one confirmation beep.
7. The servo moves to `90°`, representing the unlocked position.
8. After a short delay, the LCD displays the door status.
9. The door remains unlocked for 4 seconds.
10. The servo returns to `0°`, representing the locked position.
11. The LEDs are turned off.
12. The LCD returns to the ready screen.

### LCD Sequence

```text
RFID ACCESS
SCAN YOUR CARD
```

After an authorized card:

```text
ACCESS GRANTED
Blue Tag
```

Then:

```text
DOOR UNLOCKED
PLEASE ENTER
```

After the access period:

```text
RFID ACCESS
SCAN YOUR CARD
```

## Unauthorized Access

When a card is not found in the authorized-card database:

1. The UID is printed to the Serial Monitor.
2. The system reports `ACCESS DENIED`.
3. The LCD displays `ACCESS DENIED`.
4. The red LED turns on.
5. The buzzer produces two warning beeps.
6. The servo remains in the locked position.
7. After the warning sequence, the system returns to the ready state.

### LCD Sequence

```text
ACCESS DENIED
UNAUTHORIZED
```

## Timing

The system uses defined timing constants rather than scattering timing values throughout the program.

```cpp
const int BEEP_DURATION   = 200;
const int BEEP_PAUSE      = 150;
const int UNLOCK_DELAY    = 1000;
const int DOOR_OPEN_TIME  = 4000;
const int POST_READ_DELAY = 1000;
```

This makes the system behavior easier to understand and modify.

### Current Timing

| Event                         |  Duration |
| ----------------------------- | --------: |
| Confirmation/warning beep     |    200 ms |
| Pause between denial beeps    |    150 ms |
| Delay before unlocked display |  1 second |
| Door unlocked                 | 4 seconds |
| Delay after RFID transaction  |  1 second |

## Software Design

The program is written in **C++ for Arduino** and uses separate functions for different system responsibilities.

### LCD Functions

```cpp
showReadyScreen()
showGrantedScreen()
showDeniedScreen()
showUnlockedScreen()
```

These functions handle the LCD interface.

### Hardware Helper Functions

```cpp
beep()
setLEDs()
printUID()
```

These functions simplify control of the buzzer, LEDs, and Serial Monitor output.

### Card Authentication

```cpp
findAuthorizedCard()
```

This function searches the authorized-card database and returns the index of the matching card.

If no match is found, it returns:

```cpp
-1
```

This separates the authentication logic from the main program loop.

## Libraries

The project uses the following Arduino libraries:

* `SPI.h` — SPI communication
* `MFRC522.h` — RC522 RFID reader control
* `Servo.h` — Servo motor control
* `LiquidCrystal.h` — LCD1602 control

## Project Structure

```text
RFID-Access-Control-System/
│
├── src/
│   └── rfid_access_control\rfid_access_control.ino
│
├── docs/
│   ├── wiring-diagram.png
│   └── project-notes.md
│
├── images/
│   ├── prototype.jpg
│   ├── circuit.jpg
│   └── lcd-display.jpg
│
├── README.md
│
└── .gitignore
```

## Getting Started

### Requirements

* Arduino Mega 2560
* RC522 RFID reader
* RFID card/tag
* Servo motor
* LCD1602
* Green LED
* Red LED
* Buzzer
* Resistors
* Breadboard
* Jumper wires
* Arduino IDE

### Installation

1. Clone or download the repository.
2. Open the Arduino sketch:

```text
src/rfid_access_control.ino
```

3. Install the required libraries through the Arduino IDE Library Manager.
4. Connect the hardware according to the pin configuration.
5. Select:

```text
Board: Arduino Mega or Mega 2560
Processor: ATmega2560
```

6. Select the correct serial port.
7. Upload the program.
8. Open the Serial Monitor at **9600 baud**.
9. Scan an RFID card.

## Serial Monitor

The Serial Monitor provides debugging information such as:

```text
==============================
 RFID ACCESS CONTROL SYSTEM
==============================
Authorized cards:
- Blue Tag
- White Card

SYSTEM LOCKED
SCAN YOUR CARD
```

When a card is scanned, its UID is displayed:

```text
Card UID: C5 5E 97 3F
ACCESS GRANTED: Blue Tag
DOOR UNLOCKED
DOOR LOCKED
```

For an unauthorized card:

```text
Card UID: XX XX XX XX
ACCESS DENIED
UNKNOWN CARD
```

## Current Limitations

This project is an **embedded prototype** and is not intended to provide production-grade physical security.

Current limitations include:

* Authorized cards are hard-coded into the program.
* There is no persistent card storage.
* Changes to the authorized-card list require modifying and re-uploading the program.
* The servo is used to simulate a physical locking mechanism.
* There is no access-history database or event logging.
* Authentication currently relies on the RFID UID.
* There is no additional PIN, password, or multi-factor authentication.

## Future Improvements

Possible future development includes:

* Store authorized cards in EEPROM
* Add persistent card storage
* Add an administrator/master card
* Allow cards to be registered without modifying the source code
* Allow cards to be removed/revoked
* Add user management
* Add access logging
* Add timestamps to access events
* Add PIN-based authentication
* Add tamper detection
* Replace the servo prototype with a physical electronic lock
* Add a larger user interface
* Connect the system to a computer or mobile application
* Add remote monitoring
* Improve authentication security

## Learning Outcomes

This project provided practical experience with:

* Embedded C/C++ programming
* Arduino Mega 2560 development
* SPI communication
* RFID communication
* UID-based authentication
* Structs and arrays in C++
* Modular programming
* Digital input/output
* Servo motor control
* LCD interfacing
* Serial communication and debugging
* Hardware/software integration
* Embedded system timing
* Prototyping and hardware troubleshooting

## Author

**Dimakatso Ratabane**

Computer Science with Electronics

## License

This project is intended for educational and portfolio purposes.
