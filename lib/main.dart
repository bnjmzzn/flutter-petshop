// lib/main.dart

import "package:flutter/material.dart";
import "widgets.dart";

const Color seedColor = Color(0xFF5F7470);
const Color backgroundColor = Color(0xFFE4E2DD);
const Color surfaceColor = Color(0xFFEFEDE8);
const Color borderColor = Color(0xFFB8B4AB);
const Color buttonColor = Color(0xFF3F524E);
const Color buttonTextColor = Color(0xFFF4F2ED);
const Color disabledTextColor = Color(0xFF7D796F);
const double cornerRadius = 0;

void main() {
    runApp(const PetAdoptionApp());
}

class PetAdoptionApp extends StatelessWidget {
    const PetAdoptionApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: "Pet Adoption",
            

            
            theme: ThemeData(
                useMaterial3: true,
                colorSchemeSeed: seedColor,
                scaffoldBackgroundColor: backgroundColor,
                appBarTheme: const AppBarTheme(
                    centerTitle: true,
                    backgroundColor: backgroundColor,
                    elevation: 0,
                    scrolledUnderElevation: 0,
                ),
                cardTheme: CardThemeData(
                    color: surfaceColor,
                    elevation: 0,
                    surfaceTintColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(cornerRadius),
                        side: const BorderSide(color: borderColor),
                    ),
                ),
                                elevatedButtonTheme: ElevatedButtonThemeData(
                    style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: buttonColor,
                        foregroundColor: buttonTextColor,
                        disabledBackgroundColor: borderColor,
                        disabledForegroundColor: disabledTextColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(cornerRadius),
                        ),
                    ),
                ),
                textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                        foregroundColor: buttonColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(cornerRadius),
                        ),
                    ),
                ),
                dialogTheme: DialogThemeData(
                    backgroundColor: surfaceColor,
                    surfaceTintColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(cornerRadius),
                        side: const BorderSide(color: borderColor),
                    ),
                ),
                textTheme: const TextTheme(
                    titleLarge: TextStyle(fontWeight: FontWeight.bold),
                ),
            ),



            home: const HomeScreen(),
        );
    }
}