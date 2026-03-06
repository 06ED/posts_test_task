import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shared.g.dart';

@riverpod
Dio dio(Ref ref) =>
    Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));
