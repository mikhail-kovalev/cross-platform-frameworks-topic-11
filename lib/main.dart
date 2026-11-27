import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/catalog/catalog_bloc.dart';
import 'di/di.dart';
import 'models/device_item.dart';
import 'models/local_account.dart';
import 'pages/detail_page.dart';
import 'pages/home_page.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/profile_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDI();
  runApp(const ElectronicDevicesApp());
}

class ElectronicDevicesApp extends StatefulWidget {
  const ElectronicDevicesApp({super.key, this.account});

  final LocalAccount? account;

  @override
  State<ElectronicDevicesApp> createState() => _ElectronicDevicesAppState();
}

class _ElectronicDevicesAppState extends State<ElectronicDevicesApp> {
  late final LocalAccount _account;

  @override
  void initState() {
    super.initState();
    _account = widget.account ?? LocalAccount();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(builder: _buildApp),
    );
  }

  Widget _buildApp(BuildContext context, ThemeMode themeMode) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Электронные устройства',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      initialRoute: Routes.loading,
      routes: {
        Routes.loading: (_) => const LoadingPage(),
        Routes.login: (_) => LoginPage(account: _account),
        Routes.register: (_) => RegisterPage(account: _account),
        Routes.home: (_) => BlocProvider(
          create: (_) => getIt<CatalogBloc>()..add(const LoadCatalog()),
          child: const HomePage(),
        ),
        Routes.profile: (_) => ProfilePage(account: _account),
      },
      onGenerateRoute: (settings) {
        if (settings.name == Routes.detail &&
            settings.arguments is DeviceItem) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) =>
                DetailPage(device: settings.arguments! as DeviceItem),
          );
        }
        return null;
      },
    );
  }
}
