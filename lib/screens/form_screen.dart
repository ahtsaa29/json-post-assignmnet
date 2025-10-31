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

class FormScreen extends StatelessWidget {
  const FormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FormController controller = Get.put(FormController());

    return Scaffold(
      appBar: AppBar(title: const Text('User Form')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(
              () => TextField(
                controller: controller.nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  hintText: 'Enter your name',
                  border: const OutlineInputBorder(),
                  errorText: controller.nameError.value,
                  prefixIcon: const Icon(Icons.person),
                  suffixIcon:
                      controller.nameController.text.isNotEmpty
                          ? Icon(
                            controller.nameValid.value
                                ? Icons.check_circle
                                : Icons.error,
                            color:
                                controller.nameValid.value
                                    ? Colors.blue
                                    : Colors.red,
                          )
                          : null,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => TextField(
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'Enter your email',
                  border: const OutlineInputBorder(),
                  errorText: controller.emailError.value,
                  prefixIcon: const Icon(Icons.email),
                  suffixIcon:
                      controller.emailController.text.isNotEmpty
                          ? Icon(
                            controller.emailValid.value
                                ? Icons.check_circle
                                : Icons.error,
                            color:
                                controller.emailValid.value
                                    ? Colors.blue
                                    : Colors.red,
                          )
                          : null,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => TextField(
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Phone',
                  hintText: 'Enter 10-digit phone number',
                  border: const OutlineInputBorder(),
                  errorText: controller.phoneError.value,
                  prefixIcon: const Icon(Icons.phone),
                  suffixIcon:
                      controller.phoneController.text.isNotEmpty
                          ? Icon(
                            controller.phoneValid.value
                                ? Icons.check_circle
                                : Icons.error,
                            color:
                                controller.phoneValid.value
                                    ? Colors.blue
                                    : Colors.red,
                          )
                          : null,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Obx(
              () => ElevatedButton(
                onPressed:
                    controller.isFormValid && !controller.isSubmitting.value
                        ? controller.submitForm
                        : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child:
                    controller.isSubmitting.value
                        ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                        : const Text(
                          'Submit',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
