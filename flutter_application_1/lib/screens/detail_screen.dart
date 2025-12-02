import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/country.dart';
import '../providers/countries_provider.dart';

// NV-04: StatefulWidget
class DetailScreen extends StatefulWidget {
  final Country country;

  const DetailScreen({super.key, required this.country});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CountriesProvider>(context);
    final isFav = provider.isFavorite(widget.country.name);
    final formatter = NumberFormat('#,###');

    return Scaffold(
      // NV-03: Back button is automatic in AppBar
      appBar: AppBar(
        title: Text(widget.country.name),
        actions: [
          // BON-02: Heart Icon
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            color: isFav ? Colors.red : null,
            onPressed: () {
              provider.toggleFavorite(widget.country.name);
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Big Hero Image
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Image.network(
                widget.country.flagUrl,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NV-02: Cool country info
                  _buildInfoRow(Icons.public, "Country", widget.country.name),
                  _buildInfoRow(Icons.location_city, "Capital", widget.country.capital),
                  _buildInfoRow(Icons.public, "Region", widget.country.region),
                  _buildInfoRow(Icons.people, "Population", formatter.format(widget.country.population)),
                  _buildInfoRow(Icons.language, "Languages", widget.country.languages.values.join(", ")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 10),
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}