import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/bloc_levels/repo_levels.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/models/levels_model.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quete_part.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class Quetes extends StatefulWidget {
  final int index1;
  final int? index2;
  const Quetes({Key? key, required this.index1, this.index2}) : super(key: key);

  @override
  State<Quetes> createState() => _QuetesState();
}

class _QuetesState extends State<Quetes> {
  int sommeparrainage = 0;
  String namedata = "";
  String imagedata = "";
  String image_name = "noempty.png";
  late double score = 0.0;

  final LevelsController levelsController = Get.put(LevelsController());
  late double scores = 0.0;
  late int currentLocal = 1;

  @override
  void initState() {
    super.initState();
    loadUserData();
    currentLocal = 1;
    _loadCurrentLocal();
  }

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
  }

  void loadUserData() async {
    await Get.put(LevelsController());
    await ActiveBalanceManager().loadActiveBalance();
    await NameuserManager().loadNameuser();
    namedata = NameuserManager().nameuser;
    await ImageManager().loadImage();
    imagedata = ImageManager().image;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        drawer: NavigationDrawerWidget(),
        body: FutureBuilder(
          future: levelsController.fetchLevels(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: LoadingAnimationWidget.inkDrop(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppConst.text,
                  size: 35,
                ),
              );
            } else if (snapshot.hasError) {
              return Center(child: Lottie.asset('assets/images/emptybox.json'));
            } else {
              namedata = NameuserManager().nameuser;
              imagedata = ImageManager().image;

              var questshort =
                  levelsController.levels[0].levels![widget.index1].quests!;

              return quete_part(levelsController, questshort, widget.index1);
            }
          },
        ),
      ),
    );
  }
}

bool checkContents(
    List<Content> contents, int userLeadsCount, int appUsersCount) {
  for (final content in contents) {
    if (content.userQuestContent == null) return false;
    switch (content.type) {
      case 'survey':
        {
          if (content.userQuestContent == null ||
              content.userQuestContent!.finishedAt == null) {
            return false;
          }
          break;
        }
      case 'lead':
        {
          if (content.requiredLeadsCount == null ||
              content.requiredLeadsCount! > userLeadsCount) {
            return false;
          }
          break;
        }
      case 'lesson':
        {
          if (content.userQuestContent == null ||
              content.userQuestContent!.finishedAt == null) {
            return false;
          }
          break;
        }
      case 'app_user':
        {
          if (content.requiredAppUsersCount == null ||
              content.requiredAppUsersCount! > appUsersCount) {
            return false;
          }
          break;
        }
      // default:
      //   return true;
    }
  }
  return true;
}
