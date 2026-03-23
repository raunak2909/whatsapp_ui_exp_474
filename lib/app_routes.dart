import 'package:flutter/cupertino.dart';
import 'package:whatsapp_ui_exp_474/splash_page.dart';
import 'package:whatsapp_ui_exp_474/wallpaper_detail_page.dart';
import 'package:whatsapp_ui_exp_474/wallpaper_list_page.dart';

class AppRoutes{

  static final String splash = "/";
  static final String wallPaperListHome = "/home";
  static final String wallPaperDetail = "/detail";

  static Map<String, WidgetBuilder> mRoutes = {
    splash : (context) => SplashPage(),
    wallPaperListHome : (context) => WallpaperListPage(),
    wallPaperDetail : (context) => WallpaperDetailPage(),
  };
}