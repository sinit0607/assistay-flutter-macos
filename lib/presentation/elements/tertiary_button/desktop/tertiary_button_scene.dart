import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/tertiary_button_scene/tertiary_button_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/tertiary_button/tertiary_button_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class TertiaryButtonSceneDesktop extends StatelessWidget {

  const TertiaryButtonSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<TertiaryButtonSceneBloc>(
      create: (context) => TertiaryButtonSceneBloc(),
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
           key: const Key("ab9e362a342d472f"),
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
             QBlocSelector<TertiaryButtonBloc, TertiaryButtonState, TertiaryButtonState>(
               selector: (state) => state,
               builder: (context, pageState) => QButton(
                 key: const Key("66e0b49c20eb418b"),
                 pseudoState: QPseudoState(
                   normal: QPseudoStateStyle(
                     background: QBackground(
                       bgColor: "backgroundColor",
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
                       height: "42px",
                       minHeight: "auto",
                     ),
                     textStyle: QTextStyle(
                       fontSize: "h4",
                       fontWeight: "500",
                       color: "secondaryColor",
                       fontFamily: "DM Sans",
                       decoration: "underline",
                       backgroundType: "solid",
                     ),
                     content: (((pageState.viewReqButton)?.toString() ?? "").isNotEmpty && ((pageState.viewReqButton)?.toString() ?? "") != "default" ? ((pageState.viewReqButton)?.toString() ?? "") : "Enter Text"),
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
                     textStyle: QTextStyle(
                       fontSize: "h4",
                       fontWeight: "500",
                       color: "secondaryColor",
                       fontFamily: "DM Sans",
                       decoration: "underline",
                       backgroundType: "solid",
                     ),
                     content: pageState.viewReqButton,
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
