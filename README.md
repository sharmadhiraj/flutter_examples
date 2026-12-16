# Flutter Examples

Small, copy-paste Flutter examples for common tasks: network calls, JSON parsing, dialogs, app bars, WebView, location and more. One screen per example, running on Android, iOS and web.

**Live demo: https://sharmadhiraj.github.io/flutter_examples/**

## Examples

### Network and JSON

| Example | What it shows | Source |
|---|---|---|
| Network Call Example | Network call with progress, error, retry and reload | [`lib/features/network/network_example_screen.dart`](lib/features/network/network_example_screen.dart) |
| Network Call On Button Click | Start a network request when a button is pressed | [`lib/features/network/post_on_button_click_screen.dart`](lib/features/network/post_on_button_click_screen.dart) |
| Pull To Refresh | Refresh a screen by pulling the list down | [`lib/features/network/pull_to_refresh_screen.dart`](lib/features/network/pull_to_refresh_screen.dart) |
| Multiple Network Requests | Combine several requests into one Future and FutureBuilder | [`lib/features/network/multiple_requests_screen.dart`](lib/features/network/multiple_requests_screen.dart) |
| Weather | Parse a nested JSON forecast into a list | [`lib/features/network/weather_screen.dart`](lib/features/network/weather_screen.dart) |
| Dynamic Key JSON | Parse JSON whose keys are data, such as ids | [`lib/features/network/dynamic_key_json_screen.dart`](lib/features/network/dynamic_key_json_screen.dart) |

### App bars and theming

| Example | What it shows | Source |
|---|---|---|
| AppBar With Text Menu | Text next to the icon buttons in an AppBar | [`lib/features/appbar/app_bar_with_text_menu_screen.dart`](lib/features/appbar/app_bar_with_text_menu_screen.dart) |
| DropDown In AppBar | A dropdown button as the AppBar title | [`lib/features/appbar/dropdown_app_bar_screen.dart`](lib/features/appbar/dropdown_app_bar_screen.dart) |
| Sliver AppBar With TabBar | Collapsing SliverAppBar with a pinned TabBar | [`lib/features/appbar/sliver_app_bar_tabs_screen.dart`](lib/features/appbar/sliver_app_bar_tabs_screen.dart) |
| Custom AppBar Theme | Give one screen its own AppBar colors | [`lib/features/theming/custom_app_bar_theme_screen.dart`](lib/features/theming/custom_app_bar_theme_screen.dart) |
| Color Utils | Hex code to Color, MaterialColor and a theme from one color | [`lib/features/theming/color_utils_screen.dart`](lib/features/theming/color_utils_screen.dart) |

### Dialogs and feedback

| Example | What it shows | Source |
|---|---|---|
| Alert Dialog | Show an alert dialog on button click | [`lib/features/feedback/alert_dialog_screen.dart`](lib/features/feedback/alert_dialog_screen.dart) |
| Custom Dialog | A dialog with your own content, here a progress message | [`lib/features/feedback/custom_dialog_screen.dart`](lib/features/feedback/custom_dialog_screen.dart) |
| SnackBar | Show a SnackBar on button press | [`lib/features/feedback/snackbar_screen.dart`](lib/features/feedback/snackbar_screen.dart) |
| Floating Action Button | A floating action button that shows a SnackBar | [`lib/features/feedback/fab_screen.dart`](lib/features/feedback/fab_screen.dart) |

### Navigation

| Example | What it shows | Source |
|---|---|---|
| List Detail | Open a detail screen from a list item | [`lib/features/navigation/list_detail_screen.dart`](lib/features/navigation/list_detail_screen.dart) |
| Reload State On Resume | Update the first screen when the second one is closed | [`lib/features/navigation/reload_state_on_resume_screen.dart`](lib/features/navigation/reload_state_on_resume_screen.dart) |
| Splash Screen | A timed splash screen that replaces itself | [`lib/features/navigation/splash_screen.dart`](lib/features/navigation/splash_screen.dart) |
| Bottom Navigation Icon Size | Change the icon size of a BottomNavigationBar | [`lib/features/navigation/bottom_nav_icon_size_screen.dart`](lib/features/navigation/bottom_nav_icon_size_screen.dart) |

### Layout

| Example | What it shows | Source |
|---|---|---|
| Grid View | A responsive grid of network images | [`lib/features/layout/grid_view_screen.dart`](lib/features/layout/grid_view_screen.dart) |
| Card Stack | Overlapping cards using Stack and Positioned | [`lib/features/layout/card_stack_screen.dart`](lib/features/layout/card_stack_screen.dart) |
| Expansion Tiles | Multilevel expansion tiles built from a tree | [`lib/features/layout/expansion_tiles_screen.dart`](lib/features/layout/expansion_tiles_screen.dart) |

### WebView, location and storage

| Example | What it shows | Source |
|---|---|---|
| Web View | A WebView with an open in browser button | [`lib/features/webview/web_view_screen.dart`](lib/features/webview/web_view_screen.dart) |
| Web View With Back | A WebView whose back button follows the page history | [`lib/features/webview/web_view_back_screen.dart`](lib/features/webview/web_view_back_screen.dart) |
| Location | Ask for permission and read the current position | [`lib/features/location/location_screen.dart`](lib/features/location/location_screen.dart) |
| Save Custom Object | Store a custom object in Shared Preferences as JSON | [`lib/features/storage/save_custom_object_screen.dart`](lib/features/storage/save_custom_object_screen.dart) |

## Run it

```sh
git clone https://github.com/sharmadhiraj/flutter_examples.git
cd flutter_examples
flutter pub get
flutter run
```

Needs a current stable Flutter (Dart 3.13 or newer). Pick Android, iOS or Chrome as the device.

| Platform | Notes |
|---|---|
| Android | All examples. Location asks for permission at runtime. |
| iOS | All examples. Location shows the usage text from `Info.plist`. |
| Web | All examples except the two WebView ones, which show an "Open In Browser" button instead (`webview_flutter` has no web support). |

## Project layout

```
lib/
  main.dart            runApp only
  data/                example list, API paths and calls, Shared Preferences store
  models/              plain data classes with fromJson and parseList
  features/<area>/     one folder per area, one file per example screen
  widgets/             widgets shared by several examples (FutureContent, ExampleButton, ...)
test/                  model tests and a 320 dp, large text smoke test for every example
```

To add an example: create `features/<area>/<name>_screen.dart`, then add an `Example` entry to `lib/data/examples.dart`.

## History

The first examples date from 2018 and the collection has followed each Flutter and Dart release since. See the [changelog](CHANGELOG.md).

## Data sources

The network examples call free, keyless APIs: [JSONPlaceholder](https://jsonplaceholder.typicode.com), [Random User](https://randomuser.me), [Open-Meteo](https://open-meteo.com) and [Picsum](https://picsum.photos).

## For LLMs

See [llms.txt](llms.txt) for a short, machine-readable summary of this repository.

## License

[MIT](LICENSE)
