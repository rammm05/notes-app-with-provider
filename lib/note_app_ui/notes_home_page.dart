import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes3_app/db_provider.dart';
import 'package:provider/provider.dart';
import '../app_constants.dart';
import '../app_routes.dart';
import '../db_helper.dart';
import '../note_model.dart';

class NotesHomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return NotesHomePageState();
  }

}

class NotesHomePageState extends State<NotesHomePage>{

 /* DbHelper db = DbHelper.getInstance();

  List<NoteModel> allNotes = [];

  getAllNotes()async{
    allNotes = await db.fetchData();
  }*/

  var colors = AppConstants.colorList.shuffle();
  //Color color = colors[0];
  
  DateFormat df = DateFormat.yMMMd();
  DateFormat tf = DateFormat.jms();

  @override
  void initState() {
    super.initState();
    //getAllNotes();
    //..initial notes
    context.read<DbProvider>().fetchAllNotes();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade900,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Notes",style: TextStyle(
                  fontSize: 40,
                  color: Colors.white
              ),),
              Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(11)
                  ),
                  child: Icon(CupertinoIcons.search , color: Colors.white, size: 30,))
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Consumer<DbProvider>(builder: (context, provider, child){

          List<NoteModel> allNotes = provider.getNotes();

          return allNotes.isNotEmpty ? GridView.extent(
              maxCrossAxisExtent: 300,
              crossAxisSpacing: 11,
              mainAxisSpacing: 11,
              childAspectRatio: 3/4,

              children: List.generate(allNotes.length, (index){

                NoteModel currNote = allNotes[index];

                DateTime dt = DateTime.fromMillisecondsSinceEpoch(currNote.noteCreatedAt);
                return InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, AppRoutes.route_reading, arguments: index);
                  },
                  child: Container(
                    //width: 100,
                    //height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppConstants.notesData[index]["bgColor"],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(currNote.title,
                            style: TextStyle(fontSize: 20,
                                fontWeight: FontWeight.bold
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                          SizedBox(height: 5,),
                          Text(currNote.desc,
                            style: TextStyle(fontSize: 20,
                              //fontWeight: FontWeight.w400
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 4,
                          ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("${df.format(dt)} \n${tf.format(dt)}", style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w300
                              )),
                              IconButton(onPressed: (){
                                context.read<DbProvider>().deleteNotes(deleteNote: currNote);
                              },
                                  icon: Icon(CupertinoIcons.delete, color: Colors.black, size: 20,))
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              })
          ) 
              : Center(
            child: Text("No Notes yet !!",style: TextStyle(color: Colors.white),),
            
          );
        }),
      ),
      floatingActionButton: SizedBox(
        width: 100,
        height: 65,
        child: FloatingActionButton(onPressed: (){
          Navigator.pushNamed(context, AppRoutes.route_writing);
        },
          shape: CircleBorder(),
          backgroundColor: Colors.grey.shade800,
          child: Text("+",style: TextStyle(fontSize: 30, color: Colors.white),),

        ),
      ),
    );
  }
}