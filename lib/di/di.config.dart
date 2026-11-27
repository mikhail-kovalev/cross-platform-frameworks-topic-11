// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cross_platform_frameworks/bloc/catalog/catalog_bloc.dart'
    as _i15;
import 'package:cross_platform_frameworks/data/device_database.dart' as _i319;
import 'package:cross_platform_frameworks/data/drift_catalog_repository.dart'
    as _i640;
import 'package:cross_platform_frameworks/models/catalog_repository.dart'
    as _i1058;
import 'package:cross_platform_frameworks/theme/theme_cubit.dart' as _i662;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i662.ThemeCubit>(() => _i662.ThemeCubit());
    gh.lazySingleton<_i319.AppDatabase>(() => _i319.AppDatabase());
    gh.lazySingleton<_i1058.CatalogRepository>(
      () => _i640.DriftCatalogRepository(gh<_i319.AppDatabase>()),
    );
    gh.factory<_i15.CatalogBloc>(
      () => _i15.CatalogBloc(gh<_i1058.CatalogRepository>()),
    );
    return this;
  }
}
