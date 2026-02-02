import 'package:flutter/material.dart';

class AppContainerWidget extends StatelessWidget {
  final Widget child;
  final bool hasScrolling;
  final EdgeInsets? contentPadding;
  final bool hasShadow;

  const AppContainerWidget({
    super.key,
    required this.child,
    this.hasScrolling = true,
    this.contentPadding,
    this.hasShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final double responsiveMaxWidth = screenSize.width > 600 ? 500 : double.infinity;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: responsiveMaxWidth),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFFDFDFF),
                boxShadow: hasShadow ? [
                  BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)
                ] : null,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
