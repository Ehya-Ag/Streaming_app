import 'dart:math';
import 'package:flutter/material.dart';

class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  List<Map<String, String>> _genererDiffusions() {
    final random = Random();
    final now = DateTime.now();
    return List.generate(5, (index) {
      final jourAleatoire = random.nextInt(365);
      final date = now.subtract(Duration(days: jourAleatoire));
      return {
        'titre': 'Diffusion ${index + 1}',
        'date': '${date.year}-${date.month}-${date.day}',
      };
    })..sort((a, b) => b['date']!.compareTo(a['date']!));
  }

  @override
  Widget build(BuildContext context) {
    final diffusions = _genererDiffusions();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image de couverture + AppBar custom superposée
          Stack(
            children: [
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 32,
                left: 8,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Positioned(
                top: 32,
                right: 8,
                child: IconButton(
                  icon: const Icon(Icons.favorite_border, color: Colors.white),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          // Bandeau titre
          Container(
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nomStream,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text(chaineRadio,
                    style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          // Liste des diffusions
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final diffusion = diffusions[index];
                return Row(
                  children: [
                    Text(diffusion['titre']!,
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    const Icon(Icons.volume_up),
                    const SizedBox(width: 16),
                    Text('Date: ${diffusion['date']!}',
                        style: const TextStyle(color: Colors.grey)),
                  ],
                );
              },
              separatorBuilder: (_, __) => const Divider(),
              itemCount: diffusions.length,
            ),
          ),
        ],
      ),
    );
  }
}
