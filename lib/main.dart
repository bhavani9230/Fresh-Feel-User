import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:vavfoods/bindings/product_binding.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/firebase_options.dart';
import 'package:vavfoods/routes/routes.dart';
import 'notifications/notification_service.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  NotificationService.handleBackgroundMessage(message);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  String stripePublicKey = dotenv.env['STRIPE_PUBLIC_KEY']!;
  if (!kIsWeb) {
    Stripe.publishableKey = stripePublicKey;
    await Stripe.instance.applySettings();
     await NotificationService.initialize();
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
      FirebaseMessaging.instance.subscribeToTopic('all');
  }

 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    FirebaseMessaging.onMessage
        .listen(NotificationService.handleForegroundMessage);
    _getFCMToken();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.background),
        useMaterial3: true,
      ),
      initialRoute: Routes.splashscreen,
      initialBinding: ProductBinding(),
      getPages: Routes.getPages(),
    );
  }

  Future<void> _getFCMToken() async {
    final token = await FirebaseMessaging.instance.getToken();
    print('>>>>>>>>>>>>>>>>>>>> FCM Token: $token');
  }
}
