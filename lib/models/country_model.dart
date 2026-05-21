class CountryModel {
  final String name;
  final String? capital;
  final String flag;
  final String region;

  CountryModel({
    required this.name,
    this.capital,
    required this.flag,
    required this.region,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      name: json['name']['common'] ?? '',
      capital: json['capital'] != null && json['capital'].isNotEmpty
          ? json['capital'][0]
          : 'No Capital',
      flag: json['flags']['png'] ?? '',
      region: json['region'] ?? 'Unknown',
    );
  }
}
