import 'package:flutter/cupertino.dart';
import 'package:notes3_app/note_app_ui/notes_home_page.dart';
import 'package:notes3_app/note_app_ui/notes_reading_page.dart';
import 'package:notes3_app/note_app_ui/notes_writing_page.dart';

import 'note_app_ui/notes_update_page.dart';

class AppRoutes {

  static String route_home = "/";
  static String route_reading = "/reading";
  static String route_writing = "/writing";
  static String route_update = "/update";


  static Map<String, WidgetBuilder> mRoots = {
    route_home : (context) => NotesHomePage(),
    route_reading : (context) => NotesReadingPage(),
    route_writing : (context) => NotesWritingPage(),
    route_update : (context) => NotesUpdatePage(),

  };
}