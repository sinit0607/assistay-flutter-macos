import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/logout_button_scene/logout_button_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/logout_button/logout_button_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class LogoutButtonSceneDesktop extends StatelessWidget {

  const LogoutButtonSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LogoutButtonSceneBloc>(
      create: (context) => LogoutButtonSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return Material(
            color: Colors.transparent,
            child: QContainer(
       key: const Key("MainCanvasID"),
       pseudoState: QPseudoState(
         normal: QPseudoStateStyle(
           spacing: QSpacing(
             paddingLeft: "auto",
             paddingRight: "auto",
             paddingTop: "auto",
             paddingBottom: "auto",
             marginLeft: "auto",
             marginRight: "auto",
             marginTop: "auto",
             marginBottom: "auto",
           ),
           dimension: QDimension(
             width: "auto",
             height: "auto",
             overflowType: "visible",
           ),
           position: QPosition(
             positionType: "relative",
           ),
           textStyle: QTextStyle(
           ),
           layout: QLayout(
             displayType: "block",
             visibility: true,
             flex: FlexProp(
               direction: "vertical",
               flexChildGrow: "0",
               flexChildShrink: "1",
               flexChildOrder: "0",
             ),
           ),
         ),
       ),
       children: [
QContainer(
           key: const Key("f9354b7ccd0c4846"),
           pseudoState: QPseudoState(
             normal: QPseudoStateStyle(
               spacing: QSpacing(
                 paddingLeft: "auto",
                 paddingRight: "auto",
                 paddingTop: "auto",
                 paddingBottom: "auto",
                 marginLeft: "auto",
                 marginRight: "auto",
                 marginTop: "auto",
                 marginBottom: "auto",
               ),
               dimension: QDimension(
                 width: "100%",
                 height: "auto",
                 minHeight: "auto",
               ),
               position: QPosition(
                 positionType: "relative",
               ),
               textStyle: QTextStyle(
               ),
               layout: QLayout(
                 displayType: "block",
                 visibility: true,
                 flex: FlexProp(
                   direction: "vertical",
                   flexChildGrow: "0",
                   flexChildShrink: "1",
                   flexChildOrder: "0",
                 ),
               ),
             ),
           ),
           children: [
             QBlocSelector<LogoutButtonBloc, LogoutButtonState, LogoutButtonState>(
               selector: (state) => state,
               builder: (context, pageState) => QButton(
                 key: const Key("9dfbab5e0a6945f8"),
                 pseudoState: QPseudoState(
                   normal: QPseudoStateStyle(
                     background: QBackground(
                       bgColor: "#FFFF4745",
                       backgroundType: "solid",
                       boxfit: "cover",
                       imageRepeat: "noRepeat",
                     ),
                     decoration: QDecoration(
                       borderRadiusTopLeft: "12px",
                       borderRadiusTopRight: "12px",
                       borderRadiusBottomLeft: "12px",
                       borderRadiusBottomRight: "12px",
                     ),
                     spacing: QSpacing(
                       paddingLeft: "16px",
                       paddingRight: "16px",
                       paddingTop: "auto",
                       paddingBottom: "auto",
                       marginLeft: "auto",
                       marginRight: "auto",
                       marginTop: "auto",
                       marginBottom: "auto",
                     ),
                     dimension: QDimension(
                       width: "100%",
                       height: "54px",
                       minHeight: "auto",
                     ),
                     textStyle: QTextStyle(
                       fontSize: "h4",
                       fontWeight: "500",
                       color: "#FFFFFFFF",
                       fontFamily: "DM Sans",
                       backgroundType: "solid",
                     ),
                     content: (((pageState.logoutButton)?.toString() ?? "").isNotEmpty && ((pageState.logoutButton)?.toString() ?? "") != "default" ? ((pageState.logoutButton)?.toString() ?? "") : "Enter Text"),
                     layout: QLayout(
                       displayType: "block",
                       visibility: true,
                       flex: FlexProp(
                         direction: "vertical",
                         flexChildGrow: "0",
                         flexChildShrink: "1",
                         flexChildOrder: "0",
                       ),
                     ),
                   ),
                   hover: QPseudoStateStyle(
                     background: QBackground(
                       bgColor: "#FFE83B39",
                       backgroundType: "solid",
                       boxfit: "cover",
                       imageRepeat: "noRepeat",
                     ),
                   ),
                 ),
               ),
             ),
           ],
         ),
       ],
     )
          );
        }
      ),
    );
  }
}
