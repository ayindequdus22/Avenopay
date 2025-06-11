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

  final List<Map<String, dynamic>> transactions = [
    {
      'type': 'debit',
      'title': 'Glo Airtime',
      'date': 'Mar 12th 18:24',
      'amount': '₦150,000',
      'status': 'Pending',
      'category': 'Airtime',
    },
    {
      'type': 'debit',
      'title': 'Enugu Electricity',
      'date': 'Mar 12th 18:24',
      'amount': '₦150,000',
      'status': 'Pending',
      'category': 'Electricity',
    },
    {
      'type': 'credit',
      'title': 'GOTV Brekete Plan',
      'date': 'Mar 12th 18:24',
      'amount': '₦150,000',
      'status': 'Cancelled',
      'category': 'TV',
    },
    {
      'type': 'debit',
      'title': 'Air Peace',
      'date': 'Mar 12th 18:24',
      'amount': '₦150,000',
      'status': 'Successful',
      'category': 'Travels',
    },
    {
      'type': 'debit',
      'title': 'WAEC Scratch Card',
      'date': 'Mar 12th 18:24',
      'amount': '₦150,000',
      'status': 'Successful',
      'category': 'Exams PIN',
    },
    {
      'type': 'credit',
      'title': 'Money from Savings',
      'date': 'Mar 11th 18:24',
      'amount': '₦150,000',
      'status': 'Successful',
      'category': 'Savings',
    },
    {
      'type': 'debit',
      'title': 'NIN Verification',
      'date': 'Mar 11th 18:24',
      'amount': '₦150,000',
      'status': 'Successful',
      'category': 'NIN/BVN',
    },
    {
      'type': 'credit',
      'title': 'Money from John Obi',
      'date': 'Mar 10th 14:15',
      'amount': '₦200,000',
      'status': 'Successful',
      'category': 'Transfer',
    },
    {
      'type': 'debit',
      'title': 'MTN Data Bundle',
      'date': 'Mar 10th 14:15',
      'amount': '₦150,000',
      'status': 'Successful',
      'category': 'Data',
    },
  ];

  void changeCurrency(String newCurrency) {
    selectedCurrency.value = newCurrency;
  }
}
