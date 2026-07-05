import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_state.dart';

class K=laScreen extends StatefulWidget {
  const K=laScreen({super.key});

  @override
  State<K=laScreen> createState() => _K=laScreenState();
}

class _K=laScreenState extends State<K=laScreen> {
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, dynamic> _localVars = {};

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  TextEditingController _getController(String id) {
    return _controllers.putIfAbsent(id, () => TextEditingController());
  }

  void _setVar(String key, dynamic value) {
    setState(() {
      _localVars[key] = value;
    });
    context.read<AppState>().set(key, value);
  }

  dynamic _getVar(String key) {
    return _localVars[key] ?? context.read<AppState>().get(key);
  }

  Future<void> _openUrl(String url, {bool external = true}) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: external ? LaunchMode.externalApplication : LaunchMode.inAppWebView);
    }
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Future<void> _showAlertDialog(String title, String message, {String? confirmText, String? cancelText, VoidCallback? onConfirm}) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          if (cancelText != null)
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(cancelText),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText ?? 'OK'),
          ),
        ],
      ),
    );
    if (result == true && onConfirm != null) {
      onConfirm();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
        Padding(
          padding: EdgeInsets.only(
            top: 46,
            bottom: 0,
            left: 10,
            right: 12,
          ),
          child: ElevatedButton(
          onPressed: () {

          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6366F1),
            foregroundColor: const Color(0xFF000000),
            padding: EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
          ),
          child: Text(
            'Button',
            style: TextStyle(fontSize: 16),
          ),
        ),
        ),
        Row(
          children: [
            Switch(
              value: _getVar('switch_e4ba6696-df33-4a14-a72c-9d7dba942828') ?? false,
              activeColor: const Color(0xFF6366F1),
              onChanged: (value) {
                _setVar('switch_e4ba6696-df33-4a14-a72c-9d7dba942828', value);

              },
            ),
            Text('Toggle'),
          ],
        )
            ],
          ),
        ),
      ),
    );
  }
}
