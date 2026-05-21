import 'package:river_pod/models/country_model.dart';

class CountryState {
  final List<CountryModel> countries;
  final bool isLoading;
  final String? error;
  CountryState({required this.countries, required this.isLoading, this.error});

  CountryState copyWith({
    List<CountryModel>? countries,
    bool? isLoading,
    String? error,
  }) {
    return CountryState(
      countries: countries ?? this.countries,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
