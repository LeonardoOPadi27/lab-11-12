import 'package:flutter_test/flutter_test.dart';
import 'package:laboratorio/main.dart';

void main() {
  testWidgets('muestra la pantalla de inicio de sesion', (tester) async {
    await tester.pumpWidget(const AppRoot());

    expect(find.text('Bienvenido'), findsOneWidget);
    expect(find.text('Ingresar'), findsOneWidget);
  });
}
