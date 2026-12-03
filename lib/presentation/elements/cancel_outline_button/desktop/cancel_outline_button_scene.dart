import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/cancel_outline_button_scene/cancel_outline_button_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class CancelOutlineButtonSceneDesktop extends StatelessWidget {

  const CancelOutlineButtonSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<CancelOutlineButtonSceneBloc>(
      create: (context) => CancelOutlineButtonSceneBloc(),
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
           key: const Key("5d1b61c613454d10"),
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
QButton(
               key: const Key("07ae3eda4a874bdd"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#FFFFFFFF",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                   decoration: QDecoration(
                     borderColorLeft: "#FFE50000",
                     borderColorRight: "#FFE50000",
                     borderColorTop: "#FFE50000",
                     borderColorBottom: "#FFE50000",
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
                     color: "#FFE50000",
                     fontFamily: "DM Sans",
                     backgroundType: "solid",
                   ),
                   content: "Cancel",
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
                     bgColor: "#FFFEF0F0",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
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
