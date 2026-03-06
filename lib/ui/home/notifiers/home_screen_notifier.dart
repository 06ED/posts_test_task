import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/di/shared.dart';
import '../../../domain/models/post.dart';

part 'home_screen_notifier.g.dart';

@riverpod
class HomeScreenNotifier extends _$HomeScreenNotifier {
  late final Dio _dio = ref.read(dioProvider);

  @override
  Future<List<Post>> build() async {
    final response = await _dio.get(
      '/posts',
      options: .new(headers: {'Accept': 'application/json'}),
    );

    return (response.data as List).map((e) => Post.fromJson(e)).toList();
  }
}
