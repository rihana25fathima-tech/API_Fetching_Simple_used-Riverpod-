import 'package:api_fetchingg/model/post_model.dart';
import 'package:api_fetchingg/service/post_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final postProvider = FutureProvider<PostModel>((ref) {
  return PostService().fetchpostt();
},);