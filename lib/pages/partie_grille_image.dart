import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';
import '../models/emission.dart';
import 'identification_streaming.dart';

class PartieGrilleImage extends StatelessWidget {
  const PartieGrilleImage({super.key});

  // Liste statique des émissions pour la démo
  List<Emission> get _emissions => const [
        Emission(
            tag: 'docu',
            image: 'assets/images/docu.jpeg',
            titre: 'Documentaires',
            chaine: 'Radio 4'),
        Emission(
            tag: 'mode',
            image: 'assets/images/mode.jpeg',
            titre: 'Tendances Mode',
            chaine: 'Radio 3'),
        Emission(
            tag: 'enquete',
            image: 'assets/images/enquete.jpeg',
            titre: 'Enquête Criminelles',
            chaine: 'Radio 2'),
        Emission(
            tag: 'foot',
            image: 'assets/images/foot.jpeg',
            titre: 'Match de Foot',
            chaine: 'Radio 5'),
        Emission(
            tag: 'meteo',
            image: 'assets/images/meteo.jpeg',
            titre: 'Streaming Météo',
            chaine: 'Radio 1'),
        Emission(
            tag: 'news',
            image: 'assets/images/news.jpeg',
            titre: 'Que des news',
            chaine: 'Radio 4'),
      ];

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 160,
      minSpacing: 12,
      children: _emissions
          .map((e) => IdentificationStreaming(
                tagStream: e.tag,
                imageStream: e.image,
                nomStream: e.titre,
                chaineRadio: e.chaine,
              ))
          .toList(),
    );
  }
}