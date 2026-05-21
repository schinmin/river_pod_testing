import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod/provider/country_state.dart';
import 'package:river_pod/service/country_service.dart';

final countryServiceProvider = Provider<CountryService>((ref) {
  return CountryService();
});

class CountryNotifier extends Notifier<CountryState> {
  @override
  CountryState build() {
    return CountryState(countries: [], isLoading: false, error: '');
  }

  Future<void> fetchCountries() async {
    state = state.copyWith(
      isLoading: true,
      error: String.fromCharCode(0x1F680),
    );
    try {
      final countryService = ref.read(countryServiceProvider);
      final countries = await countryService.fetchCountries();
      state = state.copyWith(countries: countries, isLoading: false, error: '');
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final countryProvider = NotifierProvider<CountryNotifier, CountryState>(
  () => CountryNotifier(),
);
