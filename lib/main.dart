import 'package:flutter/material.dart';
import 'package:notes3_app/app_routes.dart';
import 'package:notes3_app/db_helper.dart';
import 'package:notes3_app/db_provider.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(create: (context){
      return DbProvider(dbHelper: DbHelper.getInstance());
    },
      child: MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //home: NotesHomePage(),
      initialRoute: AppRoutes.route_home,
      routes: AppRoutes.mRoots,

      debugShowCheckedModeBanner: false,

    );
  }
}
