import 'package:dokosumu_mobile/view/screen/home_screen.dart';
import 'package:dokosumu_mobile/view/screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:dokosumu_mobile/comon/color.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor:
              Colors.green, // Sets default app bar background to purple
          foregroundColor:
              Colors.white, // Sets default color for icons and text
        ),
        colorScheme: Color.themeColor,
      ),
      home: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) => MyAppScreen(),
      ),
    );
  }
}

class MyAppScreen extends HookConsumerWidget {
  final List<Widget> screenList = [HomeScreen(), ProfileScreen()];
  final List<BottomNavigationBarItem> _tabItems = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'ホーム'),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline_rounded),
      label: 'プロフィール',
    ),
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = useState(0);
    final screen = useState<Widget>(const HomeScreen());
    return Scaffold(
      backgroundColor: Colors.white,
      body: screen.value,
      bottomNavigationBar: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomNavigationBar(
            unselectedLabelStyle: TextStyle(color: Colors.black),
            backgroundColor: Colors.white,
            unselectedItemColor: Colors.black45,
            selectedItemColor: Colors.green,
            currentIndex: selectedIndex.value,
            onTap: (index) {
              selectedIndex.value = index;
              screen.value = screenList[index];
            },
            items: _tabItems,
          ),
        ],
      ),
    );
  }
}
