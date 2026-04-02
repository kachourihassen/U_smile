class OnboardingContents {
  final String title;
  final String image;
  final String desc;

  OnboardingContents({
    required this.title,
    required this.image,
    required this.desc,
  });
}

List<OnboardingContents> contents = [
  OnboardingContents(
    title: "Inviter vos proche",
    image: "assets/images/pngegg.png",
    desc: "Remember to keep track of your professional accomplishments.",
  ),
  OnboardingContents(
    title: "Gagner des U-Coins",
    image: "assets/images/pngegg.png",
    desc:
        "Bonjour je suis Télo, ton allié pour obtenir des cadeaux et de l'argent. Notre principe : s'entraider pour gagner ensemble. Des astuces seront à portée de main pour guider ton aventure. Bientôt, 2 autres amis te rejoindront pour t'offrir encore plus. Avant de commencer, une vérification rapide de ton âge et de ton identité, cela prend 3 min. En remerciement, profite de tes 10 premiers UCoins, échangeables contre des cadeaux ou de l'argent sur ton compte.",
  ),
  OnboardingContents(
    title: "Get notified when work happens",
    image: "assets/images/pngegg.png",
    desc:
        "Take control of notifications, collaborate live or on your own time.",
  ),
];
