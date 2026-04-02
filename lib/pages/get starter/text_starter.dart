import 'package:flutter/material.dart';
import 'package:typewritertext/typewritertext.dart';

class text_starter extends StatelessWidget {
  const text_starter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Card(
                  elevation: 10,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: TypeWriterText(
                            repeat: false,
                            text: Text(
                                "Bonjour je suis Télo, ton allié pour obtenir des cadeaux et de l'argent. Notre principe : s'entraider pour gagner ensemble. Des astuces seront à portée de main pour guider ton aventure. Bientôt, 2 autres amis te rejoindront pour t'offrir encore plus. Avant de commencer, une vérification rapide de ton âge et de ton identité, cela prend 3 min. En remerciement, profite de tes 10 premiers UCoins, échangeables contre des cadeaux ou de l'argent sur ton compte.",
                                textAlign: TextAlign.left,
                                style: Theme.of(context).textTheme.titleMedium),
                            duration: const Duration(milliseconds: 40),
                          ),
                        ),
                      ]),
                ),
              )),
        ],
      ),
    );
  }
}
