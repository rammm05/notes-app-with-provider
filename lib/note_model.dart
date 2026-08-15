import 'package:notes3_app/db_helper.dart';

class NoteModel {

  int? id;
  String title;
  String desc;
  int noteCreatedAt;

  NoteModel({
        this.id,
        required this.title,
        required this.desc,
        required this.noteCreatedAt
      });

  ///...fromMapToModel -> fetch data
  factory NoteModel.fromMap(Map<String, dynamic> map){
    return NoteModel(
      id: map[DbHelper.NOTE_ID],
        title: map[DbHelper.NOTE_TITLE],
        desc: map[DbHelper.NOTE_DESC],
        noteCreatedAt: int.parse(map[DbHelper.NOTE_CREATED_AT])
    );

    /*static NoteModel fromMap(Map<String, dynamic> map){
    return NoteModel(
      id: map[DbHelper.NOTE_ID],
        title: map[DbHelper.NOTE_TITLE],
        desc: map[DbHelper.NOTE_DESC],
        noteCreatedAt: map[DbHelper.NOTE_CREATED_AT]
    );*/

  }

  ///...fromModelToMap -> insert data
  Map<String, dynamic> toMap(){
    return {
      DbHelper.NOTE_TITLE : title,
      DbHelper.NOTE_DESC : desc,
      DbHelper.NOTE_CREATED_AT : noteCreatedAt.toString(),
    };
  }

}