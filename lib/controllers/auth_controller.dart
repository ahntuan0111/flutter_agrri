import 'dart:async';
import 'package:agri_flutter/routes/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>(); // 4. Inject Service
  final GetStorage _storage = GetStorage(); // 4. Inject Storage
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance; // 4. Inject Firebase

  // --- Trạng thái chung ---
  final isLoading = false.obs;

  // --- Form Keys ---
  final loginFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();
  final phoneFormKey = GlobalKey<FormState>();

  // --- Controllers cho Đăng ký ---
  final fullNameController = TextEditingController();
  final registerUsernameController = TextEditingController();
  final registerPasswordController = TextEditingController();
  final isRegisterPasswordHidden = true.obs;

  // --- Controllers cho Đăng nhập ---
  final loginUsernameController = TextEditingController();
  final loginPasswordController = TextEditingController();
  final isLoginPasswordHidden = true.obs;

  // --- Controllers cho OTP ---
  final phoneController = TextEditingController();
  final verificationId = ''.obs; // Dùng để lưu verificationId của Firebase
  final List<TextEditingController> otpFields =
  List.generate(6, (index) => TextEditingController());
  final List<FocusNode> otpFocusNodes =
  List.generate(6, (index) => FocusNode());
  final isResendEnabled = false.obs;
  final countdown = 30.obs;
  Timer? _timer;

  // --- Khởi tạo ---
  @override
  void onInit() {
    super.onInit();
    // Không cần _initPrefs() nữa, GetStorage đã sẵn sàng
    if (otpFocusNodes.isNotEmpty) {
      otpFocusNodes[0].requestFocus();
    }
  }

  // --- Hủy (Dispose) ---
  @override
  void onClose() {
    // ... (Toàn bộ phần dispose của bạn giữ nguyên) ...
    _timer?.cancel();
    super.onClose();
  }

  // --- ------------------ ---
  // --- LOGIC ĐĂNG NHẬP (ĐÃ CẬP NHẬT) ---
  // --- ------------------ ---
  void toggleLoginPasswordVisibility() {
    isLoginPasswordHidden.value = !isLoginPasswordHidden.value;
  }

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;
    isLoading(true);
    try {
      final username = loginUsernameController.text.trim();
      final password = loginPasswordController.text.trim();

      // 5. GỌI API THẬT
      final response =
      await _authService.login(username, password);

      // 6. LƯU TOKEN VÀ DỮ LIỆU USER
      await _storage.write('apiToken', response['token']);
      await _storage.write('user', response['user']); // Lưu object user

      Get.snackbar("Thành công", "Đăng nhập thành công!",
          snackPosition: SnackPosition.BOTTOM);
      Get.offAllNamed(AppRoutes.situate); // Chuyển đến màn hình chính
    } catch (e) {
      // Lỗi sẽ được ném ra từ AuthService
      Get.snackbar("Đăng nhập thất bại", e.toString().replaceFirst("Exception: ", ""),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  // --- ------------------- ---
  // --- LOGIC ĐĂNG KÝ (ĐÃ CẬP NHẬT) ---
  // --- ------------------- ---
  void toggleRegisterPasswordVisibility() {
    isRegisterPasswordHidden.value = !isRegisterPasswordHidden.value;
  }

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;
    isLoading(true);
    try {
      final fullName = fullNameController.text.trim();
      final username = registerUsernameController.text.trim();
      final password = registerPasswordController.text.trim();

      // 7. GỌI API THẬT
      final response = await _authService.register(
        fullName,
        username,
        password,
      );

      // 8. ĐĂNG KÝ THÀNH CÔNG -> ĐĂNG NHẬP LUÔN
      await _storage.write('apiToken', response['token']);
      await _storage.write('user', response['user']);

      Get.snackbar("Thành công", "Đăng ký thành công!",
          snackPosition: SnackPosition.BOTTOM);
      Get.offAllNamed(AppRoutes.situate); // Chuyển thẳng đến màn hình chính
    } catch (e) {
      Get.snackbar("Đăng ký thất bại", e.toString().replaceFirst("Exception: ", ""),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  // --- ------------------- ---
  // --- LOGIC OTP (ĐÃ CẬP NHẬT) ---
  // --- ------------------- ---
  void startCountdown() {
    // ... (Hàm này của bạn đã đúng, giữ nguyên) ...
  }

  Future<void> sendOtp() async {
    if (!phoneFormKey.currentState!.validate()) return;
    isLoading(true);
    try {
      // Đảm bảo SĐT có mã quốc gia (+84)
      String phoneNumber = phoneController.text.trim();
      if (phoneNumber.startsWith('0')) {
        phoneNumber = '+84${phoneNumber.substring(1)}';
      }

      // 9. GỌI FIREBASE AUTH (Client-side)
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Tự động xác thực (hiếm gặp), đăng nhập luôn
          await _firebaseAuth.signInWithCredential(credential);
          await _verifyFirebaseTokenAndLogin(); // Gọi hàm đăng nhập server
        },
        verificationFailed: (FirebaseAuthException e) {
          Get.snackbar("Lỗi", "Gửi OTP thất bại: ${e.message}");
        },
        codeSent: (String verId, int? resendToken) {
          // Lưu verificationId để dùng ở màn hình sau
          verificationId.value = verId;
          Get.toNamed('/otpVerification'); // Cần đảm bảo route này đúng
          startCountdown();
        },
        codeAutoRetrievalTimeout: (String verId) {
          verificationId.value = verId;
        },
      );
    } catch (e) {
      Get.snackbar("Lỗi", "Không thể gửi OTP: ${e.toString()}");
    } finally {
      isLoading(false);
    }
  }

  void resendOtp() {
    // ... (Hàm này của bạn đã đúng, giữ nguyên) ...
    // Chỉ cần gọi lại sendOtp()
    if (isResendEnabled.value) {
      sendOtp();
    }
  }

  Future<void> verifyOtp() async {
    final code = otpFields.map((c) => c.text).join();
    if (code.length < 6) {
      Get.snackbar("Lỗi", "Vui lòng nhập đủ 6 số!");
      return;
    }
    isLoading(true);
    try {
      // 10. TẠO CREDENTIAL (Client-side)
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: code,
      );

      // 11. ĐĂNG NHẬP VÀO FIREBASE (Client-side)
      await _firebaseAuth.signInWithCredential(credential);

      // 12. GỌI HÀM ĐĂNG NHẬP VÀO SERVER NODE.JS (Server-side)
      await _verifyFirebaseTokenAndLogin();

    } on FirebaseAuthException catch (e) {
      Get.snackbar("Lỗi", "Mã OTP không đúng hoặc hết hạn!");
    } catch (e) {
      Get.snackbar("Lỗi", e.toString().replaceFirst("Exception: ", ""));
    } finally {
      isLoading(false);
    }
  }

  /// Hàm nội bộ để gọi API Node.js sau khi Firebase xác thực thành công
  Future<void> _verifyFirebaseTokenAndLogin() async {
    User? user = _firebaseAuth.currentUser;
    if (user == null) {
      throw Exception("Không tìm thấy người dùng Firebase!");
    }

    // Lấy Firebase ID Token
    String? firebaseToken = await user.getIdToken();
    if (firebaseToken == null) {
      throw Exception("Không thể lấy Firebase token!");
    }

    // GỌI API NODE.JS CỦA BẠN
    final response = await _authService.loginOrRegisterWithPhoneToken(firebaseToken);

    // LƯU TOKEN SERVER VÀ USER
    await _storage.write('apiToken', response['token']);
    await _storage.write('user', response['user']);

    Get.snackbar("Thành công", "Đăng nhập bằng SĐT thành công!");
    Get.offAllNamed(AppRoutes.situate); // Chuyển đến màn hình chính
  }


  // --- ------------------- ---
  // --- VALIDATION METHODS ---
  // --- ------------------- ---

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return "Tên tài khoản không được để trống";
    }
    if (value.length < 3) {
      return "Tên tài khoản phải có ít nhất 3 ký tự";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Mật khẩu không được để trống";
    }
    if (value.length < 6) {
      return "Mật khẩu phải có ít nhất 6 ký tự";
    }
    return null;
  }

  String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return "Họ tên không được để trống";
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return "Số điện thoại không được để trống";
    }
    if (value.length != 10 || !value.startsWith('0')) {
      return "Số điện thoại không hợp lệ";
    }
    return null;
  }

  // --- ------------------- ---
  // --- NAVIGATION ---
  // --- ------------------- ---

  void goToLogin() {
    Get.offNamed(AppRoutes.login);
  }

  void goToRegister() {
    // Chúng ta nên đi đến màn hình OTP trước khi đăng ký
    // Giả sử route của OtpScreen là 'otp'
    Get.offNamed(AppRoutes.otp);
  }
}