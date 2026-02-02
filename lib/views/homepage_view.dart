import 'package:flutter/material.dart';
import '../models/history_item.dart';
import '../app_localizations.dart';
import '../widgets/header_widget.dart';
import '../widgets/app_container_widget.dart';

class HomePageView extends StatelessWidget {
  final String studentName;
  final List<HistoryItem> history;
  final VoidCallback onStartExploration;
  final VoidCallback onNavigateToHistory;
  final VoidCallback onNavigateToProfile;

  const HomePageView({
    Key? key,
    required this.studentName,
    required this.history,
    required this.onStartExploration,
    required this.onNavigateToHistory,
    required this.onNavigateToProfile,
  }) : super(key: key);

  int get _discoveredCount => history.where((i) => i.isDiscovered).length;
  int get _undiscoveredCount => history.where((i) => !i.isDiscovered).length;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;

    return AppContainerWidget(
      child: Column(
        children: [
          HeaderWidget(
            title: 'VisioLearn',
            actions: [
              HeaderAction(icon: Icons.menu_book, onPressed: onNavigateToHistory),
              HeaderAction(icon: Icons.account_circle, onPressed: onNavigateToProfile),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: _buildHomeContent(context,loc),
            ),
          ),
          _buildBottomButton(loc),
        ],
      ),
    );
  }

  Widget _buildHomeContent(BuildContext context, AppLocalizations loc) {
    final discoveredWords = _discoveredCount;
    String rank;
    Color rankColor;
    int targetWords;
    
    if (discoveredWords >= 50) {
      rank = 'CHIEF PIONEER';
      rankColor = const Color(0xFF883F1C);
      targetWords = 100;
    } else {
      rank = 'CHIEF EXPLORER';
      rankColor = const Color(0xFF5F933C);
      targetWords = 50;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildWelcomeCard(loc, discoveredWords,rank, rankColor),
        const SizedBox(height: 32),
        _buildProgressCard(context,loc, discoveredWords, rank, rankColor, targetWords),
        const SizedBox(height: 32),
        _buildMissionCard(loc),
        const SizedBox(height: 32),
        _buildSubjectGrid(loc),
      ],
    );
  }

  Widget _buildWelcomeCard(
    AppLocalizations loc, 
    int discoveredWords, 
    String rank, 
    Color rankColor) {

    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFD7ECFF),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
              ),
            ],
          ),
          child: const Center(
            child: Text('🧸', style: TextStyle(fontSize: 28)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${loc.get('hello')}, $studentName!',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF123F66),
                  letterSpacing: 0,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                rank,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: rankColor,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard(
    BuildContext context, 
    AppLocalizations loc, 
    int discoveredWords, 
    String rank, 
    Color rankColor, 
    int targetWords) {
    final mastery = ((discoveredWords / targetWords) * 100).clamp(0, 100).round();
    final screenWidth = MediaQuery.of(context).size.width;
    final double boxHeight = screenWidth * 0.29;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.bar_chart, size: 20, color: Color(0xFF0C2841)),
                  SizedBox(width: 8),
                  Text(
                    loc.get('overview_title'),
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF123F66),
                    ),
                  ),
                ],
              ),
            ],
          ), 
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: boxHeight,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1FAE5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF6EE7B7).withOpacity(0.5),
                    ),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFAFF48F), Color(0xFFD0FBBC)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, 
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 26, 
                        child: Center(
                                child: Text(
                                  loc.get('discovered'),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF123F66),
                                    letterSpacing: 2,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(height: 4),
                      
                      Text(
                        '$_discoveredCount',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF123F66),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: boxHeight,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFC7D2FE).withOpacity(0.5),
                    ),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFF35252), Color(0xFFFC9090)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, 
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 26, 
                        child: Center(
                                child: Text(
                                  loc.get('pending'),
                                  maxLines: 2,
                                  overflow: TextOverflow.visible,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF123F66),
                                    letterSpacing: 2,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        '$_undiscoveredCount',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF123F66),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    loc.get('map_progress'),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF94A3B8),
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    '($discoveredWords/$targetWords)', 
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF94A3B8),
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    Container(
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: mastery / 100,
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 12,
                        decoration: BoxDecoration(
                          color: const Color(0xFFA8DF8E),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFA8DF8E).withOpacity(0.3),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMissionCard(AppLocalizations loc) {
    return Container(
      width: double.infinity, 
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF60B5FF),
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x404b779d),
            blurRadius: 20,
            offset: Offset(10, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.explore, size: 40, color: Color(0xFF123F66)),
          SizedBox(height: 16),
          Text(
            loc.get('mission'),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: Color(0xFF123F66),
              height: 1.2,
            ),
          ),
          SizedBox(height: 8),
          Text(
            loc.get('missioncard_content'),
            style: TextStyle(
              color: Color(0xFF123F66),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectGrid(AppLocalizations loc) {
    final subjects = [
      {'id' : 'science', 'name': loc.get('science_subject'), 'emoji': '🌱'},
      {'id' : 'maths', 'name': loc.get('maths_subject'), 'emoji': '📐'},
      {'id' : 'culture', 'name': loc.get('culture_subject'), 'emoji': '🇲🇾'},
      {'id' : 'history', 'name': loc.get('history_subject'), 'emoji': '📜'},
    ];

    return LayoutBuilder(builder: (context, constraints){
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final subject = subjects[index];
        final count = history
            .where((h) => h.subjects.any((s) =>
                s.toLowerCase()
                .contains(subject['id']!.toLowerCase())))
            .length;

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: const Color(0xFFF1F5F9)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(subject['emoji']!, style: const TextStyle(fontSize: 35)),
              const SizedBox(height: 6),
              Text(
                subject['name']!,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF123F66),
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$count ${loc.get('found_counter')}',
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF94A3B8),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        );
      },
      );
      }
    );
  }

  Widget _buildBottomButton(AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Material(
        color: const Color(0xFF60B5FF),
        elevation: 15,
        borderRadius: BorderRadius.circular(32),
        shadowColor: const Color(0x404b779d),
        child: InkWell(
          onTap: onStartExploration,
          borderRadius: BorderRadius.circular(32),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt, color: Colors.white, size: 23),
                SizedBox(width: 16),
                Text(
                  loc.get('cameraButton'),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 0.5,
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
