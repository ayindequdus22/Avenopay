import 'package:avenotrust/utils/color_utils.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SavingsController extends GetxController {
  final numberFormat = NumberFormat("#,##0.00", "en_US");

  final RxList<Map<String, dynamic>> pockets = <Map<String, dynamic>>[
    {
      'name': 'School Fees',
      'percentage': 67.0,
      'amountSaved': '210000',
      'targetAmount': '310000',
      'deadline': '23 Aug 2025',
      'color': ColorUtils.Blue700,
    },
    {
      'name': 'Laptop',
      'percentage': 7.8,
      'amountSaved': '10000',
      'targetAmount': '125000',
      'deadline': '23 Aug 2025',
      'color': ColorUtils.Red500,
    },
    {
      'name': 'New Phone',
      'percentage': 90.0,
      'amountSaved': '210000',
      'targetAmount': '225000',
      'deadline': '23 Aug 2025',
      'color': ColorUtils.Green600,
    },
    {
      'name': 'Education',
      'percentage': 28.0,
      'amountSaved': '210000',
      'targetAmount': '310000',
      'deadline': '23 Aug 2025',
      'color': ColorUtils.Orange600,
    },
  ].obs;

  var selectedPocket = 'School Fees'.obs;
  var enteredAmount = ''.obs;
  var pin = ''.obs;
  var isPinValid = false.obs;
  var showPassword = false.obs;
  var attemptCount = 0.obs;
  static const int maxAttempts = 3;
  var availableBalance = 10000000.0.obs;

  void updateAmount(String value) {
    // Store clean numeric value
    String cleanedValue = value.replaceAll(RegExp(r'[^\d.]'), '');
    enteredAmount.value = cleanedValue;
  }

  String getFormattedAmount() {
    if (enteredAmount.value.isEmpty) return '';
    double? parsed = double.tryParse(enteredAmount.value);
    return parsed != null ? numberFormat.format(parsed) : '';
  }

  String getFormattedBalance() {
    return numberFormat.format(availableBalance.value);
  }

  void updateSelectedPocket(String value) {
    selectedPocket.value = value;
  }

  void updatePin(String digit) {
    if (digit == 'backspace' && pin.value.isNotEmpty) {
      pin.value = pin.value.substring(0, pin.value.length - 1);
    } else if (digit == 'fingerprint') {
      pin.value = '1234';
    } else if (pin.value.length < 4 && int.tryParse(digit) != null) {
      pin.value += digit;
    }
    isPinValid.value = pin.value.length == 4;
  }

  void resetPin() {
    pin.value = '';
    isPinValid.value = false;
  }

  void resetAttempts() {
    attemptCount.value = 0;
  }

  void incrementAttempt() {
    attemptCount.value++;
  }

  bool validatePin(String enteredPin) {
    const validPin = '1234';
    incrementAttempt();
    if (enteredPin == validPin) {
      resetAttempts();
      return true;
    } else if (attemptCount.value >= maxAttempts) {
      Get.snackbar('Error', 'Too many attempts. Please use the correct Pin.',
          backgroundColor: ColorUtils.Purple400,
          colorText: ColorUtils.WhiteColor);
      return false;
    }
    return false;
  }

  bool canSave(double amount) {
    return amount > 0 && amount <= availableBalance.value;
  }

  void saveAmount() {
    try {
      double parsedAmount = double.parse(enteredAmount.value);
      if (canSave(parsedAmount)) {
        var pocket =
            pockets.firstWhere((p) => p['name'] == selectedPocket.value);
        double currentAmount =
            double.parse(pocket['amountSaved'].replaceAll(',', ''));
        double newAmount = currentAmount + parsedAmount;

        pocket['amountSaved'] = newAmount.toStringAsFixed(2);
        pocket['percentage'] = (newAmount /
                double.parse(pocket['targetAmount'].replaceAll(',', ''))) *
            100;
        availableBalance.value -= parsedAmount;

        resetPin();
        update();
      } else {
        Get.snackbar('Error', 'Invalid amount or insufficient balance.',
            backgroundColor: ColorUtils.Purple400,
            colorText: ColorUtils.WhiteColor);
      }
    } catch (e) {
      Get.snackbar(
          'Error', 'Invalid amount format. Please enter a valid number.',
          backgroundColor: ColorUtils.Purple400,
          colorText: ColorUtils.WhiteColor);
      print('Error parsing amount: $e');
    }
  }
}
