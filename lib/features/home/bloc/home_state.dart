part of 'home_cubit.dart';

@immutable
class HomeState {
  static const Object _notSpecified = Object();

  final List<NoteEntity> notes;
  final NoteEntity? selectedNote;

  const HomeState({
    required this.notes,
    this.selectedNote,
  });

  HomeState copyWith({
    List<NoteEntity>? notes,
    Object? selectedNote = _notSpecified,
  }) {
    return HomeState(
      notes: notes ?? this.notes,
      selectedNote: identical(selectedNote, _notSpecified)
          ? this.selectedNote
          : selectedNote as NoteEntity?,
    );
  }
}
