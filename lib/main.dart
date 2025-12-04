import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TargetPlatform _platform = defaultTargetPlatform;

  void Function()? _createPlatformSwitcher(TargetPlatform p) {
    if (_platform == p) {
      return null;
    }
    
    return () => setState(() => _platform = p);
  } 
  
  bool _isMobilePlatform() {
    return _platform == TargetPlatform.iOS || _platform == TargetPlatform.android;
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = _isMobilePlatform();
    final double buttonSpacing = isMobile ? 12.0 : 16.0;
    final double buttonPadding = isMobile ? 20.0 : 16.0;
    
    return MaterialApp(
      // gxtfrttssr
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Automatic adaptivity!'),
          centerTitle: _platform == TargetPlatform.iOS || _platform == TargetPlatform.macOS,
        ),
        body: Padding(
          padding: EdgeInsets.all(isMobile ? 12.0 : 16.0),
          child: SizedBox.expand(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Platform: ${_platform.toString().split('.').last}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'In addition to providing ways for apps '
                  'to customize how they adapt to different '
                  'platforms, the SDK also includes some '
                  'automatic adaptations for many small '
                  'details.',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Text(
                  'Try clicking some of the buttons below, '
                  'which will cause this app to pretend '
                  'it\'s running on the indicated '
                  'platform. You\'ll see the title in the '
                  'AppBar move from left to center for some '
                  'platforms, as well as slight shifts in '
                  'spacing for the buttons, making them '
                  'easier to tap on mobile platforms',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                Center(
                  child: Wrap(
                    runSpacing: buttonSpacing,
                    spacing: buttonSpacing,
                    children: [
                      ElevatedButton(
                        onPressed: 
                          _createPlatformSwitcher(TargetPlatform.android),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(buttonPadding),
                        ),
                        child: Text(
                          'Android',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 14,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: 
                          _createPlatformSwitcher(TargetPlatform.iOS),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(buttonPadding),
                        ),
                        child: Text(
                          'iOS',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 14,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: 
                          _createPlatformSwitcher(TargetPlatform.linux),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(buttonPadding),
                        ),
                        child: Text(
                          'Linux',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 14,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: 
                          _createPlatformSwitcher(TargetPlatform.macOS),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(buttonPadding),
                        ),
                        child: Text(
                          'macOS',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 14,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: 
                          _createPlatformSwitcher(TargetPlatform.windows),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(buttonPadding),
                        ),
                        child: Text(
                          'Windows',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 14,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

