import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:starig_notes/domain/notes/entities/note_entity.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
    : super(
        HomeState(
          notes: [],
        ),
      );

  void addNote(NoteEntity note) {
    final updatedNotes = [...state.notes];
    updatedNotes.add(note);
    emit(state.copyWith(notes: updatedNotes));
  }
}
