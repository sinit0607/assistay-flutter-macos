import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/components/loading_with_dots_scene/loading_with_dots_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class LoadingWithDotsSceneDesktop extends StatelessWidget {

  const LoadingWithDotsSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<LoadingWithDotsSceneBloc>(
      create: (context) => LoadingWithDotsSceneBloc(),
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
           key: const Key("a4d5eecb611d4b2d"),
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
               key: const Key("14ad80996389413b"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   spacing: QSpacing(
                     paddingLeft: "20px",
                     paddingRight: "20px",
                     paddingTop: "20px",
                     paddingBottom: "20px",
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
                       columnGap: "20px",
                       rowGap: "20px",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       hSpace: "20px",
                       vSpace: "20px",
                     ),
                   ),
                 ),
               ),
               children: [
QText(
                   key: const Key("e2305a1a015e4ca4"),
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
                         fontSize: "14px",
                         fontWeight: "400",
                         color: "#000000",
                         fontFamily: "Arial",
                         textAlign: "left",
                         backgroundType: "solid",
                       ),
                       content: "Loading",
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
QFlex(
                   key: const Key("70b5390c4c774aa7"),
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
                         width: "50px",
                         height: "10px",
                         minHeight: "auto",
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
                           columnGap: "10px",
                           rowGap: "10px",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                         grid: GridProp(
                           hSpace: "10px",
                           vSpace: "10px",
                         ),
                       ),
                       animation: [
                         QAnimationWidget(
                           animationType: "none",
                           duration: "1",
                           durationUnit: "s",
                           delay: "1000",
                           delayUnit: "ms",
                           iterationCount: "1",
                           direction: "normal",
                           fillMode: "linear",
                           isReversed: false,
                           minValue: "0",
                           maxValue: "1",
                           curve: "linear",
                         ),
                       ],
                     ),
                   ),
                   children: [
QContainer(
                       key: const Key("53cc928e75b94650"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "primaryColor",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "100px",
                             borderRadiusTopRight: "100px",
                             borderRadiusBottomLeft: "100px",
                             borderRadiusBottomRight: "100px",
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
                             width: "4px",
                             height: "4px",
                             minWidth: "auto",
                             minHeight: "auto",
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
                               duration: "2000",
                               durationUnit: "ms",
                               delay: "100",
                               delayUnit: "ms",
                               iterationCount: "infinite",
                               direction: "normal",
                               fillMode: "smooth",
                               isReversed: false,
                               minValue: "-5",
                               maxValue: "45",
                               midValue: "0",
                               curve: "smooth",
                             ),
                           ],
                         ),
                       ),
                       children: [
                       ],
                     ),
QContainer(
                       key: const Key("91ca67e5c6b647a5"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "primaryColor",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "100px",
                             borderRadiusTopRight: "100px",
                             borderRadiusBottomLeft: "100px",
                             borderRadiusBottomRight: "100px",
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
                             width: "4px",
                             height: "4px",
                             minWidth: "auto",
                             minHeight: "auto",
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
                               duration: "2000",
                               durationUnit: "ms",
                               delay: "200",
                               delayUnit: "ms",
                               iterationCount: "infinite",
                               direction: "normal",
                               fillMode: "smooth",
                               isReversed: false,
                               minValue: "-5",
                               maxValue: "45",
                               midValue: "0",
                               curve: "smooth",
                             ),
                           ],
                         ),
                       ),
                       children: [
                       ],
                     ),
QContainer(
                       key: const Key("ed011011f54f4d9f"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "primaryColor",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "100px",
                             borderRadiusTopRight: "100px",
                             borderRadiusBottomLeft: "100px",
                             borderRadiusBottomRight: "100px",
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
                             width: "4px",
                             height: "4px",
                             minWidth: "auto",
                             minHeight: "auto",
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
                               duration: "2000",
                               durationUnit: "ms",
                               delay: "300",
                               delayUnit: "ms",
                               iterationCount: "infinite",
                               direction: "normal",
                               fillMode: "smooth",
                               isReversed: false,
                               minValue: "-5",
                               maxValue: "45",
                               midValue: "0",
                               curve: "smooth",
                             ),
                           ],
                         ),
                       ),
                       children: [
                       ],
                     ),
QContainer(
                       key: const Key("c83e01efc32147b0"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "primaryColor",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "100px",
                             borderRadiusTopRight: "100px",
                             borderRadiusBottomLeft: "100px",
                             borderRadiusBottomRight: "100px",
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
                             width: "4px",
                             height: "4px",
                             minWidth: "auto",
                             minHeight: "auto",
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
                               duration: "2000",
                               durationUnit: "ms",
                               delay: "400",
                               delayUnit: "ms",
                               iterationCount: "infinite",
                               direction: "normal",
                               fillMode: "smooth",
                               isReversed: false,
                               minValue: "-5",
                               maxValue: "45",
                               midValue: "0",
                               curve: "smooth",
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
