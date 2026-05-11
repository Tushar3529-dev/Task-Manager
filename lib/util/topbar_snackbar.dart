import 'package:flutter/material.dart';
import 'package:task_manager/util/custome_snack.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';



class SnackbarHelper {
  static void showSuccess(
    BuildContext context,
    String message,
  ) {
    showTopSnackBar(
      Overlay.of(context),

      CustomSnackBar.success(
        message: message,

        backgroundColor:
            const Color(0xFFD5715B),
      ),
    );
  }

  static void showError(
    BuildContext context,
    String message,
  ) {
    showTopSnackBar(
      Overlay.of(context),

      CustomSnackBar.error(
        message: message,
      ),
    );
  }

  static void showInfo(
    BuildContext context,
    String message,
  ) {
    showTopSnackBar(
      Overlay.of(context),

      CustomSnackBar.info(
        message: message,
      ),
    );
  }
}