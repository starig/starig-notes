import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starig_notes/config/screen_size.dart';
import 'package:starig_notes/features/home/bloc/home_cubit.dart';
import 'package:starig_notes/features/home/view/widgets/note_tile.dart';
import 'package:starig_notes/features/note_details/note_details.dart';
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
                        context.read<HomeCubit>().addNote();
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
                      if (state.notes.isEmpty) {
                        return SliverToBoxAdapter(
                          child: Center(
                            child: TextButton.icon(
                              onPressed: () {
                                context.read<HomeCubit>().addNote();
                              },
                              icon: Icon(Icons.add),
                              iconAlignment: .end,
                              label: Text(context.t.home.createNewNote),
                            ),
                          ),
                        );
                      }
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
                                        onTap: () {
                                          context.read<HomeCubit>().selectNote(note);
                                        },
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
            BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (previous, current) => current.selectedNote != previous.selectedNote,
              builder: (context, state) {
                return Expanded(
                  child: NoteDetails(
                    initialNote: state.selectedNote,
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
