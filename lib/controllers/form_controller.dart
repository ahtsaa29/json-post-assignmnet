import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  var nameValid = false.obs;
  var emailValid = false.obs;
  var phoneValid = false.obs;
  var isSubmitting = false.obs;

  var nameError = Rx<String?>(null);
  var emailError = Rx<String?>(null);
  var phoneError = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    nameController.addListener(validateName);
    emailController.addListener(validateEmail);
    phoneController.addListener(validatePhone);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  void validateName() {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      nameError.value = 'Name is required';
      nameValid.value = false;
    } else if (name.length < 2) {
      nameError.value = 'Name must be at least 2 characters';
      nameValid.value = false;
    } else if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(name)) {
      nameError.value = 'Name can only contain letters';
      nameValid.value = false;
    } else {
      nameError.value = null;
      nameValid.value = true;
    }
  }

  void validateEmail() {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      emailError.value = 'Email is required';
      emailValid.value = false;
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      emailError.value = 'Enter a valid email address';
      emailValid.value = false;
    } else {
      emailError.value = null;
      emailValid.value = true;
    }
  }

  void validatePhone() {
    final phone = phoneController.text.trim();
    if (phone.isEmpty) {
      phoneError.value = 'Phone number is required';
      phoneValid.value = false;
    } else if (!RegExp(r'^\d{10}$').hasMatch(phone)) {
      phoneError.value = 'Enter a valid 10-digit phone number';
      phoneValid.value = false;
    } else {
      phoneError.value = null;
      phoneValid.value = true;
    }
  }

  bool get isFormValid =>
      nameValid.value && emailValid.value && phoneValid.value;

  Future<void> submitForm() async {
    if (!isFormValid) return;

    isSubmitting.value = true;

    await Future.delayed(const Duration(seconds: 2));

    isSubmitting.value = false;

    Get.dialog(
      AlertDialog(
        title: const Text('Success'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Form submitted successfully!'),
            const SizedBox(height: 16),
            Text('Name: ${nameController.text}'),
            Text('Email: ${emailController.text}'),
            Text('Phone: ${phoneController.text}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              nameController.clear();
              emailController.clear();
              phoneController.clear();
            },
            child: const Text('OK'),
          ),
        ],
        backgroundColor: Colors.blue.shade50,
      ),
    );
  }
}
