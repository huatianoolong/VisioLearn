import 'package:flutter/material.dart';
import 'dart:convert';
import '../models/detected_item.dart';
import '../models/vocabulary.dart';
import '../services/tts_service.dart';
import '../app_localizations.dart';
import '../widgets/header_widget.dart';
import '../widgets/app_container_widget.dart';
import '../language_provider.dart';
import 'package:provider/provider.dart';

class ResultView extends StatefulWidget {
  final DetectedItem item;
  final List<DetectedItem> allDetected;
  final VoidCallback startQuiz;
  final VoidCallback onNavigateToHistory;
  final VoidCallback onStartExploration;
  final Function(DetectedItem) onFocusItem;
  final bool isFromHistory;

  const ResultView({
    Key? key,
    required this.item,
    required this.allDetected,
    required this.startQuiz,
    required this.onNavigateToHistory,
    required this.onFocusItem,
    required this.onStartExploration,
    this.isFromHistory = false,
  }) : super(key: key);

  @override
  State<ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<ResultView> {
  Vocabulary? _selectedVocab;
  List<bool> _flippedCards = [false, false, false, false, false];
  final TtsService _tts = TtsService();

  @override
  void initState() {
    super.initState();
    _flippedCards = List.generate(widget.item.brainChallenges.length, (_) => false);
  }

  //latest update here
  @override
  void didUpdateWidget(ResultView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id) {
      setState(() {
        _flippedCards = List.generate(widget.item.brainChallenges.length, (_) => false);
        _selectedVocab = null;
      });
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  void _toggleFlip(int index) {
    setState(() {
      _flippedCards[index] = !_flippedCards[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width * 0.04;
    final shouldShowDiscoverMore = widget.allDetected.isNotEmpty;

    final langProvider = Provider.of<LanguageProvider>(context);
    final mainLocale = langProvider.isEnglishMode ? 'en-GB' : 'ms-MY';

    return AppContainerWidget(
      hasScrolling: false,
      child: Stack(
        children: [
          Column(
            children: [
              _buildHeader(loc),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 12, horizontalPadding, 50),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMainResultCard(size, loc, mainLocale),
                      const SizedBox(height: 20),
                      if (shouldShowDiscoverMore) ...[
                        _buildDiscoveryGallery(size, loc),
                        const SizedBox(height: 32),
                      ],
                      _buildWisdomBox(loc, mainLocale),
                      const SizedBox(height: 32),
                      _buildDictionarySection(loc),
                      const SizedBox(height: 32),
                      _buildBrainChallenge(loc, mainLocale),
                      const SizedBox(height: 16),
                      _buildQuizButton(loc),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (_selectedVocab != null) _buildVocabPopup(size, loc, mainLocale),
        ],
      ),
    );
  }

  Widget _buildHeader(AppLocalizations loc) {
    return HeaderWidget(
      title: loc.get('results_title'),
      actions: [
        HeaderAction(icon: Icons.menu_book, onPressed: widget.onNavigateToHistory),
        HeaderAction(icon: Icons.photo_camera, onPressed: widget.onStartExploration),
      ],
    );
  }

  Widget _buildMainResultCard(Size size, AppLocalizations loc, String mainLocale) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white, width: 8),
        boxShadow: const [
          BoxShadow(color: Color(0x404b779d), blurRadius: 20, offset: Offset(0, 10)),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: size.height * 0.32,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(32),
            ),
            padding: const EdgeInsets.all(24),
            child: widget.item.croppedImage != null
                ? Image.memory(
                    base64Decode(widget.item.croppedImage!.split(',').last),
                    fit: BoxFit.contain,
                  )
                : Icon(Icons.image, size: size.width * 0.2, color: const Color(0xFFE2E8F0)),
          ),
          const SizedBox(height: 24),
          _buildResultTitleSection(mainLocale),
          const SizedBox(height: 8),
          _buildTranslationBadge(),
        ],
      ),
    );
  }

