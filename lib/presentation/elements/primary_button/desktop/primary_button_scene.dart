import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/primary_button_scene/primary_button_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/primary_button/primary_button_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class PrimaryButtonSceneDesktop extends StatelessWidget {

  const PrimaryButtonSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<PrimaryButtonSceneBloc>(
      create: (context) => PrimaryButtonSceneBloc(),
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
           key: const Key("d28132f2356c4901"),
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
             QBlocSelector<PrimaryButtonBloc, PrimaryButtonState, PrimaryButtonState>(
               selector: (state) => state,
               builder: (context, pageState) => QButton(
                 key: const Key("b55396f8b39549c8"),
                 pseudoState: QPseudoState(
                   normal: QPseudoStateStyle(
                     background: QBackground(
                       bgColor: "#FF000000",
                       backgroundType: "solid",
                       boxfit: "cover",
                       imageRepeat: "noRepeat",
                     ),
                     decoration: QDecoration(
                       borderColorLeft: "secondaryColor",
                       borderColorRight: "secondaryColor",
                       borderColorTop: "secondaryColor",
                       borderColorBottom: "secondaryColor",
                       borderWidthLeft: "1px",
                       borderWidthRight: "1px",
                       borderWidthTop: "1px",
                       borderWidthBottom: "1px",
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
                       color: "neutralColor",
                       fontFamily: "DM Sans",
                       backgroundType: "solid",
                     ),
                     content: (((pageState.primaryButtonName)?.toString() ?? "").isNotEmpty && ((pageState.primaryButtonName)?.toString() ?? "") != "default" ? ((pageState.primaryButtonName)?.toString() ?? "") : "Submit"),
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
                       color: "neutralColor",
                       fontFamily: "DM Sans",
                       backgroundType: "solid",
                     ),
                     content: pageState.primaryButtonName,
                   ),
                   active: QPseudoStateStyle(
                     background: QBackground(
                       bgColor: "#FF3A3939",
                       backgroundType: "solid",
                       boxfit: "cover",
                       imageRepeat: "noRepeat",
                     ),
                   ),
                   focus: QPseudoStateStyle(
                     background: QBackground(
                       bgColor: "#FF2A2A2A",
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
