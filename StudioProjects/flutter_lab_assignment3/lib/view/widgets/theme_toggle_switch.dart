import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../viewmodel/theme_cubit/theme_cubit.dart';

class ThemeToggleSwitch extends StatelessWidget {
  const ThemeToggleSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<ThemeCubit>().state == ThemeMode.dark;

    return SwitchListTile(
      title: const Text("Dark Mode"),
      value: isDarkMode,
      onChanged: (value) {
        context.read<ThemeCubit>().toggleTheme(value);
      },
    );
  }
}
