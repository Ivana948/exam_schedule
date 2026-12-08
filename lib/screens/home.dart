//sodrzi hardcoded lista od 12 ispiti i gi podreduva hronoloski po datum
//prikazuva naslov so indeks, lista od kartichki i bedz najdolu so vkupniot broj ispiti

import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import '../widgets/exam_list.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Exam> exams = [
    Exam(
      subject: 'Мобилни информациски системи',
      dateTime: DateTime(2027, 1, 20, 9, 0),
      rooms: ['Лаб 2', 'Лаб 3'],
    ),
    Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2027, 1, 15, 12, 0),
      rooms: ['Лаб 13', 'Лаб 12'],
    ),
    Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2026, 11, 18, 10, 0),
      rooms: ['Амфитеатар ФИНКИ'],
    ),
    Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2027, 1, 27, 8, 0),
      rooms: ['Б 2.2', 'Б 3.2'],
    ),
    Exam(
      subject: 'Компјутерски мрежи и безбедност',
      dateTime: DateTime(2026, 11, 25, 14, 0),
      rooms: ['Лаб 138'],
    ),
    Exam(
      subject: 'Дизајн на интеракција човек-компјутер',
      dateTime: DateTime(2027, 2, 3, 11, 0),
      rooms: ['Лаб 215'],
    ),
    Exam(
      subject: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 1, 22, 13, 0),
      rooms: ['Амфитеатар ФИНКИ', 'Б 1'],
    ),
    Exam(
      subject: 'Софтверско инженерство',
      dateTime: DateTime(2026, 12, 2, 9, 0),
      rooms: ['Лаб 117'],
    ),
    Exam(
      subject: 'Дискретна математика',
      dateTime: DateTime(2027, 1, 13, 8, 0),
      rooms: ['Б 2.2'],
    ),
    Exam(
      subject: 'Објектно ориентирано програмирање',
      dateTime: DateTime(2027, 1, 30, 10, 0),
      rooms: ['Лаб 2', 'Лаб 12', 'Лаб 13'],
    ),
    Exam(
      subject: 'Интернет технологии',
      dateTime: DateTime(2026, 12, 9, 15, 0),
      rooms: ['Лаб 3'],
    ),
    Exam(
      subject: 'Анализа и дизајн на ИС',
      dateTime: DateTime(2027, 2, 6, 9, 0),
      rooms: ['Б 3.2'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: ExamList(exams: exams),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.lightBlue.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.event_note, color: Colors.lightBlue.shade800),
                const SizedBox(width: 8),
                Text(
                  'Вкупно испити: ${exams.length}',
                  style: TextStyle(
                    color: Colors.lightBlue.shade800,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}