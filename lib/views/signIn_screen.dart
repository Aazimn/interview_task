import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:interview_task/views/home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  GoogleSignIn _googleSignIn = GoogleSignIn();


  GoogleSignInAccount? _user;

  // Google Sign-In
  Future<void> login() async {
    try {
      GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account != null) {
        setState(() => _user = account);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
    setState(() {
      _user = null;
    });
  }

  // Phone Login
  // Future<void> phoneLogin() async {
  //   TextEditingController phoneController = TextEditingController();
  //   showDialog(
  //     context: context,
  //     builder: (dialogContext) {
  //       return AlertDialog(
  //         title: const Text("Enter Phone Number"),
  //         content: TextField(
  //           controller: phoneController,
  //           keyboardType: TextInputType.phone,
  //           decoration: const InputDecoration(hintText: "+91xxxxxxxxxx"),
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () async {
  //               Navigator.pop(dialogContext);
  //               String phone = phoneController.text.trim();
  //               /// FIX 1: Apply E.164 format automatically
  //               if (!phone.startsWith("+91")) {
  //                 phone = "+91$phone";
  //               }
  //               print("📞 Sending OTP to: $phone");
  //               _phoneAuthService.sendOtp(
  //                 phoneNumber: phone,
  //                 onCodeSent: (verificationId) {
  //                   Navigator.push(
  //                     context,
  //                     MaterialPageRoute(
  //                       builder: (_) =>
  //                           OtpScreen(verificationId: verificationId),
  //                     ),
  //                   );
  //                 },
  //                 onFailed: (error) {
  //                   /// FIX 2: Use main context, NOT dialog context
  //                   ScaffoldMessenger.of(context).showSnackBar(
  //                     SnackBar(
  //                       content: Text(error.message ?? "Phone Auth Failed"),
  //                     ),
  //                   );
  //                 },
  //               );
  //             },
  //             child: const Text("Send OTP"),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           
            Container(
              height: 200,
              width: 200,
              child: Image.asset("assets/images/firebase.png"),
            ),
            SizedBox(height: 150),
            InkWell(
              onTap: () => login(),
              child: Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    "Google",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: 50,
              width: 200,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Center(
                child: Text(
                  "Phone",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
