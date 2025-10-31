import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/post.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class PostController extends GetxController {
  final ApiService _apiService = ApiService();
  final DatabaseService _dbService = Get.find<DatabaseService>();

  var posts = <Post>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }

  Future<void> loadPosts() async {
    try {
      isLoading.value = true;
      error.value = '';

      final cachedPosts = await _dbService.getPosts();

      if (cachedPosts.isNotEmpty) {
        posts.value = cachedPosts;
        isLoading.value = false;
        return;
      }

      await fetchPosts();
    } catch (e) {
      error.value = e.toString();
      isLoading.value = false;
    }
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      error.value = '';

      final fetchedPosts = await _apiService.fetchPosts();
      log("fetchedPosts: $fetchedPosts");
      posts.value = fetchedPosts;

      await _dbService.insertPosts(fetchedPosts);

      error.value = '';
    } catch (e) {
      error.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to fetch posts: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.shade50,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updatePost(Post updatedPost) async {
    try {
      await _dbService.updatePost(updatedPost);
      final index = posts.indexWhere((post) => post.id == updatedPost.id);
      if (index != -1) {
        posts[index] = updatedPost;
        posts.refresh();
      }

      Get.snackbar(
        'Success',
        'Post updated successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.shade50,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update post: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.shade50,
      );
    }
  }

  Post? getPostById(int id) {
    try {
      return posts.firstWhere((post) => post.id == id);
    } catch (e) {
      return null;
    }
  }
}
