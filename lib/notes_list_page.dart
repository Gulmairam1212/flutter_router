

import 'app_router.dart';
import 'package:auto_route/auto_route.dart';
import 'note.dart';

import 'package:flutter/material.dart';


@RoutePage()
class NotesListPage extends StatelessWidget{
   NotesListPage({super.key});

  final List<Note> notes =  [
    Note(title:'Первая заметка', text:'Подборный текст первой заметки.', date: '11.12.2026'),
    Note(title:'Покупки', text:'Книга, яблоко, кофе, фрукты.', date:  '10.12.2026'),
    Note(title:'Идея проекта', text:'Сделвть трекер привычек во Flutter.', date: '09.12.2026'),
    Note(title:'Встреча', text:'Созвон с родителями в 14:00.', date: '08.12.2026'),
    Note(title:'Книга', text:'Дочитать 150 страниц.', date: '07.12.2026'),
    Note(title:'Прогулка', text:' 20000 шагов .', date: '06.12.2026'),
  ];

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text(
        'Заметки'
        ),
        ),
        body:ListView.builder(
          itemCount:notes.length,
          itemBuilder: (context,index) {
            final note = notes[index];
            return ListTile(
              title: Text(note.title),
              subtitle: Text(note.date),
              onTap: () {
                context.router.push(NoteDetailRoute(note: note));
              },
            );
          }
          
           ),
  );
  }
  
}