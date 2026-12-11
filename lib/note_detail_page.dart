  
import 'note.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class NoteDetailPage extends StatefulWidget {
  final Note note;

  const NoteDetailPage ({super.key, required this.note});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
  
  }
  
class _NoteDetailPageState extends State<NoteDetailPage>{
  final ValueNotifier<bool> _isPinnedNotifier = ValueNotifier<bool>(false);

  @override
  
    void dispose() {
      _isPinnedNotifier.dispose();
      super.dispose();
    }
    @override
     Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.note.title),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.note.title,
              style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(widget.note.text),
              const SizedBox(height: 24),
              ValueListenableBuilder<bool>(
                valueListenable: _isPinnedNotifier,
                builder: (context, isPinned, _) {
                  return ElevatedButton.icon(
                    onPressed: () => _isPinnedNotifier.value = !isPinned,
                    icon: Icon(
                      isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                  ),
                  label: Text(isPinned ? 'закреплено' : 'Закрепить'),
                  );
                },
                ),
            ],
                
            
            ),
          ),
      );
     }
    
  }
  

