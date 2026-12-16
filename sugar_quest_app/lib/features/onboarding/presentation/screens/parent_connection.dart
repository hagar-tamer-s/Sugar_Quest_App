import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/widgets/btn.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/widgets/custom_txt_btn.dart';

class ParentConnection extends StatefulWidget {
  const ParentConnection({super.key});

  @override
  State<ParentConnection> createState() => _ParentConnection();
}

class _ParentConnection extends State<ParentConnection> {
  @override
  Widget build(BuildContext context) {
    int currentPage = 2;
    return Scaffold(
      backgroundColor: Color(0xffFEF9F3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              spacing: 15,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: AlignmentGeometry.topRight,
                  child: CustomTxtBtn(txt: "Skip", color: Color(0xff6236A3)),
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Stay ",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      TextSpan(
                        text: "Connected ",
                        style: TextStyle(
                          color: Color(0xff8050C5),
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      TextSpan(
                        text: "&",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      TextSpan(
                        text: "\nIn Control",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "Track your child’s progress, confirm health tasks, and stay connected with their doctor.",
                  style: TextStyle(
                    color: Color(0xff62596A),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Poppins',
                  ),
                ),
                Image.asset(
                  "assets/images/parent.png",
                  height: 330,
                  width: 350,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentPage == index
                            ? const Color(0xff8050C5)
                            : const Color(0xffE5DFD6),
                      ),
                    );
                  }),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Btn(
                    text: "Get Started",
                    icon: Icon(Icons.arrow_forward, color: Colors.white),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
