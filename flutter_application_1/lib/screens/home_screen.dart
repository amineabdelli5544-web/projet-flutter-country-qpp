import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/countries_provider.dart';
import '../widgets/country_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch data immediately
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CountriesProvider>(context, listen: false).fetchCountries();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // MS-01: App Structure
      appBar: AppBar(
        title: const Text("Country Explorer"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search countries...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: (value) {
                // BON-01: Search trigger
                Provider.of<CountriesProvider>(context, listen: false).searchCountries(value);
              },
            ),
          ),
        ),
      ),
      body: Consumer<CountriesProvider>(
        builder: (context, provider, child) {
          // DH-04: Loading Spinner
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // DH-03: Error Handling
          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.errorMessage!),
                  ElevatedButton(
                    onPressed: provider.fetchCountries,
                    child: const Text("Retry"),
                  )
                ],
              ),
            );
          }

          // MS-05: Pull to refresh
          return RefreshIndicator(
            onRefresh: provider.fetchCountries,
            // MS-02: Grid View
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: provider.countries.length,
              itemBuilder: (context, index) {
                final country = provider.countries[index];
                return CountryCard(
                  country: country,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(country: country),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}