import 'package:flutter/material.dart';
import 'package:memelab/domain/repositories/memes_local_repository.dart';

import 'data/services/memes_local_service.dart';
import 'ui/core/app_router.dart';
import 'ui/core/view_models/sesion_viewmodel.dart';

void main() {
  const repository = MemesLocalRepository(MemesLocalService());
  final sesion = SesionViewModel();
  final router = crearRouter(repository: repository, sesion: sesion);
  runApp(
    MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'MemeLab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      routerConfig: router,
    ),
  );
}
