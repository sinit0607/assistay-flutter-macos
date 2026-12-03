import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/components/header_scene/header_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class HeaderSceneDesktop extends StatelessWidget {

  const HeaderSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<HeaderSceneBloc>(
      create: (context) => HeaderSceneBloc(),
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
           key: const Key("a38faaabb0ed4172"),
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
                 width: "100vw",
                 height: "auto",
                 minHeight: "400px",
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
QFlex(
               key: const Key("e7b4115dfba34eaf"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#00000000",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                   spacing: QSpacing(
                     paddingLeft: "20px",
                     paddingRight: "20px",
                     paddingTop: "20px",
                     paddingBottom: "10px",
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
                     positionType: "fixed",
                     positionAlignment: "top",
                     top: "0px",
                   ),
                   textStyle: QTextStyle(
                   ),
                   content: "Add Widgets",
                   layout: QLayout(
                     displayType: "flex",
                     visibility: true,
                     flex: FlexProp(
                       direction: "Horizontal",
                       mainAxisAlignment: "start",
                       crossAxisAlignment: "center",
                       rowGap: "16px",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       vSpace: "16px",
                     ),
                   ),
                 ),
               ),
               children: [
QFlex(
                   key: const Key("3e18e5bace024fff"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "#FFFFFFFF",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderColorLeft: "borderColor",
                         borderColorRight: "borderColor",
                         borderColorTop: "borderColor",
                         borderColorBottom: "borderColor",
                         borderWidthLeft: "1px",
                         borderWidthRight: "1px",
                         borderWidthTop: "1px",
                         borderWidthBottom: "1px",
                         borderStyleLeft: "solid",
                         borderStyleRight: "solid",
                         borderStyleTop: "solid",
                         borderStyleBottom: "solid",
                         borderRadiusTopLeft: "22px",
                         borderRadiusTopRight: "22px",
                         borderRadiusBottomLeft: "22px",
                         borderRadiusBottomRight: "22px",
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
                         width: "40px",
                         height: "40px",
                         minHeight: "auto",
                       ),
                       textStyle: QTextStyle(
                       ),
                       content: "Add Widgets",
                       layout: QLayout(
                         displayType: "flex",
                         visibility: true,
                         flex: FlexProp(
                           direction: "Vertical",
                           mainAxisAlignment: "center",
                           crossAxisAlignment: "center",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                       ),
                     ),
                   ),
                   children: [
                     QImage(
                       key: const Key("83196edb98834169"),
                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-left.svg",
                       fit: "contain",
                       color: "#FF1F2A24",
                       aspectRatio: "22:22",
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
                             width: "22px",
                             height: "22px",
                             minWidth: "22px",
                             minHeight: "22px",
                           ),
                           textStyle: QTextStyle(
                             color: "#FF1F2A24",
                             backgroundType: "solid",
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
                     ),
                   ],
                 ),
QParagraph(
                   key: const Key("a57eb47775854141"),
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
                       ),
                       textStyle: QTextStyle(
                         fontSize: "header",
                         fontWeight: "700",
                         color: "primaryText",
                         fontFamily: "DM Sans",
                         height: "1.3px",
                         textAlign: "left",
                         backgroundType: "solid",
                       ),
                       content: "Heading",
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
                 ),
               ],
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
