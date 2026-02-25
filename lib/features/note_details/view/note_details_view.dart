import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starig_notes/config/utils/debouncer.dart';
import 'package:starig_notes/domain/notes/entities/note_entity.dart';
import 'package:starig_notes/features/home/bloc/home_cubit.dart';
import 'package:uuid/uuid.dart';

class NoteDetailsView extends StatefulWidget {
  final NoteEntity? initialNote;
  const NoteDetailsView({super.key, this.initialNote});

  @override
  State<NoteDetailsView> createState() => _NoteDetailsViewState();
}

class _NoteDetailsViewState extends State<NoteDetailsView> {
  late final TextEditingController _noteController;
  late final Debouncer _debouncer;
  NoteEntity? _note;
  final Uuid uuid = Uuid();

  void _onNoteTextChanged() {
    _debouncer(() {
      final text = _noteController.text;
      final title = text.split(RegExp(r'\r?\n')).first;
      final int lineBreakIndex = text.indexOf('\n');
      final content = lineBreakIndex != -1 ? text.substring(lineBreakIndex + 1) : '';
      if (_note == null) {
        _note = NoteEntity(uuid: uuid.v1(), title: title, content: content);
      } else {
        final note = _note!.copyWith(title: title, content: content);
        _note = note;
      }
      context.read<HomeCubit>().updateNote(_note!);
    });
  }

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController();
    if (widget.initialNote != null) {
      final text = '${widget.initialNote!.title}\n${widget.initialNote!.content}';
      _note = widget.initialNote;
      _noteController.text = text;
    } else {
      _note = NoteEntity(uuid: uuid.v1(), title: '', content: '');
    }

    _debouncer = Debouncer(delay: const Duration(milliseconds: 400));
    _noteController.addListener(_onNoteTextChanged);
  }

  @override
  void didUpdateWidget(oldWidget) {
    if (oldWidget.initialNote?.uuid != widget.initialNote?.uuid) {
      final text = '${widget.initialNote!.title}\n${widget.initialNote!.content}';
      _note = widget.initialNote;
      _noteController.text = text;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _noteController
      ..removeListener(_onNoteTextChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: 12, vertical: 12),
      child: TextField(
        controller: _noteController,
        maxLines: null,
        decoration: InputDecoration(border: .none),
      ),
    );
  }
}
