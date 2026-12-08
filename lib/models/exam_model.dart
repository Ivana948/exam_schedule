//opisuva eden ispit - ime na predmet, datum i vreme, i prostorii
//cista dart klasa bez flutter, so named parametri vo konstruktorot

class Exam {
  String subject;
  DateTime dateTime;
  List<String> rooms;

  Exam({required this.subject, required this.dateTime, required this.rooms});
}