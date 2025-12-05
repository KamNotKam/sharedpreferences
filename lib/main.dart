import 'package:flutter/material.dart';
import 'package:sharedpreferences/models/theme_provider.dart';
import 'package:sharedpreferences/screens/theme_setting.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, value, child) => MaterialApp(
          title: 'Theme Provider',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.themeMode,
          debugShowCheckedModeBanner: false,
          home: ThemeSetting(),
        ),
      ),
    ),
  );
}
