import 'dart:convert';

import 'package:recipes_dummy_json/data/network.dart';
import 'package:recipes_dummy_json/domain/model.dart';

class RecipesService {
  static Future<RecipesModel?> getRecipes({int limit = 50}) async {
    //try {
      final response = await Network.request(
        api: Network.apiRecipes,
        method: RequestMethod.get,
      );
      if (response != null) {
        final data = jsonDecode(response);
        return RecipesModel.fromJson(data);
      }
      return null;
    //} catch (e) {
    //  print('Error: $e');
    //  return null;
    //}
  }
}
