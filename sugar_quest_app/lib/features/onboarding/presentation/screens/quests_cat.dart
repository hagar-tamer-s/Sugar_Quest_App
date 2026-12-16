import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/widgets/onboarding_layout.dart';

class QuestsCat extends StatefulWidget {
  const QuestsCat({super.key, required this.controller});
  final PageController controller;
  @override
  State<QuestsCat> createState() => _QuestsCatState();
}

class _QuestsCatState extends State<QuestsCat> {
  @override
  Widget build(BuildContext context) {
    int currentPage = 1;
    return OnboardingLayout(
      title: "Turn Tasks Into",
      highlight: "\nQuests",
      description: "Make daily routines fun with playful quests, rewards, and a buddy cheering your child on.",
      image: "assets/images/cat.png",
      currentPage: currentPage,
      buttonText: "Next",
      onPressed: () {
        widget.controller.nextPage(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      },
    );
    // return Scaffold(
    //   backgroundColor: Color(0xffFEF9F3),
    //   body: SafeArea(
    //     child: Padding(
    //       padding: const EdgeInsets.all(20),
    //       child: Center(
    //         child: Column(
    //           spacing: 15,
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Align(
    //               alignment: AlignmentGeometry.topRight,
    //               child: CustomTxtBtn(),
    //             ),
    //             Text.rich(
    //               TextSpan(
    //                 children: [
    //                   TextSpan(
    //                     text: "Turn Tasks Into",
    //                     style: TextStyle(
    //                       fontSize: 28,
    //                       fontWeight: FontWeight.w700,
    //                       fontFamily: 'Poppins',
    //                     ),
    //                   ),
    //                   TextSpan(
    //                     text: "\nQuests",
    //                     style: TextStyle(
    //                       color: Color(0xff8050C5),
    //                       fontSize: 28,
    //                       fontWeight: FontWeight.w700,
    //                       fontFamily: 'Poppins',
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //             Text(
    //               "Make daily routines fun with playful quests, rewards, and a buddy cheering your child on.",
    //               style: TextStyle(
    //                 color: Color(0xff62596A),
    //                 fontSize: 15,
    //                 fontWeight: FontWeight.w400,
    //                 fontFamily: 'Poppins',
    //               ),
    //             ),
    //             Image.asset("assets/images/cat.png", height: 330, width: 350),
    //             Row(
    //               mainAxisAlignment: MainAxisAlignment.center,
    //               children: List.generate(3, (index) {
    //                 return Container(
    //                   margin: const EdgeInsets.symmetric(horizontal: 5),
    //                   width: 12,
    //                   height: 12,
    //                   decoration: BoxDecoration(
    //                     shape: BoxShape.circle,
    //                     color: currentPage == index
    //                         ? const Color(0xff8050C5)
    //                         : const Color(0xffE5DFD6),
    //                   ),
    //                 );
    //               }),
    //             ),
    //             SizedBox(
    //               width: double.infinity,
    //               child: Btn(
    //                 text: "Next",
    //                 icon: Icon(
    //                   Symbols.arrow_forward,
    //                   weight: 900,
    //                   size: 20,
    //                   color: Colors.white,
    //                 ),
    //                 onPressed: () {
    //                   widget.controller.nextPage(
    //                     duration: Duration(milliseconds: 300),
    //                     curve: Curves.easeOut,
    //                   );
    //                 },
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }
}
