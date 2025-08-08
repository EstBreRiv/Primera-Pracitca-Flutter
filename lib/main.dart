import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/presentation/chat/chat_screen.dart';
import 'package:yes_no_app/config/presentation/chat/providers/chat_provider.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';

//funcion main, esta funciona como raiz de toda la app
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //se envuelve el widget de chatScreen dentro del provider ya que esto permite que
    //toda la app tenga acceso al provider que funciona como puente entre lo que escribe el usuario
    // y la parte visual
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ChatProvider())],
      child: MaterialApp(
        title: 'Yes No App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme(selectedColor: 1).theme(),
        home: const ChatScreen(),
      ),
    );
  }
}
