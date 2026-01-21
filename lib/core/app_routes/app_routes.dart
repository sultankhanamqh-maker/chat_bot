import 'package:chat_bot/feature/home_page/presentation/ui/home_page.dart';
import 'package:flutter/cupertino.dart';

import '../../feature/chat/presentation/ui/chat_page.dart';
import '../../feature/splash/splash_page.dart';

class AppRoutes {

  static const String homePage = "/";
  static const String splashPage = "/splash_page";
  static const String chatPage = "/ChatPage";

  static Map<String, WidgetBuilder> get routes  => {
    homePage: (context) => HomePage(),
    splashPage: (context) => SplashPage(),
    chatPage: (context) => ChatPage(),
  };




}