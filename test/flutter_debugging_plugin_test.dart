import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexever_check_plugin_plus/nexever_check_plugin_plus.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NexeverCheckPluginPlus Tests', () {
    test('isUsbDebuggingEnabled returns a boolean', () async {
      // Mock the method channel to simulate method calls and responses
      const channel = MethodChannel('com.nexever/debugging');
      channel.setMethodCallHandler((MethodCall methodCall) async {
        return true; // Simulate that USB debugging is enabled
      });

      final result = await NexeverCheckPluginPlus.isUsbDebuggingEnabled;
      expect(result, isTrue);
    });

    test('isVpnConnected returns a boolean', () async {
      const channel = MethodChannel('com.nexever/debugging');
      channel.setMethodCallHandler((MethodCall methodCall) async {
        return true; // Simulate that VPN is connected
      });

      final result = await NexeverCheckPluginPlus.isVpnConnected;
      expect(result, isTrue);
    });

    test('isDeviceRooted returns a boolean', () async {
      const channel = MethodChannel('com.nexever/debugging');
      channel.setMethodCallHandler((MethodCall methodCall) async {
        return true; // Simulate that the device is rooted
      });

      final result = await NexeverCheckPluginPlus.isDeviceRooted;
      expect(result, isTrue);
    });
  });
}
