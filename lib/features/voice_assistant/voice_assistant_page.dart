import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../../core/theme/app_theme.dart';

class VoiceAssistantPage extends StatefulWidget {
  const VoiceAssistantPage({super.key});

  @override
  State<VoiceAssistantPage> createState() => _VoiceAssistantPageState();
}

class _VoiceMessage {
  final String id;
  final String title;
  final String english;
  final String tamil;

  const _VoiceMessage({
    required this.id,
    required this.title,
    required this.english,
    required this.tamil,
  });
}

class _VoiceAssistantPageState extends State<VoiceAssistantPage> {
  final FlutterTts _tts = FlutterTts();

  String _selectedLanguage = 'ta-IN';
  String _selectedMessage = 'welcome';

  bool _isSpeaking = false;
  bool _isReady = false;

  final List<_VoiceMessage> _messages = const [
    _VoiceMessage(
      id: 'welcome',
      title: 'Welcome Message',
      english:
          'Welcome to GREENWISE Smart Village Management System. '
          'Your village development assistant is ready to help you.',
      tamil:
          'GREENWISE ஸ்மார்ட் கிராம மேலாண்மை அமைப்பிற்கு '
          'உங்களை அன்புடன் வரவேற்கிறோம். '
          'உங்கள் கிராம வளர்ச்சிக்கு உதவ நாங்கள் தயாராக உள்ளோம்.',
    ),
    _VoiceMessage(
      id: 'villager',
      title: 'Villager Welcome',
      english:
          'Welcome, Villager. You can report village problems, '
          'track complaints and view important village updates.',
      tamil:
          'கிராம மக்களே, உங்களை வரவேற்கிறோம். '
          'கிராமப் பிரச்சினைகளைப் புகாரளிக்கவும், '
          'புகார்களின் நிலையை அறியவும் இங்கே முடியும்.',
    ),
    _VoiceMessage(
      id: 'panchayat',
      title: 'Panchayat Welcome',
      english:
          'Welcome, Panchayat Official. You can monitor village '
          'activities, manage complaints and review development reports.',
      tamil:
          'ஊராட்சி நிர்வாக அதிகாரியே, உங்களை வரவேற்கிறோம். '
          'கிராம செயல்பாடுகள், புகார்கள் மற்றும் வளர்ச்சி அறிக்கைகளை '
          'நீங்கள் கண்காணிக்கலாம்.',
    ),
    _VoiceMessage(
      id: 'complaint',
      title: 'Complaint Instructions',
      english:
          'To report a village problem, enter the issue title, '
          'select a category, provide the location and describe the problem.',
      tamil:
          'கிராமப் பிரச்சினையைப் புகாரளிக்க, பிரச்சினையின் தலைப்பை '
          'உள்ளிடவும், வகையைத் தேர்வு செய்யவும், இடத்தையும் '
          'பிரச்சினை விவரத்தையும் குறிப்பிடவும்.',
    ),
    _VoiceMessage(
      id: 'complaint_success',
      title: 'Complaint Success',
      english:
          'Your complaint has been registered successfully. '
          'You can track its status in the My Complaints section.',
      tamil:
          'உங்கள் புகார் வெற்றிகரமாக பதிவு செய்யப்பட்டுள்ளது. '
          'எனது புகார்கள் பகுதியில் அதன் நிலையைப் பார்க்கலாம்.',
    ),
    _VoiceMessage(
      id: 'waste',
      title: 'Waste Management',
      english:
          'Please separate wet waste and dry waste. '
          'Keep plastic, paper, glass and metal separately '
          'for proper collection and recycling.',
      tamil:
          'மக்கும் குப்பை மற்றும் மக்காத குப்பைகளைத் தனித்தனியாகப் '
          'பிரிக்கவும். பிளாஸ்டிக், காகிதம், கண்ணாடி மற்றும் '
          'உலோகப் பொருட்களைத் தனியாக வைக்கவும்.',
    ),
    _VoiceMessage(
      id: 'tree',
      title: 'Tree Plantation',
      english:
          'Select your village location and choose suitable native '
          'tree species. Planting native trees helps improve green cover.',
      tamil:
          'உங்கள் கிராமத்தின் இடத்தைத் தேர்வு செய்து, '
          'அதற்குப் பொருத்தமான நாட்டு மர வகைகளைத் தேர்ந்தெடுக்கவும். '
          'நாட்டு மரங்களை நடுவது பசுமைப் பரப்பை அதிகரிக்க உதவும்.',
    ),
    _VoiceMessage(
      id: 'agriculture',
      title: 'Agriculture Guidance',
      english:
          'Farmers can check sample weather information, crop guidance '
          'and agricultural recommendations in the agriculture section.',
      tamil:
          'விவசாயிகள் வேளாண்மை பகுதியில் வானிலைத் தகவல்கள், '
          'பயிர் வழிகாட்டுதல்கள் மற்றும் விவசாயப் பரிந்துரைகளைப் பார்க்கலாம்.',
    ),
    _VoiceMessage(
      id: 'schemes',
      title: 'Government Schemes',
      english:
          'Visit the Government Schemes section to explore information '
          'about rural development and farmer welfare schemes.',
      tamil:
          'கிராம வளர்ச்சி மற்றும் விவசாயிகள் நலத் திட்டங்கள் பற்றிய '
          'தகவல்களை அறிய அரசு திட்டங்கள் பகுதிக்குச் செல்லவும்.',
    ),
    _VoiceMessage(
      id: 'reports',
      title: 'Village Reports',
      english:
          'The reports section provides a sample overview of village '
          'complaints, waste collection, plantation and environmental progress.',
      tamil:
          'அறிக்கைகள் பகுதியில் கிராமப் புகார்கள், குப்பை சேகரிப்பு, '
          'மரக்கன்றுகள் நடுதல் மற்றும் சுற்றுச்சூழல் முன்னேற்றம் '
          'பற்றிய மாதிரி விவரங்களைக் காணலாம்.',
    ),
  ];

