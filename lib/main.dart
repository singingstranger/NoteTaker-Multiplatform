import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/note_vm.dart';
import 'views/note_page.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

void main() async{
  if (!kIsWeb && (Platform.isMacOS || Platform.isWindows || Platform.isLinux)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(
    ChangeNotifierProvider(
      create: (_) => NotesViewModel(),
      child: MaterialApp(home: NotePage()),
    ),
  );
}

