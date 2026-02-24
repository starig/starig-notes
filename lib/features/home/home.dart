import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starig_notes/config/dependency_injection/di.dart';
import 'package:starig_notes/features/home/bloc/home_cubit.dart';
import 'package:starig_notes/features/home/view/home_view.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeCubit>(),
      child: HomeView(),
    );
  }
}
