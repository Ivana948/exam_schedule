//dobiva lista od ispiti i za sekoj ispit pravi po edna ExamCard
//koristi ListView.builder, pa listata moze da se skrola

import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import 'exam_card.dart';

class ExamList extends StatefulWidget {
  final List<Exam> exams;

  const ExamList({super.key, required this.exams});

  @override
  State<ExamList> createState() => _ExamListState();
}

class _ExamListState extends State<ExamList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.exams.length,
      itemBuilder: (context, index) {
        return ExamCard(exam: widget.exams[index]);
      },
    );
  }
}