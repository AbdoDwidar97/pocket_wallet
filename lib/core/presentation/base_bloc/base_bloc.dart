import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/navigation/navigation_manager.dart';
import 'package:pocket_wallet/core/navigation/enums/app_popup_enum.dart';
import 'package:pocket_wallet/core/navigation/arguments/info_and_error_popup_args.dart';
import 'package:pocket_wallet/shell/di/service_locator_impl.dart';

abstract class BaseBloc<Event, State> extends Bloc<Event, State> {
  final NavigationManager navigationManager;

  BaseBloc(super.initialState) : navigationManager = sLocator.get<NavigationManager>();

  void handleError(String error) {
    navigationManager.showPopup(
      popup: AppPopupEnum.infoAndError,
      arguments: InfoAndErrorPopupArgs(
        title: 'Error',
        message: error,
        type: PopupType.error,
      ),
    );
  }
}
