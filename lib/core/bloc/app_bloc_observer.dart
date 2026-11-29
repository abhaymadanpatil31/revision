import "dart:developer";

import "package:flutter_bloc/flutter_bloc.dart";

class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    log("Created : ${bloc.runtimeType}");
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    log("Event : $event");
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    log("Change : $change");
  }

  @override
  void onError(BlocBase base, Object error, StackTrace stackTrace) {
    super.onError(base, error, stackTrace);
    log("Error : $error");
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    log("Close : ${bloc.runtimeType}");
  }
}
