import 'package:api_test/feature/home/screens/homePage.dart';
import 'package:api_test/feature/auth/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/api/const/api_const.dart';
import 'core/api/local/cache_helper.dart';
import 'core/api/remote/dio.dart';
import 'core/observer/observer.dart';

main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = await MyBlocObserver();

  await DioFinalHelper.init();
  await CacheHelper.init();

  Widget? startWidget;

  token = CacheHelper.getData(key: 'token');

  if (token == null || token == '') {
    startWidget = LoginScreen();
  } else {
    startWidget = HomePageScreen();
  }

  runApp(MyApp(
    startWidget: startWidget,
  ));
}

class MyApp extends StatelessWidget {
  MyApp({
    super.key,
    required this.startWidget,
  });

  Widget startWidget;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: startWidget,
    );
  }
}
