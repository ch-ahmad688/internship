import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'homepage.dart';
import 'homepage_controller.dart';

class ProfileReadPage extends StatelessWidget {
  const ProfileReadPage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomepageController controller = Get.put(HomepageController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final profile = controller.profileData.value;
        final hasProfile = profile != null;

        return SingleChildScrollView(
          child: Stack(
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
                  },
                  icon: const Icon(Icons.language_outlined),
                  color: Colors.white,
                ),
              ),
              const Positioned(
                top: 54,
                left: 155,
                child: Text(
                  'Profile',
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
                    Get.snackbar('Share', 'Share profile option');
                  },
                  icon: const Icon(Icons.notifications),
                  color: Colors.white,
                  iconSize: 21,
                ),
              ),

              Positioned(
                top: 99,
                left: MediaQuery.of(context).size.width / 2 - 71,
                child: CircleAvatar(
                  radius: 71,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 66,
                    backgroundImage: hasProfile && profile.profileimage != null && profile.profileimage!.isNotEmpty
                        ? FileImage(File(profile.profileimage!))
                        : null,
                    child: !hasProfile || profile.profileimage == null
                        ? const Icon(Icons.person, size: 66, color: Colors.grey)
                        : null,
                  ),
                ),
              ),

              Column(
                children: [
                  const SizedBox(height: 275),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GestureDetector(
                      onTap: () {
                        Get.to(() => const Homepage());
                      },
                      child: Container(
                        height: 40,
                        width: 120,
                        decoration: BoxDecoration(
                          color:Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            'Edit Profile',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Username',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hasProfile ? profile.name : 'No username set',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Email',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hasProfile ? profile.email : 'No email set',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Bio',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hasProfile && profile.bio.isNotEmpty
                              ? profile.bio
                              : 'No bio added yet',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}