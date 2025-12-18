
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthService extends GetxService {
  final box = GetStorage();


  int get userId => box.read("userId") ?? 0;
  String get kycStatus => box.read("kycStatus") ?? '';
  bool get isLoggedIn => box.read("isLoggedIn") ?? false;
  String get token => box.read("authToken") ?? '';

  void updateKycStatus(String status) {
    box.write("kycStatus", status);
  }

}

