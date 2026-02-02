import 'package:flutter/material.dart';
import 'dart:convert';
import '../models/history_item.dart';
import '../models/detected_item.dart';
import 'package:intl/intl.dart';
import '../widgets/header_widget.dart';
import '../widgets/app_container_widget.dart';
import '../app_localizations.dart';

class HistoryView extends StatefulWidget {
  final List<HistoryItem> history;
  final VoidCallback returnHome;
  final Function(DetectedItem) onSelect;

  const HistoryView({
    super.key,
    required this.history,
    required this.returnHome,
    required this.onSelect,
  });

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  static const String TAB_LEARNED = 'learned';
  static const String TAB_NEW = 'new';
  
  String _activeTab = TAB_LEARNED;

  String _formatDate(int timestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateFormat('d MMM, HH:mm').format(date);
  }

  Color _getSubjectColor(String subject) {
    final s = subject.toLowerCase();
    if (s.startsWith('science')) return const Color(0xFF7DCC59);
    if (s.startsWith('maths')) return const Color(0xFFF35252);
    if (s.startsWith('culture')) return const Color(0xFF60B5FF);
    if (s.startsWith('history')) return const Color(0xFFF79D65);
    return const Color(0xFFC4C4C4);
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;

    final learned = widget.history
        .where((i) => i.isDiscovered)
        .toList()
      ..sort(
        (a, b) =>
            (b.lastViewedAt ?? 0).compareTo(a.lastViewedAt ?? 0),
      );

    final newItems = widget.history
        .where((i) => !i.isDiscovered)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    final items =
        _activeTab == TAB_LEARNED ? learned : newItems;

    return AppContainerWidget(
      hasScrolling: false,
      child: Column(
        children: [
          HeaderWidget(
            title: loc.get('history_title'),
            actions: [
              HeaderAction(
                icon: Icons.home,
                onPressed: widget.returnHome,
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: _buildTabs(newItems.length, loc),
          ),

          Expanded(
            child: _buildList(items, loc),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs(int newCount, AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFD8EDFF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          _tab(
            label: loc.get('learned'),
            icon: Icons.auto_awesome,
            active: _activeTab == TAB_LEARNED,
            onTap: () => setState(() => _activeTab = TAB_LEARNED),
          ),
          _tab( 
            label: '${loc.get('new')} ($newCount)',
            icon: Icons.inventory_2,
            active: _activeTab == TAB_NEW,
            onTap: () => setState(() => _activeTab = TAB_NEW),
          ),
        ],
      ),
    );
  }

  Widget _tab({
    required String label,
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Expanded(
      child: Material(
        color: active ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: screenWidth * 0.04,
                  color: active
                      ? const Color(0xFF123F66)
                      : const Color(0xFF64748B),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                        color: active
                            ? const Color(0xFF123F66)
                            : const Color(0xFF64748B),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(List<HistoryItem> items, AppLocalizations loc) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFFF8FAFC),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.book,
                size: 40,
                color: Color(0xFFC6C7C9),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              loc.get('empty_dialogue'),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF94A3B8),
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: items.length,
      itemBuilder: (_, i) => _historyCard(items[i], loc),
    );
  }

  Widget _historyCard(HistoryItem item, AppLocalizations loc) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: Colors.white,
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: () => widget.onSelect(item.toDetectedItem()),
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.04),
            child: Row(
              children: [
                _image(item),
                const SizedBox(width: 16),
                Expanded(child: _details(item, loc)),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF94A3B8),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _image(HistoryItem item) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 4,
          ),
        ],
      ),
      child: item.croppedImage == null
          ? const Icon(
              Icons.image,
              size: 40,
              color: Color(0xFFE2E8F0),
            )
          : ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.memory(
                base64Decode(
                  item.croppedImage!.split(',').last,
                ),
                fit: BoxFit.cover,
              ),
            ),
    );
  }

  Widget _details(HistoryItem item, AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: item.subjects.map((s) {
            final c = _getSubjectColor(s);
            return Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: c.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                s.toUpperCase(),
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w800,
                  color: c,
                  letterSpacing: 1,
                ),
                maxLines: 2,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        Text(
          item.objectName.toUpperCase(),
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF123F66),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _activeTab == TAB_LEARNED
              ? '${loc.get('last_viewed')}: ${_formatDate(item.lastViewedAt ?? item.timestamp)}'
              : '${loc.get('detected')}: ${_formatDate(item.timestamp)}',
          style: const TextStyle(
            fontSize: 9,
            color: Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }
}

