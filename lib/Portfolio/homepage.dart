import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'homepage_controller.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {

    final HomepageController controller = Get.put(HomepageController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Obx(()=> Stack(
          children: [
            Container(
              height: 188,
              width: MediaQuery.of(context).size.width,
              color: const Color(0xffFF8D76),
            ),
            Positioned(
              top: 50,
              left: 17,
              child: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(Icons.arrow_back_outlined),
                color: Colors.white,
              ),
            ),
            const Positioned(
              top: 54,
              left: 155,
              child: Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              top: 47,
              left: 335,
              child: IconButton(
                onPressed: () {
                  Get.snackbar('Share', 'Share option');
                },
                icon: const Icon(Icons.share),
                color: Colors.white,
                iconSize: 21,
              ),
            ),
            Positioned(
              top: 124,
              left: MediaQuery.of(context).size.width / 2 - 71,
              child: GestureDetector(
                onTap: (){
                  controller.getImage();
                },
                child: CircleAvatar(
                  radius: 71,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 66,
                    backgroundImage: controller.imagePath.isNotEmpty?
                    FileImage(File(controller.imagePath.value)):
                    (controller.profileData.value?.profileimage !=null&&
                        controller.profileData.value!.profileimage!.isNotEmpty)
                        ?FileImage(File(controller.profileData.value!.profileimage!))
                        :null,
                    child: controller.imagePath.isEmpty&&
                        controller.profileData.value?.profileimage == null
                        ? const Icon(Icons.person, size: 66, color: Colors.grey)
                        : null,
                  ),
                ),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 275),
                  child: Text(
                    'Change Picture',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Colors.black,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(
                    right: 275,
                    top: 25,
                  ),
                  child: Text(
                    'Username',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    controller: controller.nameController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter your username',
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(
                      right: 300,
                      top: 25
                  ),
                  child: Text(
                    'Email',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    controller: controller.emailController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter your Email',
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(
                      right: 300,
                      top: 25
                  ),
                  child: Text(
                    'Bio',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                      height: 131,
                      width: 350,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(
                              width: 1
                          )
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: TextFormField(
                          controller: controller.bioController,
                          decoration: const InputDecoration(
                              hintText: 'Enter Bio',
                              border: InputBorder.none
                          ),
                        ),
                      ),
                    ),
                Padding(
                  padding: const EdgeInsets.only(top: 25),
                  child: GestureDetector(
                    onTap: controller.isLoading.value
                        ? null
                        : () => controller.saveProfile(),
                    child: Container(
                      height: 40,
                      width: 283,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: controller.isLoading.value
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                          'Update',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        ),
      ),
    );
  }
}