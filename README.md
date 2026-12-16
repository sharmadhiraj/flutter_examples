# Flutter Examples

Small, copy-paste Flutter examples for common tasks: network calls, JSON parsing, dialogs, app bars, WebView, location and more. One screen per example, running on Android, iOS and web.

**Live demo: https://sharmadhiraj.github.io/flutter_examples/**

## Examples

### Network and JSON

<table width="100%">
<tr><th width="25%" align="left">Example</th><th width="45%" align="left">What it shows</th><th width="30%" align="left">Source</th></tr>
<tr><td>Network Call Example</td><td>Network call with progress, error, retry and reload</td><td><a href="lib/features/network/network_example_screen.dart"><code>network_example_screen.dart</code></a></td></tr>
<tr><td>Network Call On Button Click</td><td>Start a network request when a button is pressed</td><td><a href="lib/features/network/post_on_button_click_screen.dart"><code>post_on_button_click_screen.dart</code></a></td></tr>
<tr><td>Pull To Refresh</td><td>Refresh a screen by pulling the list down</td><td><a href="lib/features/network/pull_to_refresh_screen.dart"><code>pull_to_refresh_screen.dart</code></a></td></tr>
<tr><td>Multiple Network Requests</td><td>Combine several requests into one Future and FutureBuilder</td><td><a href="lib/features/network/multiple_requests_screen.dart"><code>multiple_requests_screen.dart</code></a></td></tr>
<tr><td>Weather</td><td>Parse a nested JSON forecast into a list</td><td><a href="lib/features/network/weather_screen.dart"><code>weather_screen.dart</code></a></td></tr>
<tr><td>Dynamic Key JSON</td><td>Parse JSON whose keys are data, such as ids</td><td><a href="lib/features/network/dynamic_key_json_screen.dart"><code>dynamic_key_json_screen.dart</code></a></td></tr>
</table>

### App bars and theming

<table width="100%">
<tr><th width="25%" align="left">Example</th><th width="45%" align="left">What it shows</th><th width="30%" align="left">Source</th></tr>
<tr><td>AppBar With Text Menu</td><td>Text next to the icon buttons in an AppBar</td><td><a href="lib/features/appbar/app_bar_with_text_menu_screen.dart"><code>app_bar_with_text_menu_screen.dart</code></a></td></tr>
<tr><td>DropDown In AppBar</td><td>A dropdown button as the AppBar title</td><td><a href="lib/features/appbar/dropdown_app_bar_screen.dart"><code>dropdown_app_bar_screen.dart</code></a></td></tr>
<tr><td>Sliver AppBar With TabBar</td><td>Collapsing SliverAppBar with a pinned TabBar</td><td><a href="lib/features/appbar/sliver_app_bar_tabs_screen.dart"><code>sliver_app_bar_tabs_screen.dart</code></a></td></tr>
<tr><td>Custom AppBar Theme</td><td>Give one screen its own AppBar colors</td><td><a href="lib/features/theming/custom_app_bar_theme_screen.dart"><code>custom_app_bar_theme_screen.dart</code></a></td></tr>
<tr><td>Color Utils</td><td>Hex code to Color, MaterialColor and a theme from one color</td><td><a href="lib/features/theming/color_utils_screen.dart"><code>color_utils_screen.dart</code></a></td></tr>
</table>

### Dialogs and feedback

<table width="100%">
<tr><th width="25%" align="left">Example</th><th width="45%" align="left">What it shows</th><th width="30%" align="left">Source</th></tr>
<tr><td>Alert Dialog</td><td>Show an alert dialog on button click</td><td><a href="lib/features/feedback/alert_dialog_screen.dart"><code>alert_dialog_screen.dart</code></a></td></tr>
<tr><td>Custom Dialog</td><td>A dialog with your own content, here a progress message</td><td><a href="lib/features/feedback/custom_dialog_screen.dart"><code>custom_dialog_screen.dart</code></a></td></tr>
<tr><td>SnackBar</td><td>Show a SnackBar on button press</td><td><a href="lib/features/feedback/snackbar_screen.dart"><code>snackbar_screen.dart</code></a></td></tr>
<tr><td>Floating Action Button</td><td>A floating action button that shows a SnackBar</td><td><a href="lib/features/feedback/fab_screen.dart"><code>fab_screen.dart</code></a></td></tr>
</table>

