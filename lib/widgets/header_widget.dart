import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final String title;
  final List<HeaderAction> actions;

  const HeaderWidget({
    super.key, 
    required this.title,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF60B5FF),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.23),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (actions.isNotEmpty)
            Row(
              children: _buildActionButtons(actions),
            ),
        ],
      ),
    );
  }

  List<Widget> _buildActionButtons(List<HeaderAction> actions) {
    List<Widget> buttons = [];
    for (int i = 0; i < actions.length; i++) {
      if (i > 0) {
        buttons.add(const SizedBox(width: 12));
      }
      buttons.add(
        _HeaderButton(
          icon: actions[i].icon,
          onPressed: actions[i].onPressed,
        ),
      );
    }
    return buttons;
  }
}

class HeaderAction {
  final IconData icon;
  final VoidCallback onPressed;

  const HeaderAction({
    required this.icon,
    required this.onPressed,
  });
}

class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _HeaderButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withOpacity(0.1),
      borderRadius: BorderRadius.circular(25),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(25),
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Icon(
            icon,
            size: 24,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
