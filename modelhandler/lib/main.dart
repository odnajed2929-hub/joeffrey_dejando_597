import 'package:flutter/material.dart';
import 'package:modelhandler/screen/Product%20Screen.dart';
import 'package:modelhandler/screen/chat_screen.dart';
import 'package:modelhandler/screen/dashboard_screen.dart';
import 'package:modelhandler/screen/login_screen.dart';
import 'package:modelhandler/screen/student_screen.dart';
import 'package:modelhandler/screen/users_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main()  async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://pojkikeglnaayizpuqlr.supabase.co', 
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBvamtpa2VnbG5hYXlpenB1cWxyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NzcwNTYsImV4cCI6MjA4NzQ1MzA1Nn0.uhVNwzeoo3OquzSjqpgGi0Z5wmtsMgKIp8bHJyskCV8');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

    
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ChatPage(username: 'jopri',),
      debugShowCheckedModeBanner: false,
    );
  }
}
