// WARNING: DO NOT USE THIS APPROACH IN PRODUCTION FOR SENSITIVE API KEYS.
// Your Gemini API Key will be embedded in the compiled application,
// making it vulnerable to extraction by decompilation.

import 'dart:convert';
import 'dart:developer' as developer; // For more detailed logging

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DirectGeminiChat extends StatefulWidget {
  const DirectGeminiChat({super.key});

  @override
  State<DirectGeminiChat> createState() => _DirectGeminiChatState();
}

class _DirectGeminiChatState extends State<DirectGeminiChat> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> _messages =
      []; // Stores {"role": "user/model", "text": "..."}
  bool _isLoading = false;
  final ScrollController _scrollController = ScrollController();

  // !!! CRITICAL SECURITY WARNING !!!
  // Replace with your actual Gemini API Key.
  // In a real app, NEVER hardcode this or embed it directly.
  // Use a secure backend proxy or serverless function.
  static const String _geminiApiKey =
      "AIzaSyCkOYwNZsNoEaBpNGIAOkSvfH7zukhqgFY"; // Ensure this is your actual key
  static const String _geminiApiUrl =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent";
  @override
  void initState() {
    super.initState();
    _messages.add({
      "role": "model",
      "text": "مرحباً! أنا مساعدك الذكي. كيف يمكنني مساعدتك؟"
    }); // Welcome message
    _scrollToBottom();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendToGemini(String userMessage) async {
    if (userMessage.isEmpty) return;

    setState(() {
      _messages.add({"role": "user", "text": userMessage});
      _messageController.clear();
      _isLoading = true;
    });
    _scrollToBottom();

    try {
      final payload = {
        "contents": [
          {
            "parts": [
              {"text": userMessage}
            ]
          }
        ]
      };

      developer.log('Sending request to Gemini API: $_geminiApiUrl');
      developer.log(
          'Request Headers: {Content-Type: application/json, X-Goog-Api-Key: $_geminiApiKey}');
      developer.log('Request Body: ${jsonEncode(payload)}');

      final response = await http.post(
        Uri.parse(_geminiApiUrl),
        headers: {
          'Content-Type': 'application/json',
          'X-Goog-Api-Key': _geminiApiKey, // API Key in header
        },
        body: jsonEncode(payload),
      );

      developer.log('Gemini API Response Status Code: ${response.statusCode}');
      developer.log('Gemini API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        String aiResponseText =
            "لم يتم الحصول على رد."; // No response received.

        if (jsonResponse['candidates'] != null &&
            jsonResponse['candidates'].isNotEmpty) {
          final firstCandidate = jsonResponse['candidates'][0];
          if (firstCandidate['content'] != null &&
              firstCandidate['content']['parts'] != null &&
              firstCandidate['content']['parts'].isNotEmpty) {
            aiResponseText = firstCandidate['content']['parts'][0]['text'];
          } else if (firstCandidate['finishReason'] != null) {
            aiResponseText =
                "انتهى النموذج بسبب: ${firstCandidate['finishReason']}."; // Model finished due to:
          }
        } else if (jsonResponse['promptFeedback'] != null) {
          // This block handles cases where the prompt itself was problematic (e.g., safety issues)
          // The promptFeedback usually contains details about why it was blocked.
          final safetyRatings = jsonResponse['promptFeedback']['safetyRatings'];
          String safetyDetails = "غير معروفة"; // Unknown
          if (safetyRatings != null && safetyRatings.isNotEmpty) {
            safetyDetails = safetyRatings
                .map((rating) =>
                    "${rating['category']}: ${rating['probability']}")
                .join(', ');
          }
          aiResponseText =
              "تم حظر السؤال بسبب إعدادات الأمان. التفاصيل: $safetyDetails"; // Question blocked due to safety settings. Details:
        }

        setState(() {
          _messages.add({"role": "model", "text": aiResponseText});
        });
      } else {
        setState(() {
          _messages.add({
            "role": "model",
            "text":
                "خطأ في API: ${response.statusCode}\nالاستجابة: ${response.body}"
          }); // API Error: Status Code: Response:
        });
      }
    } catch (e) {
      developer.log('Error sending message to Gemini API: $e',
          error: e, stackTrace: StackTrace.current);
      setState(() {
        _messages.add({
          "role": "model",
          "text": "حدث خطأ في الاتصال: $e"
        }); // Connection error:
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "محادثة Gemini مباشرة", // Direct Gemini Chat
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue.shade50, Colors.blue.shade100],
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16.0),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    final isUser = message['role'] == 'user';
                    return Align(
                      alignment:
                          isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 5.0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15.0, vertical: 10.0),
                        decoration: BoxDecoration(
                          color: isUser
                              ? Colors.blue.shade100
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(15.0),
                            topRight: const Radius.circular(15.0),
                            bottomLeft: Radius.circular(isUser ? 15.0 : 0),
                            bottomRight: Radius.circular(isUser ? 0 : 15.0),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 3,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          message['text']!,
                          style: TextStyle(
                            color:
                                isUser ? Colors.blue.shade900 : Colors.black87,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: 'اكتب رسالتك...', // Type your message...
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25.0),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 10.0),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25.0),
                            borderSide:
                                const BorderSide(color: Colors.blue, width: 2),
                          ),
                        ),
                        onSubmitted: (value) => _sendToGemini(value),
                      ),
                    ),
                    const SizedBox(width: 10),
                    _isLoading
                        ? CircularProgressIndicator(color: Colors.blue.shade700)
                        : FloatingActionButton(
                            onPressed: () =>
                                _sendToGemini(_messageController.text),
                            backgroundColor: Colors.blue.shade700,
                            foregroundColor: Colors.white,
                            elevation: 4,
                            child: const Icon(Icons.send),
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
