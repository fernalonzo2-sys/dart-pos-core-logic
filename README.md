# Dart POS Core - Inventory & Exchange Rate Logic

This project is a Work-In-Progress (WIP) transition of a Point of Sale (POS) system from Python to Dart. It serves as the functional core for a future cross-platform Flutter application.

## 🎯 Current Status: Logical Core
- **Dynamic Exchange Rate:** Fetches the official BCV rate via API with an automatic fallback to manual input if the connection fails.
- **JSON Inventory System:** Implements a Data Class (`Inventario`) with factory constructors to map local JSON data into typed Dart objects.
- **Cart Management:** Core functions to handle item selection and cart population.
- **Asynchronous Flow:** Full use of `Future/Await` for non-blocking I/O operations.

## 🛠️ Roadmap (Engineering Goals)
- [ ] Complete JSON inventory structure.
- [ ] Implement a persistent Invoice/Billing database system.
- [ ] User authentication and storage.
- [ ] Build a cross-platform UI (Mobile, Web, Windows) using Flutter.

## 🚀 How to Run
1. Ensure you have the Dart SDK installed.
2. Clone the repository.
3. Run `dart pub get` to install dependencies.
4. Run the main file:
   ```bash
   dart bin/main.dart