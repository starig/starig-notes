part of 'home_cubit.dart';

@immutable
class HomeState {
  final List<NoteEntity> notes;

  const HomeState({required this.notes});

  HomeState copyWith({List<NoteEntity>? notes}) {
    return HomeState(notes: notes ?? this.notes);
  }
}
