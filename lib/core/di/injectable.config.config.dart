// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:my_todo_app/core/config/app_config.dart' as _i289;
import 'package:my_todo_app/core/di/injectable.config.dart' as _i392;
import 'package:my_todo_app/modules/todo_home/data/datasources/todo_remote_data_source.dart'
    as _i339;
import 'package:my_todo_app/modules/todo_home/data/datasources/todo_remote_data_source_impl.dart'
    as _i556;
import 'package:my_todo_app/modules/todo_home/data/repositories/todo_repository_impl.dart'
    as _i415;
import 'package:my_todo_app/modules/todo_home/domain/repositories/todo_repository.dart'
    as _i971;
import 'package:my_todo_app/modules/todo_home/domain/usecases/add_todo_usecase.dart'
    as _i952;
import 'package:my_todo_app/modules/todo_home/domain/usecases/delete_todo_usecase.dart'
    as _i128;
import 'package:my_todo_app/modules/todo_home/domain/usecases/get_todo_usecase.dart'
    as _i754;
import 'package:my_todo_app/modules/todo_home/domain/usecases/update_todo_usecase.dart'
    as _i81;
import 'package:my_todo_app/modules/todo_home/presentation/bloc/todo_bloc.dart'
    as _i816;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

const String _dev = 'dev';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final supabaseModule = _$SupabaseModule();
    gh.singleton<_i454.SupabaseClient>(() => supabaseModule.client);
    gh.factory<_i339.TodoRemoteDataSource>(
      () => _i556.TodoLocalDataSourceImpl(gh<_i454.SupabaseClient>()),
    );
    gh.singleton<_i289.AppConfig>(
      () => _i289.ProdAppConfig(),
      registerFor: {_dev},
    );
    gh.factory<_i971.TodoRepository>(
      () => _i415.TodoRepositoryImpl(
        remoteDataSource: gh<_i339.TodoRemoteDataSource>(),
      ),
    );
    gh.factory<_i952.AddTodoUsecase>(
      () => _i952.AddTodoUsecase(repository: gh<_i971.TodoRepository>()),
    );
    gh.factory<_i128.DeleteTodoUsecase>(
      () => _i128.DeleteTodoUsecase(repository: gh<_i971.TodoRepository>()),
    );
    gh.factory<_i754.GetTodoUsecase>(
      () => _i754.GetTodoUsecase(repository: gh<_i971.TodoRepository>()),
    );
    gh.factory<_i81.UpdateTodoUsecase>(
      () => _i81.UpdateTodoUsecase(repository: gh<_i971.TodoRepository>()),
    );
    gh.factory<_i816.TodoBloc>(
      () => _i816.TodoBloc(
        getTodoUsecase: gh<_i754.GetTodoUsecase>(),
        addTodoUsecase: gh<_i952.AddTodoUsecase>(),
        deleteTodoUsecase: gh<_i128.DeleteTodoUsecase>(),
        updateTodoUsecase: gh<_i81.UpdateTodoUsecase>(),
      ),
    );
    return this;
  }
}

class _$SupabaseModule extends _i392.SupabaseModule {}
