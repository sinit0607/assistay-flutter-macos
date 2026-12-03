import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/outline_button_scene/outline_button_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/outline_button/outline_button_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class OutlineButtonSceneDesktop extends StatelessWidget {

  const OutlineButtonSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<OutlineButtonSceneBloc>(
      create: (context) => OutlineButtonSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return Material(
            color: Colors.transparent,
            child: QContainer(
       key: const Key("MainCanvasID"),
       pseudoState: QPseudoState(
         normal: QPseudoStateStyle(
           background: QBackground(
             bgColor: "#00FFFFFF",
             backgroundType: "solid",
             boxfit: "cover",
             imageRepeat: "noRepeat",
           ),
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
           key: const Key("916669a8d86f423e"),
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
             QBlocSelector<OutlineButtonBloc, OutlineButtonState, OutlineButtonState>(
               selector: (state) => state,
               builder: (context, pageState) => QButton(
                 key: const Key("b54584c663324abf"),
                 pseudoState: QPseudoState(
                   normal: QPseudoStateStyle(
                     background: QBackground(
                       bgColor: "#FFFFFFFF",
                       backgroundType: "solid",
                       boxfit: "cover",
                       imageRepeat: "noRepeat",
                     ),
                     decoration: QDecoration(
                       borderColorLeft: "secondaryColor",
                       borderColorRight: "secondaryColor",
                       borderColorTop: "secondaryColor",
                       borderColorBottom: "secondaryColor",
                       borderWidthLeft: "1.5px",
                       borderWidthRight: "1.5px",
                       borderWidthTop: "1.5px",
                       borderWidthBottom: "1.5px",
                       borderStyleLeft: "solid",
                       borderStyleRight: "solid",
                       borderStyleTop: "solid",
                       borderStyleBottom: "solid",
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
                       color: "secondaryColor",
                       fontFamily: "DM Sans",
                       backgroundType: "solid",
                     ),
                     content: (((pageState.cancelRequest)?.toString() ?? "").isNotEmpty && ((pageState.cancelRequest)?.toString() ?? "") != "default" ? ((pageState.cancelRequest)?.toString() ?? "") : "Cancel"),
                     cursor: "Click",
                     layout: QLayout(
                       displayType: "block",
                       visibility: true,
                       cursor: "Click",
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
                       bgColor: "#FFE4E4E4",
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
