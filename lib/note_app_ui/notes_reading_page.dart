import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes3_app/db_provider.dart';
import 'package:notes3_app/note_model.dart';
import 'package:provider/provider.dart';
import '../app_constants.dart';
import '../app_routes.dart';
import '../db_helper.dart';

class NotesReadingPage extends StatelessWidget{

  //DbHelper db = DbHelper.getInstance();
  //List<Map<String, dynamic>> allNotes = [];

  /*getAllNotes()async{
    allNotes = await db.fetchData();
  }*/

  var colors = AppConstants.colorList.shuffle();
  //Color color = colors[0];

  @override
  Widget build(BuildContext context) {

    List<NoteModel> allNotes = context.watch<DbProvider>().getNotes();
    //List<NoteModel> allNotes = context.read<DbProvider>().getNotes();

    var index = ModalRoute.of(context)!.settings.arguments as int;
    print("index is $index");

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(11)
                    ),
                    child: IconButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                        icon: Icon(CupertinoIcons.back, color: Colors.white , size: 30,)),
                  ),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade800,
                        borderRadius: BorderRadius.circular(11)
                    ),
                    child: InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, AppRoutes.route_update, arguments: index);
                      },
                        child: Icon(Icons.note_alt_outlined, color: Colors.white , size: 30,)),
                  )


                ],
              ),
              SizedBox(height: 30,),
              Text(allNotes[index].title,
                style: TextStyle(fontSize: 30,
                    fontWeight: FontWeight.bold,
                  color: Colors.white
                )
              ),
              SizedBox(height: 20,),
              Text(allNotes[index].noteCreatedAt.toString(), style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w300,
                  color: Colors.white
              )),
              SizedBox(height: 20,),
              Text(allNotes[index].desc,
                style: TextStyle(
                    fontSize: 20,
                  //fontWeight: FontWeight.w400
                    color: Colors.white

                )
              ),


            ],
          ),
        ),
      ),
    );
  }
}