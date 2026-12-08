//go dobiva kliknatiot ispit i gi prikazuva site detali - datum, vreme, prostorii i status
//presmetuva kolku vreme preostanuva do ispitot vo format "X dena, Y casa"

import 'package:flutter/material.dart';
import '../models/exam_model.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  String _formatDate(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}.'
        '${d.month.toString().padLeft(2, '0')}.'
        '${d.year}';
  }

  String _formatTime(DateTime d) {
    return '${d.hour.toString().padLeft(2, '0')}:'
        '${d.minute.toString().padLeft(2, '0')}';
  }

  String _timeLeft(DateTime examDate) {
    final Duration diff = examDate.difference(DateTime.now());
    if (diff.isNegative) {
      return 'Испитот е поминат';
    }
    final int days = diff.inDays;
    final int hours = diff.inHours % 24;
    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    final Exam exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final bool isPast = exam.dateTime.isBefore(DateTime.now());
    final Color mainColor = isPast ? Colors.grey : Colors.lightBlue.shade700;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Детали за испит'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              exam.subject,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 3,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.calendar_today, color: mainColor),
                    title: const Text('Датум'),
                    subtitle: Text(_formatDate(exam.dateTime)),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.access_time, color: mainColor),
                    title: const Text('Време'),
                    subtitle: Text(_formatTime(exam.dateTime)),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.meeting_room, color: mainColor),
                    title: const Text('Простории'),
                    subtitle: Text(exam.rooms.join(', ')),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(
                      isPast ? Icons.history : Icons.event_available,
                      color: mainColor,
                    ),
                    title: const Text('Статус'),
                    subtitle: Text(isPast ? 'Поминат' : 'Претстои'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isPast ? Colors.grey.shade200 : Colors.lightBlue.shade50,
                border: Border.all(color: mainColor, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Icon(Icons.timer, size: 40, color: mainColor),
                  const SizedBox(height: 8),
                  const Text(
                    'Преостанато време',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _timeLeft(exam.dateTime),
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: mainColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}