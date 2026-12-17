import 'package:flutter/material.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/widgets/onboarding_layout.dart';

class CareMode extends StatelessWidget {
  const CareMode({super.key, required this.controller});
  final PageController controller;
  @override
  Widget build(BuildContext context) {
    int currentPage = 0;
    return OnboardingLayout(
      title: "Care Made",
      highlight: "\nEasier",
      description: "Keep your child’s daily diabetes care organized in one friendly place.\n",
      image: "assets/images/Onboarding illustration · Uploaded artwork.png",
      currentPage: currentPage,
      buttonText: "Next",
      onPressed: () {
        controller.nextPage(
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
    //                     text: "Care Made",
    //                     style: TextStyle(
    //                       fontSize: 28,
    //                       fontWeight: FontWeight.w700,
    //                       fontFamily: 'Poppins',
    //                     ),
    //                   ),
    //                   TextSpan(
    //                     text: "\nEasier",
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
    //               "Keep your child’s daily diabetes care organized in one friendly place.",
    //               style: TextStyle(
    //                 color: Color(0xff62596A),
    //                 fontSize: 15,
    //                 fontWeight: FontWeight.w400,
    //                 fontFamily: 'Poppins',
    //               ),
    //             ),
    //             Image.asset(
    //               "assets/images/Onboarding illustration · Uploaded artwork.png",
    //               height: 330,
    //               width: 350,
    //             ),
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
    //                   controller.nextPage(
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
