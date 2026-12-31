import 'dart:developer';

import 'package:flutter_svg/svg.dart';
import 'package:hamro_bid/imports/SomeConstants.dart';
import 'package:hamro_bid/imports/colors.dart';
import 'package:hamro_bid/pages/navigation.dart';
import 'package:hamro_bid/pages/rootPage.dart';
import 'package:hamro_bid/services/auth.dart';
import 'package:hamro_bid/services/network/register.dart';
import 'package:hamro_bid/services/validators.dart';
import 'package:material_ui/material_ui.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});
  @override
  State<StatefulWidget> createState() {
    return _RegisterFormState();
  }
}

class _RegisterFormState extends State<RegisterForm> {
  final TextEditingController _nameBoxController = TextEditingController();
  final TextEditingController _emailBoxController = TextEditingController();
  final TextEditingController _passwordBoxController = TextEditingController();
  bool _passOpen = false;
  String? _nameError;
  String? _emailError;
  String? _passError;
  bool _policyAgreed = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _nameBoxController.dispose();
    _emailBoxController.dispose();
    _passwordBoxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.heightOfPercentage(69),

      child: ListView(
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
                        "Full Name",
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
                          controller: _nameBoxController,
                          onChanged: (_) {
                            setState(() {
                              _nameError = null;
                            });
                          },
                          decoration: InputDecoration(
                            errorText: _nameError,
                            border: InputBorder.none,
                            hintText: "Ram Bahadur",
                            icon: const Icon(
                              Icons.person_2_outlined,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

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
                          onChanged: (_) {
                            setState(() {
                              _emailError = null;
                            });
                          },
                          decoration: InputDecoration(
                            errorText: _emailError,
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

                  const SizedBox(height: 16),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                          controller: _passwordBoxController,
                          obscureText: !_passOpen,
                          onChanged: (_) {
                            setState(() {
                              _passError = null;
                            });
                          },
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            errorText: _passError,
                            border: InputBorder.none,
                            hintText: "Create a strong password",
                            icon: const Icon(
                              Icons.lock_outline,
                              color: Colors.black,
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                if (!mounted) return;
                                setState(() {
                                  _passOpen = !_passOpen;
                                });
                              },
                              icon: Icon(
                                (_passOpen)
                                    ? Icons.visibility_off_outlined
                                    : Icons.remove_red_eye_outlined,
                                color: Colors.black38,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Checkbox(
                        value: _policyAgreed,
                        onChanged: (value) {
                          if (value == null) {
                            _policyAgreed = false;
                          } else {
                            _policyAgreed = value;
                          }
                          if (!mounted) return;
                          setState(() {});
                        },
                      ),
                      const Text("I agree to "),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(padding: EdgeInsets.all(0)),
                        child: const Text("HamroBid Terms of Services"),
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
                      onPressed: () async {
                        if (!_policyAgreed) {
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "You must agree to the TOS to proceed.",
                              ),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        } else {
                          if (!mounted) return;
                          setState(() {
                            if (!isValidName(_nameBoxController.text)) {
                              _nameError =
                                  "Name must be atleast 3 characters long";
                            }
                            if (!isValidEmail(_emailBoxController.text)) {
                              _emailError = "Invalid Email";
                            }

                            if (!isValidPassword(_passwordBoxController.text)) {
                              _passError =
                                  "Password must be atleast 8 characters long";
                            }
                          });
                          if (isValidName(_nameBoxController.text) &&
                              isValidEmail(_emailBoxController.text) &&
                              isValidPassword(_passwordBoxController.text)) {
                            final resp = await register(
                              _emailBoxController.text,
                              _passwordBoxController.text,
                              _nameBoxController.text,
                            );
                            log("LOGGED? :${resp.ok}");
                            if (!mounted) return;
                            if (resp.ok) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => RootPage(),
                                ),
                                (_) => false,
                              );
                            } else {
                              if (resp.err?.error_type != "Validation Error") {
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Error: ${resp.err?.msg ?? "Uknown"}",
                                    ),
                                  ),
                                );
                              } else if (resp.err?.loc != null) {
                                final locs = resp.err?.loc ?? [];
                                for (var l in locs) {
                                  if (l == "email") {
                                    _emailError = "Invalid Email";
                                  } else if (l == "password") {
                                    _passError = "Invalid Password";
                                  } else if (l == "full_name") {
                                    _nameError = "Invalid Name";
                                  }
                                }
                              }
                              if (!mounted) return;
                              setState(() {});
                            }
                          }
                        }
                      },
                      child: Row(
                        spacing: 4,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Create an Account",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight(700),
                              fontSize: 18,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 24,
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
              onPressed: () async {
                final resp = await handleOauth();
                if (resp.ok) {
                  log("Registered and Logged in");
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => RootPage()),
                    (_) => false,
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Error: ${resp.err?.msg ?? "Unknown"}"),
                    ),
                  );
                  log('Err: ${resp.err?.msg ?? "UnKnown"}');
                }
              },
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
              const Text("Already have an account?"),
              TextButton(
                onPressed: () {
                  if (!mounted) return;
                  loginPageIdx.value = 0;
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  overlayColor: Colors.transparent,
                  padding: EdgeInsetsDirectional.only(start: 0, end: 6),
                ),
                child: const Text("Log in"),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
