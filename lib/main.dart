import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/network/dio_provider.dart';
import 'data/datasources/product_remote_data_source.dart';
import 'data/repositories/product_repository_impl.dart';
import 'presentation/viewmodels/product_list_viewmodel.dart';
import 'presentation/views/splash_page.dart';
import 'presentation/views/company_about_page.dart';

void main() {
  final dio = DioProvider.create();
  final remote = ProductRemoteDataSource(dio);
  final repository = ProductRepositoryImpl(remote);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductListViewModel(repository)),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ITЕCO Store',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
      routes: {CompanyAboutPage.routeName: (_) => CompanyAboutPage()},
    );
  }
}
