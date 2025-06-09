import 'package:get/get.dart';

class HomeController extends GetxController {
  RxBool isBalanceVisible = true.obs;
  final RxString selectedCurrency = 'NGN'.obs;

  void toggleBalanceVisibility() {
    isBalanceVisible.value = !isBalanceVisible.value;
  }

  final List<Map<String, dynamic>> currencies = [
    {'code': 'NGN', 'name': 'Nigerian Naira', 'flag': 'assets/ngn.png'},
    {'code': 'USD', 'name': 'US Dollar', 'flag': 'assets/usa.png'},
  ];

  void changeCurrency(String newCurrency) {
    selectedCurrency.value = newCurrency;
  }
}
