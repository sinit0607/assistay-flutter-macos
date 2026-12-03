import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/components/shimmer_scene/shimmer_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class ShimmerSceneDesktop extends StatelessWidget {

  const ShimmerSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ShimmerSceneBloc>(
      create: (context) => ShimmerSceneBloc(),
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
           key: const Key("81429e85846c4c30"),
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
QContainer(
               key: const Key("8c0d7b4a80604302"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   spacing: QSpacing(
                     paddingLeft: "auto",
                     paddingRight: "auto",
                     paddingTop: "20px",
                     paddingBottom: "auto",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "auto",
                     marginBottom: "auto",
                   ),
                   dimension: QDimension(
                     width: "100%",
                     height: "auto",
                     minWidth: "auto",
                     minHeight: "100px",
                   ),
                   textStyle: QTextStyle(
                   ),
                   content: "Add Widgets",
                   layout: QLayout(
                     displayType: "flex",
                     visibility: true,
                     flex: FlexProp(
                       direction: "Vertical",
                       mainAxisAlignment: "start",
                       crossAxisAlignment: "start",
                       columnGap: "16px",
                       rowGap: "16px",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       hSpace: "16px",
                       vSpace: "16px",
                     ),
                   ),
                 ),
               ),
               children: [
QContainer(
                   key: const Key("a09a648341014c24"),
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
                           mainAxisAlignment: "start",
                           crossAxisAlignment: "center",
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
                       key: const Key("1c53f953976042e1"),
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
                             width: "20px",
                             height: "20px",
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
                           key: const Key("b21ed146508543f5"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 backgroundType: "linear",
                                 colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                 stops: ["0", "0.5", "1"],
                                 angle: "90°",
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
                                 width: "30%",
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
                                   duration: "2",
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
                       key: const Key("8d735d6ea4164065"),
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
                             width: "90%",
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
QContainer(
                           key: const Key("bfa47876a70f4a56"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("993661b61274470e"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
QContainer(
                   key: const Key("98295732f2f44827"),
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
                       key: const Key("08402b0ec4aa4eaa"),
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
                           key: const Key("c0476e884d404536"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 backgroundType: "linear",
                                 colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                 stops: ["0", "0.5", "1"],
                                 angle: "90°",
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
                                 width: "30%",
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
                                   duration: "2",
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
                       key: const Key("0ec8293106bd4c85"),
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
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                         ),
                       ),
                       children: [
QContainer(
                           key: const Key("5fb40781f80046f0"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("3d6d84f6ab874fb9"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
                           key: const Key("d088359047094685"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("a5498f3936554cf6"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
QContainer(
                   key: const Key("be3038775b5e4652"),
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
                       key: const Key("42474d3651074831"),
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
                           key: const Key("f14e0233d68b4366"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 backgroundType: "linear",
                                 colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                 stops: ["0", "0.5", "1"],
                                 angle: "90°",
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
                                 width: "30%",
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
                                   duration: "2",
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
                       key: const Key("dcd57396c79f4961"),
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
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                         ),
                       ),
                       children: [
QContainer(
                           key: const Key("32d989db4eb44574"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("17e0fe471ac64034"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
                           key: const Key("46c5e666a5384ee9"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("d04d252116df4db4"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
QContainer(
                   key: const Key("c7b13969ca294bd5"),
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
                       key: const Key("d523f78ead6a4425"),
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
                           key: const Key("c9a54e425e1d4cdb"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 backgroundType: "linear",
                                 colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                 stops: ["0", "0.5", "1"],
                                 angle: "90°",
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
                                 width: "30%",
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
                                   duration: "2",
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
                       key: const Key("c4d60cbad8f64396"),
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
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                         ),
                       ),
                       children: [
QContainer(
                           key: const Key("7ba48060d7d04012"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("33838693a3ca4871"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
                           key: const Key("020e77d1d9584ada"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("4b43aa11c3794b5e"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
QContainer(
                   key: const Key("5e93a6586f0b4300"),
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
                       key: const Key("604eabe73a6344d9"),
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
                           key: const Key("0269caf525824142"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 backgroundType: "linear",
                                 colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                 stops: ["0", "0.5", "1"],
                                 angle: "90°",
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
                                 width: "30%",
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
                                   duration: "2",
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
                       key: const Key("bde5b79b688b41ba"),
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
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                         ),
                       ),
                       children: [
QContainer(
                           key: const Key("9041fc7fcedf4a83"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("9fc139ff31ac425b"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
                           key: const Key("79178184e22a4760"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFDDE1E3",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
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
                               key: const Key("25156ba2b9024b96"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     backgroundType: "linear",
                                     colors: ["#80DDE1E3", "#80FFFFFF", "#80DDE1E3"],
                                     stops: ["0", "0.5", "1"],
                                     angle: "90°",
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
                                     width: "10%",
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
                                       duration: "3",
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
