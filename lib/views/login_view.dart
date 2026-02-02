import 'package:flutter/material.dart';
import '../app_localizations.dart';

class LoginView extends StatefulWidget {
  final Function(String) onLogin;

  const LoginView({Key? key, required this.onLogin}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _nameController = TextEditingController();

  void _handleSubmit() {
    if (_nameController.text.trim().isNotEmpty) {
      widget.onLogin(_nameController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final size = MediaQuery.of(context).size;
    // Detect if keyboard is open to adjust UI spacing
    final bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      // prevents the background from being squashed
      resizeToAvoidBottomInset: false, 
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF60B5FF), Color(0xFFDCF0FF)],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  child: Column(
                    children: [
                      SizedBox(height: isKeyboardOpen ? 20 : size.height * 0.1),

                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                        height: isKeyboardOpen ? size.height * 0.12 : size.height * 0.22,
                        child: Image.asset(
                          'lib/assets/images/VisioLearn_logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'VisioLearn',
                        style: TextStyle(
                          fontSize: size.width * 0.09, 
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0C2841),
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        loc.get('app_tagline'),
                        style: const TextStyle(
                          color: Color(0xFF0C2841),
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      // Larger spacer that shrinks when keyboard is up
                      SizedBox(height: isKeyboardOpen ? 20 : size.height * 0.06),

                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 16, bottom: 8),
                              child: Text(
                                loc.get('enter_name_label'),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF0C2841),
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                            Material(
                              elevation: 8,
                              shadowColor: const Color(0x404b779d),
                              borderRadius: BorderRadius.circular(32),
                              child: TextField(
                                controller: _nameController,
                                onSubmitted: (_) => _handleSubmit(),
                                style: TextStyle(
                                  fontSize: size.width * 0.05 > 20 ? 20 : size.width * 0.05,
                                  fontWeight: FontWeight.w900,
                                  color: const Color(0xFF0C2841),
                                ),
                                decoration: InputDecoration(
                                  hintText: loc.get('name_hint'),
                                  hintStyle: const TextStyle(color: Color(0xFFC9C9C9)),
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(32),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 20,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(32),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF38A0FA),
                                      width: 3.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Start Button
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Material(
                          color: const Color(0xFFFFE588),
                          borderRadius: BorderRadius.circular(32),
                          elevation: 8,
                          shadowColor: const Color(0x404b779d),
                          child: InkWell(
                            onTap: _handleSubmit,
                            borderRadius: BorderRadius.circular(32),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    loc.get('start_button'),
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF0C2841),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Icon(
                                    Icons.arrow_forward,
                                    color: Color(0xFF0C2841),
                                    size: 24,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      
                      SizedBox(height: isKeyboardOpen ? size.height * 0.4 : 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}