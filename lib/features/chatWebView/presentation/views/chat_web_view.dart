import 'package:flutter/material.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/chatWebView/presentation/views/widgets/web_view_body.dart';

class ChatWebView extends StatelessWidget {
  final String url;

  const ChatWebView({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Chat'),
      body: WebViewBody(url: url),
    );
  }
}
