import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:scoutaway/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Firebase initialization smoke test', (WidgetTester tester) async {
    await Firebase.initializeApp();
    expect(Firebase.apps.length, isNot(0));
  });
}
