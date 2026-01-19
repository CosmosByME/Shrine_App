import 'package:flutter/material.dart';
import 'package:myapp/category_menu_page.dart';
import 'package:myapp/colors.dart';
import 'package:myapp/home.dart';
import 'package:myapp/login.dart';
import 'package:myapp/supplemental/cut_corners_border.dart';
import 'backdrop.dart';
import 'package:myapp/model/product.dart';

class ShrineApp extends StatefulWidget {
  const ShrineApp({super.key});

  @override
  State<ShrineApp> createState() => _ShrineAppState();
}

class _ShrineAppState extends State<ShrineApp> {
  Category _currentCategory = Category.all;
  void _onCategoryTap(Category category) {
    setState(() {
      _currentCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _kShrineTheme,
      debugShowCheckedModeBanner: false,
      title: "Shrine",
      initialRoute: '/login',
      routes: {
        "/": (BuildContext context) => Backdrop(
          category: Category.all,
          frontLayer: HomePage(category: _currentCategory),
          backLayer: CategoryMenuPage(
            currentCategory: _currentCategory,
            onCategoryTap: _onCategoryTap,
          ),
          frontTitle: Text("SHRINE"),
          backTitle: Text("MENU"),
        ),
        "/login": (BuildContext context) => const LoginPage(),
      },
    );
  }
}

final ThemeData _kShrineTheme = _buildShrineTheme();

ThemeData _buildShrineTheme() {
  final ThemeData base = ThemeData.light(useMaterial3: true);

  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: kShrinePink100,
      onPrimary: kShrineBrown900,
      secondary: kShrineBrown900,
      error: kShrineErrorRed,
    ),
    textTheme: _buildShrineTextTheme(base.textTheme),
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: kShrinePink100,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: kShrineBrown900,
        shape: const BeveledRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(7)),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: kShrineBrown900,
        backgroundColor: kShrinePink100,
        elevation: 8.0,
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(7)),
        ),
      ),
    ),
    appBarTheme: const AppBarTheme(
      foregroundColor: kShrineBrown900,
      backgroundColor: kShrinePink100,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: CutCornersBorder(),
      focusedBorder: CutCornersBorder(
        borderSide: BorderSide(width: 2.0, color: kShrineBrown900),
      ),
      floatingLabelStyle: TextStyle(color: kShrineBrown900),
    ),
  );
}

TextTheme _buildShrineTextTheme(TextTheme base) {
  return base
      .copyWith(
        headlineSmall: base.headlineSmall!.copyWith(
          fontWeight: FontWeight.w700,
        ),
        titleLarge: base.titleLarge!.copyWith(fontSize: 18.0),
        bodySmall: base.bodySmall!.copyWith(
          fontWeight: FontWeight.w600,
          fontSize: 14.0,
        ),
        bodyLarge: base.bodyLarge!.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: 16.0,
        ),
      )
      .apply(
        fontFamily: 'Rubik',
        displayColor: kShrineBrown900,
        bodyColor: kShrineBrown900,
      );
}

// import 'package:flutter/material.dart';
// import 'package:myapp/colors.dart';
// import 'package:myapp/home.dart';
// import 'package:myapp/login.dart';
// import 'package:myapp/supplemental/cut_corners_border.dart';

// class ShrineApp extends StatelessWidget {
//   const ShrineApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: _kShrineTheme,
//       debugShowCheckedModeBanner: false,
//       title: "Shrine",
//       initialRoute: '/login',
//       routes: {
//         "/": (BuildContext context) => const HomePage(),
//         "/login": (BuildContext context) => const LoginPage(),
//       },
//     );
//   }
// }

// final ThemeData _kShrineTheme = _buildShrineTheme();

// ThemeData _buildShrineTheme() {
//   final ThemeData base = ThemeData.light(useMaterial3: true);

//   return base.copyWith(
//     colorScheme: base.colorScheme.copyWith(
//       primary: kShrinePurple,
//       onPrimary: kShrineBrown900,
//       secondary: kShrinePurple,
//       error: kShrineErrorRed,
//     ),
//     scaffoldBackgroundColor: kShrineSurfaceWhite,
//     textTheme: _buildShrineTextTheme(base.textTheme),
//     textSelectionTheme: const TextSelectionThemeData(
//       selectionColor: kShrinePurple,
//     ),
//     appBarTheme: const AppBarTheme(
//       foregroundColor: kShrineBrown900,
//       backgroundColor: kShrinePink100,
//     ),
//     textButtonTheme: TextButtonThemeData(
//       style: TextButton.styleFrom(
//         foregroundColor: kShrineBrown900,
//         shape: const BeveledRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(7)),
//         ),
//       ),
//     ),
//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         foregroundColor: kShrineBrown900,
//         backgroundColor: kShrinePink100,
//         elevation: 8.0,
//         shape: BeveledRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(7)),
//         ),
//       ),
//     ),
//     inputDecorationTheme: const InputDecorationTheme(
//       border: CutCornersBorder(),
//       focusedBorder: CutCornersBorder(
//         borderSide: BorderSide(width: 2.0, color: kShrinePurple),
//       ),
//       floatingLabelStyle: TextStyle(color: kShrinePurple),
//     ),
//   );
// }

// TextTheme _buildShrineTextTheme(TextTheme base) {
//   return base
//       .copyWith(
//         headlineSmall: base.headlineSmall!.copyWith(
//           fontWeight: FontWeight.w700,
//         ),
//         titleLarge: base.titleLarge!.copyWith(fontSize: 18.0),
//         bodySmall: base.bodySmall!.copyWith(
//           fontWeight: FontWeight.w600,
//           fontSize: 14.0,
//         ),
//         bodyLarge: base.bodyLarge!.copyWith(
//           fontWeight: FontWeight.w700,
//           fontSize: 16.0,
//         ),
//       )
//       .apply(
//         fontFamily: 'Rubik',
//         displayColor: kShrineBrown900,
//         bodyColor: kShrineBrown900,
//       );
// }
