import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/country_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(countryProvider.notifier).fetchCountries();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(countryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Countries")),

      body: Builder(
        builder: (_) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null && state.error!.isNotEmpty) {
            return Center(child: Text(state.error ?? 'An error occurred'));
          }

          return ListView.builder(
            itemCount: state.countries.length,

            itemBuilder: (context, index) {
              final country = state.countries[index];

              return Card(
                child: ListTile(
                  leading: Image.network(
                    errorBuilder: (context, error, stackTrace) {
                      debugPrint('Error loading image: $error $stackTrace');
                      return const Icon(Icons.flag);
                    },
                    country.flag,
                    width: 50,
                  ),

                  title: Text(country.name),

                  subtitle: Text(country.capital ?? 'No Capital'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
