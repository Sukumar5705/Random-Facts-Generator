import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const UselessFactsApp());
}

class UselessFactsApp extends StatelessWidget {
  const UselessFactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Random Facts',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      home: const FactsHomePage(),
    );
  }
}

class FactsHomePage extends StatefulWidget {
  const FactsHomePage({super.key});

  @override
  State<FactsHomePage> createState() => _FactsHomePageState();
}

class _FactsHomePageState extends State<FactsHomePage> {
  String _fact = "Click below to get a random useless fact!";
  bool _isLoading = false;
  String _language = "en";
  bool _asJson = true;
  Color _bgColor = Colors.deepPurple.shade200;

  late Stream<String> _timeStream;

  @override
  void initState() {
    super.initState();
    _timeStream = Stream.periodic(const Duration(seconds: 1), (_) {
      return DateFormat('EEE, MMM d  |  hh:mm:ss a').format(DateTime.now());
    });
  }

  Future<void> _fetchFact() async {
    setState(() => _isLoading = true);

    final url = Uri.parse(
      "https://uselessfacts.jsph.pl/api/v2/facts/random?language=$_language",
    );

    try {
      final headers = {"Accept": _asJson ? "application/json" : "text/plain"};
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        setState(() {
          if (_asJson) {
            final data = json.decode(response.body);
            _fact = data['text'];
          } else {
            _fact = response.body;
          }

          // Change background color randomly for dynamic feel
          _bgColor = Colors
              .primaries[Random().nextInt(Colors.primaries.length)]
              .shade200;
        });
      } else {
        setState(() => _fact = "Error: ${response.statusCode}");
      }
    } catch (e) {
      setState(() => _fact = "Failed to fetch fact: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
      color: _bgColor,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: const Text(
            "Random Facts Generator 🤓",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 🕒 Live Time Display
                StreamBuilder<String>(
                  stream: _timeStream,
                  builder: (context, snapshot) {
                    return Text(
                      snapshot.data ?? "",
                      style: GoogleFonts.robotoMono(
                        fontSize: 16,
                        color: Colors.black54,
                        letterSpacing: 1.2,
                      ),
                    );
                  },
                ),

                // 💡 Fact Display with animation
                Expanded(
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 600),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: _isLoading
                          ? const CircularProgressIndicator()
                          : Container(
                              key: ValueKey(_fact),
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                // Use Color.fromRGBO to avoid the deprecated withOpacity API
                                color: Color.fromRGBO(255, 255, 255, 0.8),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Text(
                                _fact,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                    ),
                  ),
                ),

                // ⚙️ Options + Button
                _buildOptions(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptions() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 🌐 Language
              DropdownButton<String>(
                value: _language,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: "en", child: Text("English 🇬🇧")),
                  DropdownMenuItem(value: "de", child: Text("German 🇩🇪")),
                ],
                onChanged: (value) => setState(() => _language = value!),
              ),

              // 📄 Format
              DropdownButton<bool>(
                value: _asJson,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: true, child: Text("JSON")),
                  DropdownMenuItem(value: false, child: Text("Plain Text")),
                ],
                onChanged: (value) => setState(() => _asJson = value!),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: _isLoading ? null : _fetchFact,
          icon: const Icon(Icons.lightbulb_outline),
          label: const Text("Get Random Fact"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 6,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
