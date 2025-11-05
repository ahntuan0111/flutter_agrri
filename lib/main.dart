import 'package:agri_flutter/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agri_flutter/routes/app_pages.dart';
import 'package:agri_flutter/routes/app_routes.dart';
import 'package:get_storage/get_storage.dart';

// --- 1. THÊM 2 IMPORT NÀY ---
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
// (File 'firebase_options.dart' được tạo tự động khi bạn chạy 'flutterfire configure')

void main() async {
  // Đảm bảo Flutter đã khởi tạo (Giữ nguyên)
  WidgetsFlutterBinding.ensureInitialized();

  // Khởi tạo GetStorage (Giữ nguyên)
  await GetStorage.init();

  // --- 2. THÊM DÒNG KHỞI TẠO FIREBASE ---
  // (Bắt buộc phải có trước khi dùng FirebaseAuth)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // ------------------------------------

  Get.put(AuthService(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Toàn bộ phần GetMaterialApp và Theme của bạn đã rất tốt
    // nên tôi giữ nguyên.
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agrii',
      initialRoute: AppRoutes.welcome,
      getPages: AppPages.routes,
      theme: ThemeData(
        // ✅ Toàn bộ app dùng font
        fontFamily: 'Roboto',

        // ✅ AppBar mặc định
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          iconTheme: IconThemeData(color: Colors.black),
        ),

        // ✅ Text mặc định cho toàn bộ app
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.black87),
          labelLarge: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),

        scaffoldBackgroundColor: Colors.white,
      ),
    );
  }
}