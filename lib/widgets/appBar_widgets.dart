import 'package:flutter/material.dart';

class backwidget extends StatefulWidget {
  const backwidget({super.key});

  @override
  State<backwidget> createState() => _backwidgetState();
}

class _backwidgetState extends State<backwidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        Icons.arrow_back_ios_outlined,
        color: Colors.white.withOpacity(0.5),
      ),
    );
  }
}

class settingwidget extends StatefulWidget {
  const settingwidget({super.key});

  @override
  State<settingwidget> createState() => _settingwidgetState();
}

class _settingwidgetState extends State<settingwidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.settings, color: Colors.orange),
    );
  }
}



  // //bottomNavigationBar: Menu(),
  //     appBar: AppBar(
  //       leading: const Row(
  //         children: [
  //           backwidget(),
  //         ],
  //       ),
  //       actions: const [
  //         settingwidget(),
  //       ],
  //     ),