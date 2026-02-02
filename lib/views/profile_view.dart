import 'package:flutter/material.dart';
import '../models/history_item.dart';
import 'package:provider/provider.dart';
import '../language_provider.dart';
import '../app_localizations.dart';
import '../widgets/header_widget.dart';
import '../widgets/app_container_widget.dart';

class ProfileView extends StatelessWidget {
  final String studentName;
  final List<HistoryItem> history;
  final VoidCallback returnHome;
  final VoidCallback onNavigateToHistory;
  final VoidCallback onLogout;

  const ProfileView({
    super.key,
    required this.studentName,
    required this.history,
    required this.returnHome,
    required this.onNavigateToHistory,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final discovered = history.where((i) => i.isDiscovered).length;
    final loc = context.loc;

    return AppContainerWidget(
      hasScrolling: true,
      child: Column(
        children: [
          HeaderWidget(
            title: loc.get('profile_title'),
            actions: [
              HeaderAction(
                icon: Icons.home,
                onPressed: returnHome,
              ),
              HeaderAction(
                icon: Icons.menu_book,
                onPressed: onNavigateToHistory,
              ),
            ],
          ),
          
          // Profile Content
          Expanded(
            child: 
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: _buildProfileContent(context, loc, discovered),
            ),
        ),
        ],
      ),
    );
  }

  Widget _buildProfileContent(BuildContext context, AppLocalizations loc, int discovered) {
    String rank;
    Color rankTextColor;
    Color rankBoxColor1;
    Color rankBoxColor2;

    if (discovered >= 50) {
      rank = 'CHIEF PIONEER';
      rankTextColor = const Color(0xFF883F1C);
      rankBoxColor1 = Color(0xFFCB764F);
      rankBoxColor2 = Color.fromARGB(255, 230, 182, 161);

    } else {
      rank = 'CHIEF EXPLORER';
      rankTextColor = const Color(0xFF5F933C);
      rankBoxColor1 = Color(0xFFA8DF8E);
      rankBoxColor2 = Color(0xFFECFFE4);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile Header Card
        _buildProfileHeaderCard(context, loc, rank, rankTextColor, discovered, rankBoxColor1, rankBoxColor2),

        const SizedBox(height: 32),
        
        // Badge Tip
        _buildQuote(loc),

        // Language Settings Section
        const SizedBox(height: 32),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            loc.get('language_settings'),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: Color(0xFF94A3B8),
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildLanguageSettingsBlock(context,loc),

        // Account Settings Section
        const SizedBox(height: 32),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            loc.get('account_settings'),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: Color(0xFF94A3B8),
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildAccountSettingsBlock(loc),
      ],
    );
  }

  Widget _buildProfileHeaderCard(BuildContext context, AppLocalizations loc, String rank, Color rankTextColor, int discovered, Color rankBoxColor1, Color rankBoxColor2) {
    final size = MediaQuery.of(context).size;
    final avatarSize = size.width * 0.25;

    return Container(
      padding: EdgeInsets.all(size.width * 0.08),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: const Color(0x404b779d),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar
          Container(
            width: avatarSize,
            height: avatarSize,
            decoration: BoxDecoration(
              color: const Color(0xFF60B5FF),
              borderRadius: BorderRadius.circular(avatarSize * 0.35),
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x404b779d),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Center(
              child: Text(
                studentName[0].toUpperCase(),
                style: TextStyle(
                  fontSize: avatarSize * 0.38,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          // Name
          Text(
            studentName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: Color(0xFF123F66),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          
          // Status
          Text(
            loc.get('status'),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: Color(0xFF94A3B8),
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 24),
          
          // Stats
          Column(
            children: [
              // Rank Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: [rankBoxColor1, rankBoxColor2],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.emoji_events,
                      size: 25,
                      color: Color(0xFFFBBF24),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      loc.get('rank'),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF94A3B8),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rank,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: rankTextColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Discoveries Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: [Color(0xFFFAE9FF), Color(0xFFFFFFFF)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.bolt,
                      size: 25,
                      color: Color(0xFF4F46E5),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      loc.get('discoveries'),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF94A3B8),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$discovered',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1E293B),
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

  Widget _buildQuote(AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: LinearGradient(
          colors: [Color(0xFF60B5FF), Color(0xFFBBDFFF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x404b779d),
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Color(0x404b779d),
                  blurRadius: 4,
                ),
              ],
            ),
            child: const Center(
              child: Text('🎯', style: TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              loc.get('quote_content'),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF123F66),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSettingsBlock(BuildContext context, AppLocalizations loc) {
    final size = MediaQuery.of(context).size;
    final langProvider = context.watch<LanguageProvider>();
    final appLanguageName = langProvider.currentLanguage == 'en' 
      ? 'English (UK)' : 'Bahasa Melayu';
    final translationLanguageName = langProvider.translationLanguage == 'en'
      ? 'English (UK)' : 'Bahasa Melayu';

    return Container(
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
          // Row 1: App Language
          Container(
            padding: EdgeInsets.all(size.width * 0.05),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCF0FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.language,
                    size: 20,
                    color: Color(0xFF60B5FF),
                  ),
                ),
                const SizedBox(width: 16),
                
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        loc.get('app_language'),
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF123F66),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        appLanguageName,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                //_buildLanguageToggle(context, langProvider),
                _buildLanguageDropdown(context, langProvider),
              ],
            ),
          ),
          
          // Divider
          Container(
            height: 1,
            color: const Color(0xFFF8FAFC),
          ),
          
          // Row 2: Translation Language
          Container(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.translate,
                    size: 20,
                    color: Color(0xFFF59E0B),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        loc.get('translation_language'),
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF123F66),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        translationLanguageName,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFE2E8F0),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    langProvider.translationLanguage == 'en' ? 'EN' : 'BM',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF64748B),
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageDropdown(BuildContext context, LanguageProvider langProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: langProvider.currentLanguage,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF60B5FF),
            size: 20,
          ),
          elevation: 8,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Color(0xFF123F66),
            letterSpacing: 0.5,
          ),
          borderRadius: BorderRadius.circular(16),
          dropdownColor: Colors.white,
          onChanged: (String? newValue) {
            if (newValue != null) {
              langProvider.setLanguage(newValue);
            }
          },
          items: const [
            DropdownMenuItem<String>(
              value: 'en',
              child: Text('🇬🇧'),
            ),
            DropdownMenuItem<String>(
              value: 'ms',
              child: Text('🇲🇾'),
            ),
            
         ],
        ),
      ),
    );
  }

  Widget _buildAccountSettingsBlock(AppLocalizations loc) {
    return Container(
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
          // Parental Controls
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {},
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.verified_user,
                        size: 20,
                        color: Color(0xFF3B82F6),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loc.get('parental_controls'),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF123F66),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            loc.get('parental_controls_subtitle'),
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Divider
          Container(
            height: 1,
            color: const Color(0xFFF8FAFC),
          ),
          
          // Switch Account / Logout
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onLogout,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEE2E2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.logout,
                        size: 20,
                        color: Color(0xFFEF4444),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loc.get('log_out'),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFEF4444),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            loc.get('log_out_subtitle'),
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFFCA5A5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

