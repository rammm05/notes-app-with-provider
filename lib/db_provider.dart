import 'package:flutter/cupertino.dart';
import 'package:notes3_app/db_helper.dart';
import 'package:notes3_app/note_model.dart';

class DbProvider extends ChangeNotifier{

  DbHelper dbHelper;
  DbProvider({required this.dbHelper});

  //data
  List<NoteModel> _mNotes = [];

  List<NoteModel> getNotes() => _mNotes;

  //events
  void addNote({required NoteModel note})async{
    bool isAdded = await dbHelper.insertData(newNote: note);

    if(isAdded){
      fetchAllNotes();
    }

  }

  void fetchAllNotes()async{
    _mNotes = await dbHelper.fetchData();
    notifyListeners();
  }

  void updateNotes({required NoteModel updatedNote}) async{
    bool isUpdated = await dbHelper.updateData(updatedNote: updatedNote);

    if(isUpdated){
      fetchAllNotes();
    }

  }

  void deleteNotes({required NoteModel deleteNote}) async {
    bool isDeleted = await dbHelper.deleteData(id: deleteNote.id!);

    if(isDeleted){
      fetchAllNotes();
    }
  }

}