# AI Development Rules

## Tech Stack

- Flutter framework for cross-platform mobile development
- Dart programming language
- Provider for state management
- RESTful APIs for backend communication
- Shared Preferences for local data storage
- Google Fonts for typography
- Cupertino Icons and custom SVG icons for UI elements
- HTTP package for network requests
- Intl package for internationalization and date formatting
- Table Calendar for calendar functionality

## Library Usage Rules

1. **State Management**: Use Provider exclusively for application state management. Avoid other solutions like Bloc or Riverpod.

2. **UI Components**: Prefer built-in Flutter widgets over third-party UI libraries. For charts, use fl_chart only.

3. **Networking**: Use the http package for all API communications. Do not use dio or other HTTP clients.

4. **Local Storage**: Use shared_preferences for simple key-value storage. Avoid other local storage solutions.

5. **Date Handling**: Use intl package for date formatting and internationalization needs.

6. **Calendar Features**: Use table_calendar for all calendar-related UI components.

7. **Image Handling**: Use image_picker for selecting images from device. For displaying SVG images, use flutter_svg.

8. **Animations**: Use lottie for complex animations. For simple animations, prefer built-in Flutter animation widgets.

9. **Fonts**: Use google_fonts for all custom font requirements.

10. **Utilities**: Use url_launcher for opening URLs. Use shimmer for loading skeletons.

## Additional Guidelines

- Always follow Flutter's official widget testing practices
- Maintain consistent code formatting using flutter_lints
- Use assets directory for all static resources (images, animations, icons)
- Follow Material Design principles for UI components
- Keep business logic separate from UI components
- Use constants files for app-wide values like colors and themes