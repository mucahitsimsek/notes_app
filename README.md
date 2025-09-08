# Note-Taking App

This project is a **Flutter**-based note-taking application. It is built based on the [Figma design](https://www.figma.com/design/aoYzrHVBueEe7Y2HUI1PBy/Note-taking-App-UX-UI-Design--Community-?node-id=18-4555&t=aIT18J6HbGaThq8Z-0) and follows an **offline-first approach** to enhance user experience.

---

## Features

- Create, update, and delete notes  
- Filter notes by categories  
- Offline-first data management (local storage + synchronization)  
- Remote backend synchronization  
- API connection via NGrok  
- Token-based user authentication  

---

## Project Structure
```bash
lib/
├── feature/
│   └── ... (UI and ViewModel structures)
├── product/
│   ├── data/
│   │   ├── manager/         # Network and local client managers
│   │   ├── models/          # Local and remote data models
│   │   └── repositories/    # Locale and Remote repository layers
│   ├── state/               # Bloc and Cubit state management
│   └── utils/               # Mapper, mixin, helper, constants
├── bootstrap.dart           # App initialization and dependency injection
└── main.dart                # Application entry point
```

- **feature/**: Contains UI screens, ViewModels, and state management.  
- **product/**: Business layer, data models, repositories, and helper classes.  
- **bootstrap.dart**: Handles dependency injection and app initialization.  
- **main.dart**: Entry point for the Flutter application.  

---

## Dependencies and Usage

- **GetIt** and **Injectable**: Dependency injection  
- **Hive**: Offline data storage  
- **Vexana**: Network and API communication  
- **EasyLocalization**: Multi-language support  
- **Bloc/Cubit**: State management  

### URL and API

- All URL information is stored in the `urls_config.dart` file.  
- API connections are made via NGrok, and all environment variables are managed on the backend.  
- User requests are authenticated with **tokens**.  

---

## Installation and Running

1. Clone the repository:

```bash
git clone <repo-url>
cd note-taking-app
```

2. Install dependencies:
```bash
make deep-clean
```

3. Initialize Hive and other setup:
```dart
await Hive.initFlutter();
await InjectItems.appLocalRepository.init();
await InjectItems.productNetworkManager.init(InjectItems.appLocalRepository);
await InjectItems.notebookRepository.init();
```

4. Run the application:
```bash
fvm flutter run
```


## Design Reference

The app design is based on [Figma design](https://www.figma.com/design/aoYzrHVBueEe7Y2HUI1PBy/Note-taking-App-UX-UI-Design--Community-?node-id=18-4555&t=aIT18J6HbGaThq8Z-0) and follows the full UI/UX flow from the design.