  Widget _buildResultTitleSection(String mainLocale) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            widget.item.objectName.toUpperCase(),
            style: const TextStyle(
              fontSize: 24, fontWeight: FontWeight.w700,
              color: Color(0xFF123F66), height: 1.2, letterSpacing: -1.1,
            ),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 12),
        _buildVolumeButton(widget.item.objectName, mainLocale),
      ],
    );
  }

  Widget _buildTranslationBadge() {
    final langProvider = Provider.of<LanguageProvider>(context, listen: false);
    final ttsLocale = langProvider.isEnglishMode ? 'ms-MY': 'en-GB' ;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFDBEAFE),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.translate, size: 13, color: Color(0xFF3B82F6)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              widget.item.translation,
              style: const TextStyle(
                fontWeight: FontWeight.w600, 
                color: Color(0xFF3B82F6), 
                fontSize: 11
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _tts.speak(widget.item.translation, ttsLocale),
            child: const Icon(Icons.volume_up, size: 15, color: Color(0xFF3B82F6)),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoveryGallery(Size size, AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome, size: 16, color: Color(0xFFFBBF24)),
              const SizedBox(width: 8),
              Text(
                loc.get('discover_more'),
                style: const TextStyle(
                  fontSize: 10, 
                  fontWeight: FontWeight.w900, 
                  color: Color(0xFF94A3B8), 
                  letterSpacing: 2
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
          child: SizedBox(
            height: size.width * 0.3,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.allDetected.length,
              itemBuilder: (context, index) {
                final d = widget.allDetected[index];
                final isActive = d.id == widget.item.id;
                final itemWidth = size.width * 0.24;
                return GestureDetector(
                  onTap: () => widget.onFocusItem(d),
                  child: Container(
                    width: itemWidth,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      children: [
                        Container(
                          width: itemWidth, height: itemWidth,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: const [BoxShadow(color: Color(0x404b779d), blurRadius: 4)],
                          ),
                          child: d.croppedImage != null
                              ? Image.memory(base64Decode(d.croppedImage!.split(',').last), fit: BoxFit.contain)
                              : const Icon(Icons.image),
                        ),
                        const SizedBox(height: 6.5),
                        Text(
                          d.objectName.toUpperCase(),
                          style: TextStyle(
                            fontSize: 7, fontWeight: FontWeight.w700,
                            color: isActive ? const Color(0xFF60B5FF) : const Color(0xFF1E293B),
                            letterSpacing: -0.2,
                          ),
                          maxLines: 1, textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWisdomBox(AppLocalizations loc, String mainLocale) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [BoxShadow(color: Color(0x404b779d), blurRadius: 6, offset: Offset(0, 8))],
        gradient: const LinearGradient(
          colors: [Color(0xFF60B5FF), Color(0xFFA1C4E3)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lightbulb, 
                color: Color(0xFFFBBF24), 
                size: 24, 
                shadows: [Shadow(
                  color: Color(0x40000000), 
                  blurRadius: 4, 
                  offset: Offset(0, 4)
                )]
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  loc.get('wisdombox_title'),
                  style: const TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.w900, 
                    color: Colors.white, 
                    letterSpacing: 1
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildFactWithHighlights(widget.item.fact, widget.item.vocabulary, mainLocale),
        ],
      ),
    );
  }

  Widget _buildFactWithHighlights(String text, List<Vocabulary> vocabList, String mainLocale) {
    List<InlineSpan> spans = [];
    String remaining = text;
    for (var vocab in vocabList) {
      final regex = RegExp('(${RegExp.escape(vocab.word)})', caseSensitive: false);
      final match = regex.firstMatch(remaining);
      if (match != null) {
        if (match.start > 0) spans.add(TextSpan(text: remaining.substring(0, match.start)));
        spans.add(WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () => setState(() => _selectedVocab = vocab),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 0.5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF08A), 
                    borderRadius: BorderRadius.circular(4), 
                    border: const Border(
                      bottom: BorderSide(
                        color: Color(0xFFFBBF24), 
                        width: 1.5)
                    )
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min, 
                    children: [
                      Text(
                        match.group(0)!, 
                        style: const TextStyle(
                          fontWeight: FontWeight.w500, 
                          color: Color(0xFF1E293B), 
                          fontSize: 17)
                        ), 
                      const SizedBox(width: 4), 
                      const Icon(
                        Icons.info, 
                        size: 12, 
                        color: Color(0xFF123F66)
                      )
                    ]
                  ),
                ),
              ),
              const SizedBox(width: 4),
            ],
          ),
        ));
        remaining = remaining.substring(match.end);
      }
    }
    if (remaining.isNotEmpty) spans.add(TextSpan(text: remaining));
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 16, 
          fontWeight: FontWeight.w500, 
          color: Color(0xFFE0E7FF), 
          height: 1.5
        ), 
        children: spans
      )
    );
  }

  Widget _buildDictionarySection(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            loc.get('sentence_title'),
            style: const TextStyle(
              fontSize: 10, 
              fontWeight: FontWeight.w900, 
              color: Color(0xFF94A3B8), 
              letterSpacing: 2
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: const Color(0xFFE6F0FB), width: 1.5),
          ),
          child: Column(
            children: [
              _buildLanguageSentenceList('ENGLISH (UK)', widget.item.dictionarySentencesEN, const Color(0xFFDBEAFE), const Color(0xFF3B82F6), const Color(0xFF93C5FD)),
              _buildLanguageSentenceList('BAHASA MELAYU', widget.item.dictionarySentencesBM, const Color(0xFFD1FAE5), const Color(0xFF10B981), const Color(0xFF6EE7B7), isLast: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageSentenceList(String title, List<String> sentences, Color bgColor, Color textColor, Color indexColor, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 24, 10, isLast ? 24 : 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: bgColor, 
              borderRadius: BorderRadius.circular(8)
            ),
            child: Text(
              title, 
              style: TextStyle(
                fontSize: 10, 
                fontWeight: FontWeight.w900, 
                color: textColor)
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(sentences.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}.', 
                    style: TextStyle(
                      fontWeight: FontWeight.w900, 
                      fontSize: 13, 
                      color: indexColor
                    )
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      '"${sentences[i]}"', 
                      style: const TextStyle(
                        color: Color(0xFF123F66), 
                        fontSize: 13, 
                        fontWeight: FontWeight.w500, 
                        height: 1.1
                      )
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero, constraints: const BoxConstraints(),
                    icon: Icon(Icons.volume_up, size: 16, color: textColor),
                    onPressed: () => _tts.speak(sentences[i], title.contains('ENGLISH') ? 'en-GB' : 'ms-MY'),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildVocabPopup(Size size, AppLocalizations loc, String mainLocale) {
    return Positioned.fill(
      child: Material(
        color: Colors.transparent,
        child: Container(
          color: Colors.black.withOpacity(0.6),
          alignment: Alignment.center,
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(24),
            constraints: BoxConstraints(
              maxWidth: size.width > 600 ? 450 : size.width - 48,
              maxHeight: size.height * 0.7,
            ),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(32)),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(child: Text(_selectedVocab!.word.toUpperCase(), style: const TextStyle(fontSize: 18.5, fontWeight: FontWeight.w700, color: Color(0xFF123F66)))),
                        const SizedBox(width: 12),
                        _buildVolumeButton(_selectedVocab!.word, mainLocale, color: const Color(0xFFA8DF8E)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _selectedVocab!.meaning, 
                      style: const TextStyle(
                        fontSize: 17, 
                        color: Color(0xFF64748B), 
                        height: 1.5
                      )
                    ),
                    const SizedBox(height: 24),
                    _buildPopupConfirmButton(loc),
                  ],
                ),
                _buildPopupCloseButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVolumeButton(String text, String mainLocale, {Color? color}) {
    return Material(
      color: Colors.black.withOpacity(0.04),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: () => _tts.speak(text, mainLocale),
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(Icons.volume_up, size: 19, color: color ?? const Color(0xFF123F66)),
        ),
      ),
    );
  }

  Widget _buildPopupConfirmButton(AppLocalizations loc) {
    return Material(
      color: const Color(0xFFA8DF8E),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => setState(() => _selectedVocab = null),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            loc.get('reaction'), 
            textAlign: TextAlign.center, 
            style: const TextStyle(
              color: Color(0xFF123F66), 
              fontWeight: FontWeight.w700, 
              letterSpacing: 1
            )
          ),
        ),
      ),
    );
  }

  Widget _buildPopupCloseButton() {
    return Positioned(
      top: -12, right: -12,
      child: Material(
        elevation: 4, shape: const CircleBorder(), color: Colors.white,
        child: InkWell(
          onTap: () => setState(() => _selectedVocab = null),
          customBorder: const CircleBorder(),
          child: Container(
            width: 36, 
            height: 36, 
            decoration: BoxDecoration(
              shape: BoxShape.circle, 
              color: Colors.black.withOpacity(0.04)
            ),
            child: const Center(child: Icon(Icons.close, size: 20, color: Color(0xFF123F66))),
          ),
        ),
      ),
    );
  }

  Widget _buildBrainChallenge(AppLocalizations loc, String mainLocale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            loc.get('brain_power_ups'),
            style: const TextStyle(
              fontSize: 10, 
              fontWeight: FontWeight.w900, 
              color: Color(0xFF94A3B8), 
              letterSpacing: 2
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(widget.item.brainChallenges.length, (i) {
          return GestureDetector(
            onTap: () => _toggleFlip(i),
            child: Container(
              key: ValueKey('${widget.item.id}_challenge_$i'),
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 24),
              child: TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 800),
                tween: Tween<double>(begin: 0, end: _flippedCards[i] ? 180 : 0),
                curve: Curves.easeInOut,
                builder: (context, angle, child) {
                  final isFront = angle < 90;
                  return Transform(
                    transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateY(angle * 3.14159 / 180),
                    alignment: Alignment.center,
                    child: isFront
                        ? _buildCardFront(widget.item.brainChallenges[i].question, i, loc, mainLocale)
                        : Transform(
                            transform: Matrix4.identity()..rotateY(3.14159),
                            alignment: Alignment.center,
                            child: _buildCardBack(widget.item.brainChallenges[i].answer, i, mainLocale),
                          ),
                  );
                },
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCardFront(String question, int index, AppLocalizations loc, String mainLocale) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      key: ValueKey('front_$index'),
      constraints: BoxConstraints(minHeight: screenWidth * 0.4),
      margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFA8DF8E), 
        borderRadius: BorderRadius.circular(32), 
        boxShadow: 
        const [BoxShadow(
          color: Color(0x404b779d), 
          blurRadius: 10)
        ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.psychology, 
            size: 36, 
            color: Color(0xFF0F172A)
          ),
          const SizedBox(height: 9),

          Text(
            question, 
            style: const TextStyle(
              fontSize: 16, 
              fontWeight: FontWeight.w900, 
              color: Color(0xFF0F172A), 
              height: 1.4), 
            textAlign: TextAlign.center
          ),
          const SizedBox(height: 9),

          IconButton(
            icon: const Icon(
              Icons.volume_up, 
              color: Color(0xFF0F172A), 
              size: 20
            ), 
            onPressed: () => _tts.speak(question, mainLocale)
        
          ),
          Text(
            loc.get('tap_instruction'), 
            style: const TextStyle(
              fontSize: 13, 
              fontWeight: FontWeight.w900, 
              color: Color(0xFFD4FFC0), 
              letterSpacing: 0.1
            ), 
            textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildCardBack(String answer, int index, String mainLocale) {
    return Container(
      key: ValueKey('back_$index'),
      constraints: const BoxConstraints(minHeight: 150),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), 
        borderRadius: BorderRadius.circular(32), 
        boxShadow: [BoxShadow(
          color: Colors.black.withOpacity(0.1), 
          blurRadius: 10)
        ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            answer, 
            style: const TextStyle(
              fontSize: 16, 
              fontWeight: FontWeight.w700, 
              color: Color(0xFFF1F5F9), 
              height: 1.4
            ), 
            textAlign: TextAlign.center
          ),
          const SizedBox(height: 12),

          IconButton(
            icon: const Icon(
              Icons.volume_up, 
              color: Color(0xFFF1F5F9), 
              size: 20
            ), 
            onPressed: () => _tts.speak(answer, mainLocale), 
            padding: EdgeInsets.zero, 
            constraints: const BoxConstraints()
          ),
        ],
      ),
    );
  }

  Widget _buildQuizButton(AppLocalizations loc) {
    return Center(
      child: Material(
        color: const Color(0xFF60B5FF),
        borderRadius: BorderRadius.circular(40),
        child: InkWell(
          onTap: widget.startQuiz,
          borderRadius: BorderRadius.circular(32),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
            child: Text(
              loc.get('quiz_button'),
              style: const TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.w900, 
                color: Colors.white, 
                letterSpacing: 0.5
              ),
            ),
          ),
        ),
      ),
    );
  }
}