  _VoiceMessage get _currentMessage =>
      _messages.firstWhere((message) => message.id == _selectedMessage);

  String get _spokenText => _selectedLanguage == 'ta-IN'
      ? _currentMessage.tamil
      : _currentMessage.english;

  @override
  void initState() {
    super.initState();
    _initializeTts();
  }

  Future<void> _initializeTts() async {
    try {
      await _tts.setSpeechRate(0.45);
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);

      _tts.setStartHandler(() {
        if (!mounted) return;
        setState(() => _isSpeaking = true);
      });

      _tts.setCompletionHandler(() {
        if (!mounted) return;
        setState(() => _isSpeaking = false);
      });

      _tts.setErrorHandler((message) {
        if (!mounted) return;
        setState(() => _isSpeaking = false);
        _showMessage('Voice error: $message');
      });

      await _tts.setLanguage(_selectedLanguage);

      if (!mounted) return;
      setState(() => _isReady = true);
    } catch (e) {
      debugPrint('TTS initialization error: $e');
      _showMessage('Voice service initialization failed.');
    }
  }

  Future<void> _changeLanguage(String? language) async {
    if (language == null) return;

    await _tts.stop();
    await _tts.setLanguage(language);

    if (!mounted) return;

    setState(() {
      _selectedLanguage = language;
      _isSpeaking = false;
    });
  }

  Future<void> _speakMessage() async {
    if (!_isReady) {
      _showMessage('Voice service is still initializing.');
      return;
    }

    try {
      await _tts.stop();
      await _tts.setLanguage(_selectedLanguage);
      await _tts.speak(_spokenText);
    } catch (e) {
      _showMessage('Unable to speak this message: $e');
    }
  }

  Future<void> _stopSpeaking() async {
    await _tts.stop();

    if (!mounted) return;
    setState(() => _isSpeaking = false);
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GREENWISE Voice Assistant',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),

              const Icon(
                Icons.record_voice_over,
                size: 65,
                color: AppTheme.primaryGreen,
              ),

              const SizedBox(height: 12),

              const Text(
                'Your Village, Your Voice',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryGreen,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'GREENWISE Bilingual Voice Assistant',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.secondaryText),
              ),

              const SizedBox(height: 28),

              const Text(
                'Select Language',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                initialValue: _selectedLanguage,
                isExpanded: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.language),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'ta-IN',
                    child: Text('தமிழ் (Tamil)'),
                  ),
                  DropdownMenuItem(value: 'en-IN', child: Text('English')),
                ],
                onChanged: _changeLanguage,
              ),

              const SizedBox(height: 24),

              const Text(
                'Choose a Voice Message',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                initialValue: _selectedMessage,
                isExpanded: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.message_outlined),
                ),
                items: _messages.map((message) {
                  return DropdownMenuItem(
                    value: message.id,
                    child: Text(message.title, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
                onChanged: (value) async {
                  if (value == null) return;

                  await _tts.stop();

                  if (!mounted) return;

                  setState(() {
                    _selectedMessage = value;
                    _isSpeaking = false;
                  });
                },
              ),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.lightGreen,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.leafGreen.withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      _isSpeaking ? Icons.graphic_eq : Icons.record_voice_over,
                      size: 55,
                      color: AppTheme.primaryGreen,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      _isSpeaking ? 'Speaking...' : 'Ready to speak',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryGreen,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      _spokenText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _isReady && !_isSpeaking
                                ? _speakMessage
                                : null,
                            icon: const Icon(Icons.volume_up),
                            label: const Text('Speak'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryGreen,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _isSpeaking ? _stopSpeaking : null,
                            icon: const Icon(Icons.stop),
                            label: const Text('Stop'),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Icon(
                    _isReady ? Icons.check_circle : Icons.hourglass_top,
                    color: _isReady ? AppTheme.success : AppTheme.warning,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isReady
                        ? 'Voice service initialized'
                        : 'Initializing voice service...',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              const Text(
                'Note: These are predefined demonstration messages. '
                'The assistant does not generate live AI answers. '
                'Tamil and English voice availability depends on '
                'the device text-to-speech engine.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppTheme.secondaryText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
