import 'package:flutter/material.dart';
import '../services/prefs_service.dart';
import '../main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final PrefsService _prefs = PrefsService();
  
  String _currentTheme = 'system';
  String _currentLang = 'en';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final theme = await _prefs.getTheme();
    final lang = await _prefs.getLanguage();
    
    setState(() {
      _currentTheme = theme;
      _currentLang = lang;
      _isLoading = false;
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListTile(
              title: const Text('App Theme'),
              trailing: DropdownButton<String>(
                value: _currentTheme,
                items: const [
                  DropdownMenuItem(value: 'system', child: Text('System Default')),
                  DropdownMenuItem(value: 'light', child: Text('Light Mode')),
                  DropdownMenuItem(value: 'dark', child: Text('Dark Mode')),
                ],
                onChanged: (String? newValue) async {
                  if (newValue != null) {
                    await _prefs.setTheme(newValue);
                    
                    setState(() => _currentTheme = newValue);
                    
                    themeNotifier.value = _prefs.getThemeModeFromString(newValue);
                    
                    _showSnackBar('Theme updated to $newValue');
                  }
                },
              ),
            ),
            const Divider(),
            ListTile(
              title: const Text('Language'),
              trailing: DropdownButton<String>(
                value: _currentLang,
                items: const [
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'kh', child: Text('Khmer')),
                  DropdownMenuItem(value: 'ja', child: Text('Japanese')),
                ],
                onChanged: (String? newValue) async {
                  if (newValue != null) {
                    await _prefs.setLanguage(newValue);
                    setState(() => _currentLang = newValue);
                    _showSnackBar('Language saved (requires restart)');
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}