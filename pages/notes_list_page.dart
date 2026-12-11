import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../models/note.dart';
import '../router/app_router.dart';

@RoutePage() 
class NotesListPage extends StatelessWidget {
  NotesListPage({super.key});
  final List<Note> notes = const [
    Note(
      title: 'Покупки на неделю',
      text: 'Купить молоко, хлеб, яйца, яблоки и кофе в зёрнах.',
      date: '10.12.2026',
    ),
    Note(
      title: 'Домашка по Flutter',
      text: 'Разобраться с auto_route, сгенерировать маршруты и подключить ValueNotifier.',
      date: '11.12.2026',
    ),
    Note(
      title: 'Идеи для проекта',
      text: 'Сделать трекер привычек с локальным сохранением данных и тёмной темой.',
      date: '08.12.2026',
    ),
    Note(
      title: 'Книги к прочтению',
      text: 'Чистый код (Роберт Мартин), Грокаем алгоритмы.',
      date: '05.12.2026',
    ),
    Note(
      title: 'План тренировки',
      text: 'Разминка 10 минут, подтягивания, отжимания, планка 3 подхода по 1 минуте.',
      date: '03.12.2026',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мои заметки')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return Card(
            child: ListTile(
              title: Text(
                note.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(note.date),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                context.router.push(NoteDetailRoute(note: note));
              },
            ),
          );
        },
      ),
    );
  }
}