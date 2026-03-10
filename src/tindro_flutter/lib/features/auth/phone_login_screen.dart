import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'provider/auth_provider.dart';
import 'package:provider/provider.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  String step = "phone";
  String phone = "";
  String otp = "";

  final phoneController = TextEditingController();
  final otpController = TextEditingController();

  void sendOtp() async {
  await context.read<AuthProvider>()
      .sendOtpToPhone(phoneController.text);
  setState(() {
    phone = phoneController.text;
    step = "otp";
  });
}


  void verifyOtp() async {
  if (otpController.text.isEmpty) {
    _toast("Enter OTP");
    return;
  }

  try {
    await context
        .read<AuthProvider>()
        .verify(otpController.text);

    _toast("Login Successful 🎉");

  
  } catch (e) {
    _toast("Invalid OTP");
     
  }
}


  void _toast(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final avatars = [
      const Offset(.28, .10),
      const Offset(.58, .05),
      const Offset(.80, .14),
      const Offset(.78, .29),
      const Offset(.22, .26),
      const Offset(.48, .35),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Center(
        child: Container(
          width: 390,
          height: 754,
          color: Colors.white,
          child: Stack(
            children: [
              /// Close button
              Positioned(
                top: 20,
                right: 20,
                child: GestureDetector(
                  onTap: () => context.go("/tindro"),
                  child: const Icon(Icons.close, size: 28),
                ),
              ),

              /// Rings
              Positioned(
                top: 140,
                left: 195,
                child: Transform.translate(
                  offset: const Offset(-120, -120),
                  child: SizedBox(
                    width: 240,
                    height: 240,
                    child: Stack(
                      children: [
                        _ring(240, Colors.pink.shade100),
                        _ring(190, Colors.pink.shade200),
                        _ring(140, Colors.pink.shade300),
                      ],
                    ),
                  ),
                ),
              ),

              /// Floating avatars
              ...avatars.asMap().entries.map((e) {
                final i = e.key;
                final pos = e.value;
                return Positioned(
                  left: 390 * pos.dx - 30,
                  top: 754 * pos.dy - 30,
                  child: _avatar(i),
                );
              }),

              /// Center avatar
              Positioned(
                top: 90,
                left: 195 - 48,
                child: _centerAvatar(),
              ),

              /// Content
              Column(
                children: [
                  const Spacer(flex: 4),

                  const Text(
                    "Welcome to Tindro",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Login with your mobile number",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.purple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: step == "phone" ? _phoneUI() : _otpUI(),
                  ),

                  const Spacer(),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _phoneUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Mobile Number", style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),

        Row(
          children: [
            const Text("+91", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: "Enter phone number",
                  border: InputBorder.none,
                ),
              ),
            )
          ],
        ),

        const SizedBox(height: 30),

       ElevatedButton(
            onPressed: context.watch<AuthProvider>().loading
                ? null
                : sendOtp,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple.shade700,
              minimumSize: const Size(double.infinity, 56),
              shape: const StadiumBorder(),
            ),
            child: context.watch<AuthProvider>().loading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(
                    "Send OTP",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
          ),

      ],
    );
  }

  Widget _otpUI() {
    return Column(
      children: [
        Text("OTP sent to $phone"),

        const SizedBox(height: 20),

        TextField(
          controller: otpController,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          decoration: const InputDecoration(hintText: "____"),
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: context.watch<AuthProvider>().loading
              ? null
              : verifyOtp,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            minimumSize: const Size(double.infinity, 56),
            shape: const StadiumBorder(),
          ),
          child: context.watch<AuthProvider>().loading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  "Verify & Continue",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
        ),


        TextButton(
          onPressed: () => setState(() => step = "phone"),
          child: const Text("Change Number"),
        )
      ],
    );
  }

  static Widget _ring(double size, Color color) {
    return Center(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 15),
        ),
      ),
    );
  }

  static Widget _avatar(int i) {
    final men = ["41.jpg", "43.jpg", "45.jpg"];
  final women = ["40.jpg", "42.jpg", "44.jpg"];

  final isWoman = i.isEven;
  final file = isWoman
      ? women[i ~/ 2]
      : men[i ~/ 2];
      
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        image: DecorationImage(
          image: AssetImage(
               "assets/images/${isWoman ? "women" : "men"}/$file",
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  static Widget _centerAvatar() {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 8),
        image: const DecorationImage(
         image: AssetImage(
                            "assets/images/68.jpg",
                          ),
                          fit: BoxFit.cover,

        ),
      ),
    );
  }
}
