import 'package:flutter_svg/svg.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:material_ui/material_ui.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});
  @override
  State<StatefulWidget> createState() {
    return _LoginFormState();
  }
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailBoxController = TextEditingController();
  final TextEditingController _passwordBoxController = TextEditingController();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 6),
        SizedBox(
          width: context.widthOfPercentage(94),
          child: Form(
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Email",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight(700),
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [DownShadow],
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 12,
                      ),

                      child: TextFormField(
                        controller: _emailBoxController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "abc@company.com",
                          icon: const Icon(
                            Icons.email_outlined,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Password",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight(700),
                            color: Colors.black,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text("forgot password? "),
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x07000000),
                            blurRadius: 12,
                            offset: Offset.fromDirection(1.5, 4),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 12,
                      ),

                      child: TextFormField(
                        obscureText: true,
                        controller: _passwordBoxController,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "●●●●●●●●●",
                          icon: const Icon(
                            Icons.lock_outline,
                            color: Colors.black,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.remove_red_eye_outlined,
                              color: Colors.black38,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                Container(
                  width: context.widthOfPercentage(94),
                  alignment: AlignmentGeometry.center,
                  decoration: BoxDecoration(
                    color: SEEDCOLOR,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [DownShadow],
                  ),
                  child: TextButton(
                    onPressed: () {},
                    child: Row(
                      spacing: 12,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.gavel_outlined,
                          color: Colors.white,
                          size: 24,
                        ),
                        const Text(
                          "Log In to HamroBid",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight(700),
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        const Row(
          children: [
            Expanded(child: Divider(thickness: 1, color: Colors.black26)),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                vertical: 0,
                horizontal: 12,
              ),
              child: Text(
                "OR CONTINUE WITH",
                style: TextStyle(
                  fontWeight: FontWeight(600),
                  color: Colors.black38,
                ),
              ),
            ),
            Expanded(child: Divider(thickness: 1, color: Colors.black26)),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [DownShadow],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Color(0xffe8e8e8)),
          ),

          child: TextButton(
            style: TextButton.styleFrom(
              elevation: 2.0,
              backgroundColor: Colors.transparent,
              overlayColor: Colors.transparent,
            ),
            onPressed: () {},
            child: Row(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                SvgPicture.asset("assets/images/google_icon.svg", height: 24),
                const Text(
                  "Continue with Google",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(550),
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 8),
        Row(
          spacing: 0,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("New to HamroBid?"),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: Colors.transparent,
                overlayColor: Colors.transparent,
                padding: EdgeInsetsDirectional.only(start: 6),
              ),
              child: const Text("Create an account"),
            ),
          ],
        ),
      ],
    );
  }
}
