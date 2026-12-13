import 'package:material_ui/material_ui.dart';
import 'core/router/app_router.dart';
import 'core/router/route_names.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const MercatoXApp());
}

class MercatoXApp extends StatelessWidget {
  const MercatoXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: appThemeModeNotifier,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: 'MercatoX',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          initialRoute: RouteNames.login,
          onGenerateRoute: AppRouter.onGenerateRoute,
        );
      },
    );
  }
}
