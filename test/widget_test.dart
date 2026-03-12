import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:student_info_card/main.dart';
import 'package:student_info_card/viewmodels/student_viewmodel.dart';

void main() {
  testWidgets('Student Info Card app loads', (WidgetTester tester) async {
   
    await tester.pumpWidget(
      ChangeNotifierProvider<StudentViewModel>(
        create: (_) => StudentViewModel(),
        child: const MyApp(),
      ),
    );

    
    expect(find.text('Student Info Card - MVVM'), findsOneWidget);
    
   
    expect(find.textContaining('Student Name:'), findsOneWidget);
    
   
    expect(find.text('Student Grade'), findsOneWidget);
  });
}