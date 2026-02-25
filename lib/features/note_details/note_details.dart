import 'package:flutter/material.dart';
import 'package:starig_notes/domain/notes/entities/note_entity.dart';
import 'package:starig_notes/features/note_details/view/note_details_view.dart';

class NoteDetails extends StatelessWidget {
  final NoteEntity? initialNote;
  const NoteDetails({super.key, this.initialNote});

  @override
  Widget build(BuildContext context) {
    return NoteDetailsView(
      initialNote: initialNote,
    );
  }
}
