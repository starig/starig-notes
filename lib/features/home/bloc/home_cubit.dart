import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:starig_notes/domain/notes/entities/note_entity.dart';
import 'package:uuid/uuid.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
    : super(
        HomeState(
          notes: [],
          selectedNote: null,
        ),
      );

  final Uuid uuid = Uuid();

  void addNote() {
    final note = NoteEntity(uuid: uuid.v1(), title: '', content: '');
    final updatedNotes = [...state.notes, note];
    emit(state.copyWith(notes: updatedNotes, selectedNote: note));
  }

  void selectNote(NoteEntity note) {
    emit(state.copyWith(selectedNote: note));
  }

  void updateNote(NoteEntity note) {
    final updatedNotes = [...state.notes];
    final existingNote = state.notes.firstWhereOrNull((stateNote) => stateNote.uuid == note.uuid);
    if (existingNote != null) {
      final indexOfNote = state.notes.indexOf(existingNote);
      if (note.title.isEmpty && note.content.isEmpty) {
        // updatedNotes.removeAt(indexOfNote);
      } else {
        updatedNotes[indexOfNote] = note;
      }
    } else {
      updatedNotes.add(note);
    }
    emit(state.copyWith(notes: updatedNotes));
  }
}
