import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:starig_notes/config/dependency_injection/di.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => getIt.init();
