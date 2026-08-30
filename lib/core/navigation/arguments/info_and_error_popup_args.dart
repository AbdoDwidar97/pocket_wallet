import 'package:pocket_wallet/core/navigation/arguments/popup_args.dart';

enum PopupType { info, error, question }

class InfoAndErrorPopupArgs extends PopupArgs {
  final String title;
  final String message;
  final PopupType type;

  const InfoAndErrorPopupArgs({
    required this.title,
    required this.message,
    this.type = PopupType.info,
  });
}
