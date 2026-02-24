import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starig_notes/config/screen_size.dart';
import 'package:starig_notes/domain/notes/entities/note_entity.dart';
import 'package:starig_notes/features/home/bloc/home_cubit.dart';
import 'package:starig_notes/features/home/view/widgets/note_tile.dart';
import 'package:starig_notes/i18n/generated/strings.g.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final GlobalKey<SliverAnimatedListState> sliverAnimatedListKey =
      GlobalKey<SliverAnimatedListState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSmallScreen = currentSize(context) <= .tablet;
    return Scaffold(
      body: Row(
        crossAxisAlignment: .stretch,
        children: [
          Container(
            width: isSmallScreen ? MediaQuery.sizeOf(context).width : 300,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer,
              borderRadius: .circular(8),
            ),
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  title: Text(context.t.home.appbarTitle),
                  backgroundColor: Colors.transparent,
                  actions: [
                    IconButton(
                      tooltip: context.t.home.addNote,
                      onPressed: () {
                        final NoteEntity note = NoteEntity(
                          title: 'New note 1221312312312',
                          content: 'New note content',
                        );
                        context.read<HomeCubit>().addNote(note);
                      },
                      icon: Icon(Icons.add),
                    ),
                  ],
                ),
                SliverPadding(
                  padding: .symmetric(horizontal: 4),
                  sliver: BlocConsumer<HomeCubit, HomeState>(
                    listenWhen: (previous, current) => current.notes.length > previous.notes.length,
                    listener: (context, state) {
                      final insertedIndex = state.notes.length - 1;
                      sliverAnimatedListKey.currentState?.insertItem(
                        insertedIndex,
                        duration: const Duration(milliseconds: 260),
                      );
                    },
                    builder: (context, state) {
                      return SliverAnimatedList(
                        key: sliverAnimatedListKey,
                        initialItemCount: state.notes.length,
                        itemBuilder: (context, index, animation) {
                          final note = state.notes[index];

                          return SizeTransition(
                            sizeFactor: CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOutCubic,
                            ),
                            axis: .vertical,
                            child: FadeTransition(
                              opacity: CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOut,
                              ),
                              child: SizedBox(
                                width: double.maxFinite,
                                child: Column(
                                  mainAxisSize: .min,
                                  crossAxisAlignment: .stretch,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 4),
                                      child: NoteTile(
                                        note: note,
                                        onTap: () {},
                                      ),
                                    ),
                                    if (index != state.notes.length - 1) Divider(),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          if (!isSmallScreen)
            Expanded(
              child: Padding(
                padding: .symmetric(horizontal: 12, vertical: 12),
                child: TextField(
                  maxLines: null,
                  decoration: InputDecoration(border: .none),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
