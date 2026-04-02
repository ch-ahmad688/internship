import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:internship/Portfolio/Models.dart';
import 'package:internship/Portfolio/Read.dart';

import '../db_helper.dart';

class HomepageController extends GetxController {
  RxString imagePath = ''.obs;
  RxBool isLoading = false.obs;

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController bioController;

  final DbHelper dbHelper = DbHelper();
  Rx<Models?> profileData = Rx<Models?>(null);

  @override
  void onInit() {
    super.onInit();
    initializedController();
    loadProfile();
  }

  void initializedController() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    bioController = TextEditingController();
  }

  Future<void> loadProfile() async {
    try {
      List<Models> profiles = await dbHelper.getModels();
      if (profiles.isNotEmpty) {
        profileData.value = profiles.last;
        nameController.text = profiles.last.name;
        emailController.text = profiles.last.email;
        bioController.text = profiles.last.bio;
        imagePath.value = profiles.last.profileimage ?? '';
      }
    } catch (e) {
      Get.snackbar('Error', 'profile is not loading due to some error');
    }
  }

  Future getImage() async {
    final ImagePicker _picker = ImagePicker();
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      imagePath.value = image.path;
    }
  }

  Future<void> saveProfile() async {
    if (!validateForm()) return;

    isLoading.value = true;
    try {
      Models profile = Models(
        id: profileData.value?.id,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        bio: bioController.text.trim(),
        profileimage: imagePath.value,
      );

      if (profileData.value?.id != null) {
        await dbHelper.update(profile);
        Get.snackbar('Successful', 'Profile is updated');
      } else {
        await dbHelper.insert(profile);
        Get.snackbar('Successful', 'Profile is created');
      }
      await loadProfile();

      Get.off(() => const ProfileReadPage());
    } catch (e) {
      Get.snackbar('Error', 'Profile is not safe: $e');
    } finally {
      isLoading.value = false;
    }
  }


  bool validateForm() {
    if (nameController.text.isEmpty) {
      Get.snackbar('Error', 'Name Field is empty');
      return false;
    }
    if (emailController.text.isEmpty || !GetUtils.isEmail(emailController.text)) {
      Get.snackbar('Error', 'Write correct email');
      return false;
    }
    return true;
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    bioController.dispose();
    super.onClose();
  }
}