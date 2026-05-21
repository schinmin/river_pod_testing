import 'package:dio/dio.dart';
import 'package:river_pod/constant/api_constant.dart';

import '../models/country_model.dart';

class CountryService {
  final Dio dio = Dio();

  Future<List<CountryModel>> fetchCountries() async {
    final response = await dio.get(ApiConstant.baseUrl);

    final data = response.data as List;

    return data.map((e) => CountryModel.fromJson(e)).toList();
  }
}
