import 'package:device_preview/device_preview.dart';
import 'package:ecomm/app.dart';
import 'package:ecomm/core/storage/hive_boxes.dart';
import 'package:ecomm/core/helper/notification_helper.dart';
import 'package:ecomm/features/auth/di/auth_di.dart';
import 'package:ecomm/features/cart/di/cart_di.dart';
import 'package:ecomm/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// Hive initialization
  final appDocumentDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentDir.path);

  final userBox = await Hive.openBox(HiveBoxes.user);
  final cartBox = await Hive.openBox(HiveBoxes.cart);

  ///Firebase initialization
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await NotificationHelper.init();
  runApp(
    ProviderScope(
      overrides: [
        userBoxProvider.overrideWithValue(userBox),
        cartBoxProvider.overrideWithValue(cartBox),
      ],
      child: DevicePreview(
        enabled: !kReleaseMode,
        builder: (context) => MyApp(), // Wrap your app
      ),
    ),
  );
}
