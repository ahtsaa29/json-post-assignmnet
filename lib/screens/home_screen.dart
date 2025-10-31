import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:json_post_app/models/post.dart';
import 'package:json_post_app/screens/post_detail_screen.dart';
import '../controllers/post_controller.dart';
import 'form_screen.dart';
part 'widgets/post_error.dart';
part 'widgets/post_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PostController postController = Get.find<PostController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        label: const Text("Contact Form"),
        onPressed: () => Get.to(() => const FormScreen()),
        icon: const Icon(Icons.edit_document),
      ),
      appBar: AppBar(title: const Text('Posts')),
      body: Obx(() {
        if (postController.isLoading.value && postController.posts.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (postController.error.value.isNotEmpty &&
            postController.posts.isEmpty) {
          return PostError(postController: postController);
        }

        return RefreshIndicator(
          onRefresh: () => postController.fetchPosts(),
          child: ListView.builder(
            itemCount: postController.posts.length,
            itemBuilder: (context, index) {
              final post = postController.posts[index];
              return PostTile(post: post);
            },
          ),
        );
      }),
    );
  }
}
