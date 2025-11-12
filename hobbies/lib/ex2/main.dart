import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => MyApp(), 
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      darkTheme: ThemeData.dark(),
      title: 'Custom Button Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CustomButton Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            SizedBox(height: 8),
            CustomButton(
              label: 'Submit',
              icon: Icons.check,
              iconPosition: IconPosition.left,
              buttonType: ButtonType.primary,
            ),
            SizedBox(height: 12),
            CustomButton(
              label: 'Time',
              icon: Icons.timer,
              iconPosition: IconPosition.right,
              buttonType: ButtonType.secondary,
            ),
            SizedBox(height: 12),
            CustomButton(
              label: 'Account',
              icon: Icons.account_tree,
              buttonType: ButtonType.disabled,
            ),
          ],
        ),
      ),
    );
  }
}

// Enums for button style and icon placement
enum ButtonType { primary, secondary, disabled }

enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.buttonType = ButtonType.primary,
  });

  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType buttonType;

  Color get _backgroundColor {
    switch (buttonType) {
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.secondary:
        return Colors.green;
      case ButtonType.disabled:
        return Colors.grey;
    }
  }

  List<Widget> buildRow() {
    final textWidget;
    final iconWidget;
    final spacing = const SizedBox(width: 8);
    if (iconPosition == IconPosition.left) {
      iconWidget = Icon(icon);
      textWidget = Text(label);
      return [iconWidget, spacing, textWidget];
    } else {
      iconWidget = Icon(icon);
      textWidget = Text(label);
      return [textWidget, spacing, iconWidget];
    }
  }

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconPosition == IconPosition.left
          ? [Icon(icon), const SizedBox(width: 8), Text(label)]
          : [Text(label), const SizedBox(width: 8), Icon(icon)],
    );

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: _backgroundColor,
        disabledBackgroundColor: _backgroundColor,
        foregroundColor: Colors.white,
        disabledForegroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      onPressed: null,
      child: child,
    );
  }
}
