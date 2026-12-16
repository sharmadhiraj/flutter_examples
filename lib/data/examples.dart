import 'package:flutter_examples/features/appbar/app_bar_with_text_menu_screen.dart';
import 'package:flutter_examples/features/appbar/dropdown_app_bar_screen.dart';
import 'package:flutter_examples/features/appbar/sliver_app_bar_tabs_screen.dart';
import 'package:flutter_examples/features/feedback/alert_dialog_screen.dart';
import 'package:flutter_examples/features/feedback/custom_dialog_screen.dart';
import 'package:flutter_examples/features/feedback/fab_screen.dart';
import 'package:flutter_examples/features/feedback/snackbar_screen.dart';
import 'package:flutter_examples/features/layout/card_stack_screen.dart';
import 'package:flutter_examples/features/layout/expansion_tiles_screen.dart';
import 'package:flutter_examples/features/layout/grid_view_screen.dart';
import 'package:flutter_examples/features/location/location_screen.dart';
import 'package:flutter_examples/features/navigation/bottom_nav_icon_size_screen.dart';
import 'package:flutter_examples/features/navigation/list_detail_screen.dart';
import 'package:flutter_examples/features/navigation/reload_state_on_resume_screen.dart';
import 'package:flutter_examples/features/navigation/splash_screen.dart';
import 'package:flutter_examples/features/network/dynamic_key_json_screen.dart';
import 'package:flutter_examples/features/network/multiple_requests_screen.dart';
import 'package:flutter_examples/features/network/network_example_screen.dart';
import 'package:flutter_examples/features/network/post_on_button_click_screen.dart';
import 'package:flutter_examples/features/network/pull_to_refresh_screen.dart';
import 'package:flutter_examples/features/network/weather_screen.dart';
import 'package:flutter_examples/features/storage/save_custom_object_screen.dart';
import 'package:flutter_examples/features/theming/color_utils_screen.dart';
import 'package:flutter_examples/features/theming/custom_app_bar_theme_screen.dart';
import 'package:flutter_examples/features/webview/web_view_back_screen.dart';
import 'package:flutter_examples/features/webview/web_view_screen.dart';
import 'package:flutter_examples/models/example.dart';

final List<Example> examples = [
  Example(
    title: "Network Call Example",
    description: "Network call with progress, error, retry and reload",
    category: ExampleCategory.network,
    builder: (_) => const NetworkExampleScreen(),
  ),
  Example(
    title: "Network Call On Button Click",
    description: "Start a network request when a button is pressed",
    category: ExampleCategory.network,
    builder: (_) => const PostOnButtonClickScreen(),
  ),
  Example(
    title: "Pull To Refresh",
    description: "Refresh a screen by pulling the list down",
    category: ExampleCategory.network,
    builder: (_) => const PullToRefreshScreen(),
  ),
  Example(
    title: "Multiple Network Requests",
    description: "Combine several requests into one Future and FutureBuilder",
    category: ExampleCategory.network,
    builder: (_) => const MultipleRequestsScreen(),
  ),
  Example(
    title: "Weather",
    description: "Parse a nested JSON forecast into a list",
    category: ExampleCategory.network,
    builder: (_) => const WeatherScreen(),
  ),
  Example(
    title: "Dynamic Key JSON",
    description: "Parse JSON whose keys are data, such as ids",
    category: ExampleCategory.network,
    builder: (_) => const DynamicKeyJsonScreen(),
  ),
  Example(
    title: "AppBar With Text Menu",
    description: "Text next to the icon buttons in an AppBar",
    category: ExampleCategory.appBars,
    builder: (_) => const AppBarWithTextMenuScreen(),
  ),
  Example(
    title: "DropDown In AppBar",
    description: "A dropdown button as the AppBar title",
    category: ExampleCategory.appBars,
    builder: (_) => const DropdownAppBarScreen(),
  ),
  Example(
    title: "Sliver AppBar With TabBar",
    description: "Collapsing SliverAppBar with a pinned TabBar",
    category: ExampleCategory.appBars,
    builder: (_) => const SliverAppBarTabsScreen(),
  ),
  Example(
    title: "Custom AppBar Theme",
    description: "Give one screen its own AppBar colors",
    category: ExampleCategory.appBars,
    builder: (_) => const CustomAppBarThemeScreen(),
  ),
  Example(
    title: "Color Utils",
    description: "Hex code to Color, MaterialColor and a theme from one color",
    category: ExampleCategory.appBars,
    builder: (_) => const ColorUtilsScreen(),
  ),
  Example(
    title: "Alert Dialog",
    description: "Show an alert dialog on button click",
    category: ExampleCategory.feedback,
    builder: (_) => const AlertDialogScreen(),
  ),
  Example(
    title: "Custom Dialog",
    description: "A dialog with your own content, here a progress message",
    category: ExampleCategory.feedback,
    builder: (_) => const CustomDialogScreen(),
  ),
  Example(
    title: "SnackBar",
    description: "Show a SnackBar on button press",
    category: ExampleCategory.feedback,
    builder: (_) => const SnackBarScreen(),
  ),
  Example(
    title: "Floating Action Button",
    description: "A floating action button that shows a SnackBar",
    category: ExampleCategory.feedback,
    builder: (_) => const FabScreen(),
  ),
  Example(
    title: "List Detail",
    description: "Open a detail screen from a list item",
    category: ExampleCategory.navigation,
    builder: (_) => const ListDetailScreen(),
  ),
  Example(
    title: "Reload State On Resume",
    description: "Update the first screen when the second one is closed",
    category: ExampleCategory.navigation,
    builder: (_) => const ReloadStateOnResumeScreen(),
  ),
  Example(
    title: "Splash Screen",
    description: "A timed splash screen that replaces itself",
    category: ExampleCategory.navigation,
    builder: (_) => const SplashScreen(),
  ),
  Example(
    title: "Bottom Navigation Icon Size",
    description: "Change the icon size of a BottomNavigationBar",
    category: ExampleCategory.navigation,
    builder: (_) => const BottomNavIconSizeScreen(),
  ),
  Example(
    title: "Grid View",
    description: "A responsive grid of network images",
    category: ExampleCategory.layout,
    builder: (_) => const GridViewScreen(),
  ),
  Example(
    title: "Card Stack",
    description: "Overlapping cards using Stack and Positioned",
    category: ExampleCategory.layout,
    builder: (_) => const CardStackScreen(),
  ),
  Example(
    title: "Expansion Tiles",
    description: "Multilevel expansion tiles built from a tree",
    category: ExampleCategory.layout,
    builder: (_) => const ExpansionTilesScreen(),
  ),
  Example(
    title: "Web View",
    description: "A WebView with an open in browser button",
    category: ExampleCategory.device,
    builder: (_) => const WebViewScreen(),
  ),
  Example(
    title: "Web View With Back",
    description: "A WebView whose back button follows the page history",
    category: ExampleCategory.device,
    builder: (_) => const WebViewBackScreen(),
  ),
  Example(
    title: "Location",
    description: "Ask for permission and read the current position",
    category: ExampleCategory.device,
    builder: (_) => const LocationScreen(),
  ),
  Example(
    title: "Save Custom Object",
    description: "Store a custom object in Shared Preferences as JSON",
    category: ExampleCategory.device,
    builder: (_) => const SaveCustomObjectScreen(),
  ),
];
