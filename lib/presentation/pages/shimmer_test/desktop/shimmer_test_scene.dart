import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/shimmer_test_scene/shimmer_test_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class ShimmerTestSceneDesktop extends StatelessWidget {

  const ShimmerTestSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ShimmerTestSceneBloc>(
      create: (context) => ShimmerTestSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return Material(
            color: Colors.transparent,
            child: QContainer(
       key: const Key("MainCanvasID"),
       pseudoState: QPseudoState(
         normal: QPseudoStateStyle(
           background: QBackground(
             bgColor: "#FFFFFFFF",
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
             width: "100vw",
             height: "auto",
             minHeight: "auto",
             overflowType: "scroll",
             scrollType: "overflow-y",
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
           key: const Key("729912f90cf749d8"),
           pseudoState: QPseudoState(
             normal: QPseudoStateStyle(
               decoration: QDecoration(
                 borderColorLeft: "borderColor",
                 borderColorRight: "borderColor",
                 borderColorTop: "borderColor",
                 borderColorBottom: "borderColor",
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
                 paddingLeft: "12px",
                 paddingRight: "12px",
                 paddingTop: "12px",
                 paddingBottom: "12px",
                 marginLeft: "auto",
                 marginRight: "auto",
                 marginTop: "auto",
                 marginBottom: "auto",
               ),
               dimension: QDimension(
                 width: "auto",
                 height: "auto",
                 minHeight: "auto",
               ),
               position: QPosition(
                 positionType: "relative",
               ),
               textStyle: QTextStyle(
               ),
               layout: QLayout(
                 displayType: "flex",
                 visibility: true,
                 flex: FlexProp(
                   direction: "Horizontal",
                   columnGap: "14px",
                   rowGap: "14px",
                   flexChildGrow: "0",
                   flexChildShrink: "1",
                   flexChildOrder: "0",
                 ),
                 grid: GridProp(
                   hSpace: "14px",
                   vSpace: "14px",
                 ),
               ),
             ),
           ),
           children: [
QFlex(
               key: const Key("719b05a810a244cf"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#FFDDE1E3",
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
                     overflowType: "hidden",
                   ),
                   textStyle: QTextStyle(
                   ),
                   content: "Add Widgets",
                   layout: QLayout(
                     displayType: "block",
                     visibility: true,
                     flex: FlexProp(
                       direction: "Vertical",
                       mainAxisAlignment: "start",
                       crossAxisAlignment: "start",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                   ),
                 ),
               ),
               children: [
QContainer(
                   key: const Key("3a81b1de3a004ee8"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         backgroundType: "linear",
                         colors: ["#80DDE1E3", "#66FFFFFF", "#80DDE1E3"],
                         stops: ["0", "0.5", "1"],
                         angle: "90°",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderRadiusTopLeft: "auto",
                         borderRadiusTopRight: "auto",
                         borderRadiusBottomLeft: "auto",
                         borderRadiusBottomRight: "auto",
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
                         width: "80%",
                         height: "100%",
                         minWidth: "auto",
                         minHeight: "auto",
                         overflowType: "visible",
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
                           crossAxisAlignment: "start",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                       ),
                       animation: [
                         QAnimationWidget(
                           animationType: "slideLeftRight",
                           duration: "1",
                           durationUnit: "s",
                           delay: "1000",
                           delayUnit: "ms",
                           iterationCount: "infinite",
                           direction: "normal",
                           fillMode: "linear",
                           isReversed: false,
                           minValue: "-10",
                           maxValue: "50",
                           curve: "linear",
                         ),
                       ],
                     ),
                   ),
                   children: [
                   ],
                 ),
               ],
             ),
QFlex(
               key: const Key("282c8de8c4ee4e5f"),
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
                     width: "85%",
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
                       mainAxisAlignment: "spaceBetween",
                       crossAxisAlignment: "start",
                       columnGap: "auto",
                       rowGap: "auto",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       hSpace: "auto",
                       vSpace: "auto",
                     ),
                   ),
                 ),
               ),
               children: [
QContainer(
                   key: const Key("4f7728b5779a434e"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "#FFDDE1E3",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderWidthLeft: "auto",
                         borderWidthRight: "auto",
                         borderWidthTop: "auto",
                         borderWidthBottom: "auto",
                         borderRadiusTopLeft: "4px",
                         borderRadiusTopRight: "4px",
                         borderRadiusBottomLeft: "4px",
                         borderRadiusBottomRight: "4px",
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
                         width: "100%",
                         height: "40%",
                         minWidth: "auto",
                         minHeight: "auto",
                         overflowType: "hidden",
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
                           crossAxisAlignment: "start",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                       ),
                     ),
                   ),
                   children: [
QContainer(
                       key: const Key("4a03c57a7e974abf"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             backgroundType: "linear",
                             colors: ["#80DDE1E3", "#66FFFFFF", "#80DDE1E3"],
                             stops: ["0", "0.5", "1"],
                             angle: "90°",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "auto",
                             borderRadiusTopRight: "auto",
                             borderRadiusBottomLeft: "auto",
                             borderRadiusBottomRight: "auto",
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
                             width: "50%",
                             height: "100%",
                             minWidth: "auto",
                             minHeight: "auto",
                             overflowType: "visible",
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
                               crossAxisAlignment: "start",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                           animation: [
                             QAnimationWidget(
                               animationType: "slideLeftRight",
                               duration: "1",
                               durationUnit: "s",
                               delay: "1000",
                               delayUnit: "ms",
                               iterationCount: "infinite",
                               direction: "normal",
                               fillMode: "linear",
                               isReversed: false,
                               minValue: "-50",
                               maxValue: "300",
                               curve: "linear",
                             ),
                           ],
                         ),
                       ),
                       children: [
                       ],
                     ),
                   ],
                 ),
QContainer(
                   key: const Key("5ea3f4ba6727498e"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "#FFDDE1E3",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderWidthLeft: "auto",
                         borderWidthRight: "auto",
                         borderWidthTop: "auto",
                         borderWidthBottom: "auto",
                         borderRadiusTopLeft: "4px",
                         borderRadiusTopRight: "4px",
                         borderRadiusBottomLeft: "4px",
                         borderRadiusBottomRight: "4px",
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
                         width: "80%",
                         height: "40%",
                         minWidth: "auto",
                         minHeight: "auto",
                         overflowType: "hidden",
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
                           crossAxisAlignment: "start",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                       ),
                     ),
                   ),
                   children: [
QContainer(
                       key: const Key("1731a73d117146b9"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             backgroundType: "linear",
                             colors: ["#80DDE1E3", "#66FFFFFF", "#80DDE1E3"],
                             stops: ["0", "0.5", "1"],
                             angle: "90°",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "auto",
                             borderRadiusTopRight: "auto",
                             borderRadiusBottomLeft: "auto",
                             borderRadiusBottomRight: "auto",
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
                             width: "50%",
                             height: "100%",
                             minWidth: "auto",
                             minHeight: "auto",
                             overflowType: "visible",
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
                               crossAxisAlignment: "start",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                           animation: [
                             QAnimationWidget(
                               animationType: "slideLeftRight",
                               duration: "1",
                               durationUnit: "s",
                               delay: "1000",
                               delayUnit: "ms",
                               iterationCount: "infinite",
                               direction: "normal",
                               fillMode: "linear",
                               isReversed: false,
                               minValue: "-50",
                               maxValue: "300",
                               curve: "linear",
                             ),
                           ],
                         ),
                       ),
                       children: [
                       ],
                     ),
                   ],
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
