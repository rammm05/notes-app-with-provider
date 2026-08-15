
import 'dart:io';

import 'package:notes3_app/note_model.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  //private constructor
  DbHelper._();

  static DbHelper getInstance() => DbHelper._();

  Database? mDb;
  static const String DB_NAME = "notesDb.db";
  static const String TABLE_NOTES = "notes";

  static const String NOTE_ID = "note_id";
  static const String NOTE_TITLE = "note_title";
  static const String NOTE_DESC = "note_desc";
  static const String NOTE_CREATED_AT = "note_created_at";

  Future<Database> initDB() async {
    mDb = mDb ?? await openDB();
    return mDb!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, DB_NAME);

    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        //creating table
        db.execute(
          "create table $TABLE_NOTES ($NOTE_ID integer primary key autoincrement, $NOTE_TITLE text not null, $NOTE_DESC text not null, $NOTE_CREATED_AT text not null)",
        );
      },
    );
  }

  ///queries
  Future<bool> insertData({required NoteModel newNote}) async {
    Database db = await initDB();
    int rowsEffected = await db.insert(TABLE_NOTES, newNote.toMap());
    return rowsEffected > 0;
  }

  Future<List<NoteModel>> fetchData()async {
    Database db = await initDB();
    List<Map<String, dynamic>> data = await db.query(TABLE_NOTES);

    List<NoteModel> mNotes = [];

    for (Map<String, dynamic> eachData in data){
      NoteModel eachNote = NoteModel.fromMap(eachData);
      mNotes.add(eachNote);
    }
    return mNotes;

  }

  /*for (int i = 0 ; i < data.length ; i++){
      NoteModel eachNote = NoteModel.fromMap(data[i]);
      mNotes.add(eachNote);
    }
    return mNotes;

  }*/

  Future<bool> updateData({required NoteModel updatedNote}) async {
    Database db = await initDB();
    int rowsEffected = await db.update(TABLE_NOTES, updatedNote.toMap(),
      where: " $NOTE_ID = ${updatedNote.id} "
    );

    return rowsEffected > 0;
  }

  Future<bool> deleteData({required int id}) async {
    Database db = await initDB();
    int rowsEffected = await db.delete(TABLE_NOTES,
        where: " $NOTE_ID = $id",
    );

    return rowsEffected >0;
  }
}