### Navigation

<table width="100%">
<tr><th width="25%" align="left">Example</th><th width="45%" align="left">What it shows</th><th width="30%" align="left">Source</th></tr>
<tr><td>List Detail</td><td>Open a detail screen from a list item</td><td><a href="lib/features/navigation/list_detail_screen.dart"><code>list_detail_screen.dart</code></a></td></tr>
<tr><td>Reload State On Resume</td><td>Update the first screen when the second one is closed</td><td><a href="lib/features/navigation/reload_state_on_resume_screen.dart"><code>reload_state_on_resume_screen.dart</code></a></td></tr>
<tr><td>Splash Screen</td><td>A timed splash screen that replaces itself</td><td><a href="lib/features/navigation/splash_screen.dart"><code>splash_screen.dart</code></a></td></tr>
<tr><td>Bottom Navigation Icon Size</td><td>Change the icon size of a BottomNavigationBar</td><td><a href="lib/features/navigation/bottom_nav_icon_size_screen.dart"><code>bottom_nav_icon_size_screen.dart</code></a></td></tr>
</table>

### Layout

<table width="100%">
<tr><th width="25%" align="left">Example</th><th width="45%" align="left">What it shows</th><th width="30%" align="left">Source</th></tr>
<tr><td>Grid View</td><td>A responsive grid of network images</td><td><a href="lib/features/layout/grid_view_screen.dart"><code>grid_view_screen.dart</code></a></td></tr>
<tr><td>Card Stack</td><td>Overlapping cards using Stack and Positioned</td><td><a href="lib/features/layout/card_stack_screen.dart"><code>card_stack_screen.dart</code></a></td></tr>
<tr><td>Expansion Tiles</td><td>Multilevel expansion tiles built from a tree</td><td><a href="lib/features/layout/expansion_tiles_screen.dart"><code>expansion_tiles_screen.dart</code></a></td></tr>
</table>

### WebView, location and storage

<table width="100%">
<tr><th width="25%" align="left">Example</th><th width="45%" align="left">What it shows</th><th width="30%" align="left">Source</th></tr>
<tr><td>Web View</td><td>A WebView with an open in browser button</td><td><a href="lib/features/webview/web_view_screen.dart"><code>web_view_screen.dart</code></a></td></tr>
<tr><td>Web View With Back</td><td>A WebView whose back button follows the page history</td><td><a href="lib/features/webview/web_view_back_screen.dart"><code>web_view_back_screen.dart</code></a></td></tr>
<tr><td>Location</td><td>Ask for permission and read the current position</td><td><a href="lib/features/location/location_screen.dart"><code>location_screen.dart</code></a></td></tr>
<tr><td>Save Custom Object</td><td>Store a custom object in Shared Preferences as JSON</td><td><a href="lib/features/storage/save_custom_object_screen.dart"><code>save_custom_object_screen.dart</code></a></td></tr>
</table>

## Run it

```sh
git clone https://github.com/sharmadhiraj/flutter_examples.git
cd flutter_examples
flutter pub get
flutter run
```

Needs a current stable Flutter (Dart 3.13 or newer). Pick Android, iOS or Chrome as the device.

<table width="100%">
<tr><th width="25%" align="left">Platform</th><th width="75%" align="left">Notes</th></tr>
<tr><td>Android</td><td>All examples. Location asks for permission at runtime.</td></tr>
<tr><td>iOS</td><td>All examples. Location shows the usage text from <code>Info.plist</code>.</td></tr>
<tr><td>Web</td><td>All examples except the two WebView ones, which show an "Open In Browser" button instead (<code>webview_flutter</code> has no web support).</td></tr>
</table>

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

---

Built by Dhiraj Sharma, a mobile developer who has worked with Flutter since its early days and is now exploring AI for development. Let's connect on
[LinkedIn](https://www.linkedin.com/in/dhiraj-sharma-84b7ba138/).
