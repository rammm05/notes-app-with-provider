import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes3_app/db_provider.dart';
import 'package:notes3_app/note_app_ui/notes_writing_page.dart';
import 'package:notes3_app/note_model.dart';
import 'package:provider/provider.dart';
import '../app_constants.dart';
import '../db_helper.dart';

class NotesUpdatePage extends StatelessWidget{

  TextEditingController titleCotroller = TextEditingController();
  TextEditingController descCotroller = TextEditingController();

  ///DbHelper db = DbHelper.getInstance();
  ///List<Map<String, dynamic>> allNotes = [];

  /*getAllNotes()async{
    allNotes = await db.fetchData();
  }*/

  List colors = AppConstants.colorList;
  //Color color = colors[0];


  @override
  Widget build(BuildContext context) {
    colors.shuffle();
    print(colors[0]);

    List<NoteModel> allNotes = context.read<DbProvider>().getNotes();

    int index = ModalRoute.of(context)!.settings.arguments as int;

    titleCotroller.text = allNotes[index].title;
    descCotroller.text = allNotes[index].desc;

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
                  InkWell(
                    onTap: ()async{

                      /*bool check = await db.insertData(
                        newNote: NoteModel(
                            title: titleCotroller.text,
                            desc: descCotroller.text,
                            noteCreatedAt: DateTime.now().millisecondsSinceEpoch
                        )
                      );

                      if(check){
                        Navigator.pop(context);
                      }*/

                      /*context.read<DbProvider>().addNote(note: NoteModel(
                          title: titleCotroller.text,
                          desc: descCotroller.text,
                          noteCreatedAt: DateTime.now().millisecondsSinceEpoch));
                      Navigator.pop(context);*/

                      context.read<DbProvider>().updateNotes(updatedNote: NoteModel(
                          title: titleCotroller.text,
                          desc: descCotroller.text,
                          noteCreatedAt: DateTime.now().millisecondsSinceEpoch,
                        id: allNotes[index].id
                      ),
                      );

                      Navigator.pop(context);


                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      //width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade800,
                          borderRadius: BorderRadius.circular(11)
                      ),
                      child: Center(
                        child: Text("Save",style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                        ),),
                      ),
                    ),
                  )


                ],
              ),
              SizedBox(height: 30,),
              TextField(
                controller: titleCotroller,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderSide: BorderSide.none
                  ),
                  hint: Text("Title",
                      style: TextStyle(fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey
                      )
                  ),

                ),
              ),

              //SizedBox(height: 10,),

              TextField(
                controller: descCotroller,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  //fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  hint: Text("type something...",
                    style: TextStyle(fontSize: 25,
                        //fontWeight: FontWeight.bold,
                        color: Colors.grey
                    ),
                  ),
                  border: OutlineInputBorder(
                      borderSide: BorderSide.none
                  ),

                ),
              ),


            ],
          ),
        ),
      ),
    );
  }
}