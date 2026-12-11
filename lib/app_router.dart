import 'package:flutter/material.dart';
import 'note.dart';
import 'note_detail_page.dart';


import 'package:auto_route/auto_route.dart';
import 'notes_list_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter{
  @override
  
  List<AutoRoute> get routes => [
    AutoRoute(page: NotesListRoute.page, initial: true),
    AutoRoute(page: NoteDetailRoute.page),
  ];

}