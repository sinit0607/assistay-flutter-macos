import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/condition_builder_scene/condition_builder_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class ConditionBuilderSceneDesktop extends StatelessWidget {

  const ConditionBuilderSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ConditionBuilderSceneBloc>(
      create: (context) => ConditionBuilderSceneBloc(),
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
             minHeight: "100%",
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
           key: const Key("73455ac3926441d2"),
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
               key: const Key("4616674a8af1470e"),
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
                     height: "100vh",
                     minWidth: "auto",
                     minHeight: "auto",
                     maxWidth: "auto",
                     maxHeight: "auto",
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
                 if (false) ...[
QFlex(
                     key: const Key("e06a0065c0aa4743"),
                     pseudoState: QPseudoState(
                       normal: QPseudoStateStyle(
                         background: QBackground(
                           bgColor: "#FFE7E2D6",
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
                           paddingLeft: "4px",
                           paddingRight: "4px",
                           paddingTop: "4px",
                           paddingBottom: "4px",
                           marginLeft: "auto",
                           marginRight: "auto",
                           marginTop: "12px",
                           marginBottom: "auto",
                         ),
                         dimension: QDimension(
                           width: "100%",
                           height: "54px",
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
                             mainAxisAlignment: "spaceBetween",
                             crossAxisAlignment: "center",
                             flexChildGrow: "0",
                             flexChildShrink: "1",
                             flexChildOrder: "0",
                           ),
                         ),
                       ),
                     ),
                     children: [
QFlex(
                         key: const Key("1acad8b879234970"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "#FFFFFFFF",
                               backgroundType: "solid",
                               boxfit: "cover",
                               imageRepeat: "noRepeat",
                             ),
                             decoration: QDecoration(
                               borderRadiusTopLeft: "12px",
                               borderRadiusTopRight: "12px",
                               borderRadiusBottomLeft: "12px",
                               borderRadiusBottomRight: "12px",
                               shadowColor: "#14000000",
                               shadowBlurRadius: "6px",
                               shadowSpreadRadius: "0px",
                               shadowOffsetX: "0px",
                               shadowOffsetY: "2px",
                             ),
                             spacing: QSpacing(
                               paddingLeft: "15px",
                               paddingRight: "15px",
                               paddingTop: "auto",
                               paddingBottom: "auto",
                               marginLeft: "auto",
                               marginRight: "auto",
                               marginTop: "auto",
                               marginBottom: "auto",
                             ),
                             dimension: QDimension(
                               width: "50%",
                               height: "50px",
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
                                 crossAxisAlignment: "start",
                                 flexChildSizingType: "grow",
                                 flexChildGrow: "1",
                                 flexChildShrink: "1",
                                 flexChildOrder: "0",
                               ),
                             ),
                           ),
                         ),
                         children: [
QParagraph(
                             key: const Key("c54ce50c85004b2c"),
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
                                   fontSize: "h5",
                                   fontWeight: "600",
                                   color: "primaryText",
                                   fontFamily: "DM Sans",
                                   height: "1.3px",
                                   textAlign: "center",
                                   backgroundType: "solid",
                                 ),
                                 content: "As soon as possible",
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
QFlex(
                         key: const Key("e6bbc8e7e7604598"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "#00000000",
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
                               paddingLeft: "15px",
                               paddingRight: "15px",
                               paddingTop: "auto",
                               paddingBottom: "auto",
                               marginLeft: "auto",
                               marginRight: "auto",
                               marginTop: "auto",
                               marginBottom: "auto",
                             ),
                             dimension: QDimension(
                               width: "50%",
                               height: "50px",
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
                                 flexChildSizingType: "grow",
                                 flexChildGrow: "1",
                                 flexChildShrink: "1",
                                 flexChildOrder: "0",
                               ),
                             ),
                           ),
                         ),
                         children: [
QParagraph(
                             key: const Key("4a7d7fb224da4815"),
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
                                   minHeight: "auto",
                                 ),
                                 textStyle: QTextStyle(
                                   fontSize: "h5",
                                   fontWeight: "600",
                                   color: "secondaryText",
                                   fontFamily: "DM Sans",
                                   height: "1.3px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: "Schedule",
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
                 ] else ...[
QFlex(
                     key: const Key("a1cbe90d083642a3"),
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
                           minHeight: "100px",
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
QFlex(
                         key: const Key("01362f78d95140e2"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "#FFE7E2D6",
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
                               paddingLeft: "4px",
                               paddingRight: "4px",
                               paddingTop: "4px",
                               paddingBottom: "4px",
                               marginLeft: "auto",
                               marginRight: "auto",
                               marginTop: "12px",
                               marginBottom: "auto",
                             ),
                             dimension: QDimension(
                               width: "100%",
                               height: "54px",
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
                                 mainAxisAlignment: "spaceBetween",
                                 crossAxisAlignment: "center",
                                 flexChildGrow: "0",
                                 flexChildShrink: "1",
                                 flexChildOrder: "0",
                               ),
                             ),
                           ),
                         ),
                         children: [
QFlex(
                             key: const Key("93842fcc41c54d53"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "#00FFFFFF",
                                   backgroundType: "solid",
                                   boxfit: "cover",
                                   imageRepeat: "noRepeat",
                                 ),
                                 decoration: QDecoration(
                                   borderRadiusTopLeft: "12px",
                                   borderRadiusTopRight: "12px",
                                   borderRadiusBottomLeft: "12px",
                                   borderRadiusBottomRight: "12px",
                                   shadowColor: "#00000000",
                                   shadowBlurRadius: "0px",
                                   shadowSpreadRadius: "0px",
                                   shadowOffsetX: "0px",
                                   shadowOffsetY: "0px",
                                 ),
                                 spacing: QSpacing(
                                   paddingLeft: "15px",
                                   paddingRight: "15px",
                                   paddingTop: "auto",
                                   paddingBottom: "auto",
                                   marginLeft: "auto",
                                   marginRight: "auto",
                                   marginTop: "auto",
                                   marginBottom: "auto",
                                 ),
                                 dimension: QDimension(
                                   width: "50%",
                                   height: "50px",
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
                                     crossAxisAlignment: "start",
                                     flexChildSizingType: "grow",
                                     flexChildGrow: "1",
                                     flexChildShrink: "1",
                                     flexChildOrder: "0",
                                   ),
                                 ),
                               ),
                             ),
                             children: [
QParagraph(
                                 key: const Key("b582607c4bb44169"),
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
                                       fontSize: "h5",
                                       fontWeight: "600",
                                       color: "secondaryText",
                                       fontFamily: "DM Sans",
                                       height: "1.3px",
                                       textAlign: "center",
                                       backgroundType: "solid",
                                     ),
                                     content: "As soon as possible",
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
QFlex(
                             key: const Key("e76f0bea16214e68"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "#FFFFFFFF",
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
                                   paddingLeft: "15px",
                                   paddingRight: "15px",
                                   paddingTop: "auto",
                                   paddingBottom: "auto",
                                   marginLeft: "auto",
                                   marginRight: "auto",
                                   marginTop: "auto",
                                   marginBottom: "auto",
                                 ),
                                 dimension: QDimension(
                                   width: "50%",
                                   height: "50px",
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
                                     flexChildSizingType: "grow",
                                     flexChildGrow: "1",
                                     flexChildShrink: "1",
                                     flexChildOrder: "0",
                                   ),
                                 ),
                               ),
                             ),
                             children: [
QParagraph(
                                 key: const Key("57a3431d28434ed6"),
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
                                       minHeight: "auto",
                                     ),
                                     textStyle: QTextStyle(
                                       fontSize: "h5",
                                       fontWeight: "600",
                                       color: "primaryText",
                                       fontFamily: "DM Sans",
                                       height: "1.3px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "Schedule",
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
QFlex(
                         key: const Key("76fe6f5353344d0b"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             spacing: QSpacing(
                               paddingLeft: "auto",
                               paddingRight: "auto",
                               paddingTop: "auto",
                               paddingBottom: "auto",
                               marginLeft: "auto",
                               marginRight: "auto",
                               marginTop: "16px",
                               marginBottom: "auto",
                             ),
                             dimension: QDimension(
                               width: "auto",
                               height: "auto",
                             ),
                             textStyle: QTextStyle(
                             ),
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
QFlex(
                             key: const Key("5c9287fc79fd4b68"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "backgroundColor",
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
                                   borderRadiusTopLeft: "12px",
                                   borderRadiusTopRight: "12px",
                                   borderRadiusBottomLeft: "12px",
                                   borderRadiusBottomRight: "12px",
                                 ),
                                 spacing: QSpacing(
                                   paddingLeft: "16px",
                                   paddingRight: "16px",
                                   paddingTop: "16px",
                                   paddingBottom: "16px",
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
                                     direction: "Vertical",
                                     mainAxisAlignment: "start",
                                     crossAxisAlignment: "start",
                                     columnGap: "16px",
                                     flexChildGrow: "0",
                                     flexChildShrink: "1",
                                     flexChildOrder: "0",
                                   ),
                                   grid: GridProp(
                                     hSpace: "16px",
                                   ),
                                 ),
                               ),
                             ),
                             children: [
QParagraph(
                                 key: const Key("6640166d83dc4597"),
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
                                       fontSize: "h5",
                                       fontWeight: "600",
                                       color: "secondaryText",
                                       fontFamily: "DM Sans",
                                       height: "1.3px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "Day",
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
                                 key: const Key("d8b19369c06b45c1"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "#00000000",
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
                                         rowGap: "6px",
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                       grid: GridProp(
                                         vSpace: "6px",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
QFlex(
                                     key: const Key("38e7770c8bc44899"),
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
                                           borderRadiusTopLeft: "999px",
                                           borderRadiusTopRight: "999px",
                                           borderRadiusBottomLeft: "999px",
                                           borderRadiusBottomRight: "999px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "10px",
                                           paddingRight: "10px",
                                           paddingTop: "9px",
                                           paddingBottom: "9px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
                                             mainAxisAlignment: "center",
                                             crossAxisAlignment: "center",
                                             rowGap: "4px",
                                             flexChildGrow: "0",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             vSpace: "4px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
QParagraph(
                                         key: const Key("f07e47b05ec74aae"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Today",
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
QParagraph(
                                         key: const Key("f250f8e5e7ca47da"),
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
                                               fontSize: "h6",
                                               fontWeight: "400",
                                               color: "secondaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.4px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Thu 29",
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
QFlex(
                                     key: const Key("261435825c1b4ddc"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         background: QBackground(
                                           bgColor: "primaryColor",
                                           backgroundType: "solid",
                                           boxfit: "cover",
                                           imageRepeat: "noRepeat",
                                         ),
                                         decoration: QDecoration(
                                           borderRadiusTopLeft: "999px",
                                           borderRadiusTopRight: "999px",
                                           borderRadiusBottomLeft: "999px",
                                           borderRadiusBottomRight: "999px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "10px",
                                           paddingRight: "10px",
                                           paddingTop: "9px",
                                           paddingBottom: "9px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
                                             mainAxisAlignment: "center",
                                             crossAxisAlignment: "center",
                                             rowGap: "4px",
                                             flexChildGrow: "0",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             vSpace: "4px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
QParagraph(
                                         key: const Key("61354e3f8c2b43a9"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "neutralColor",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Tomorrow",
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
QParagraph(
                                         key: const Key("b59048dae1a043ee"),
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
                                               fontSize: "h6",
                                               fontWeight: "400",
                                               color: "secondaryColor",
                                               fontFamily: "DM Sans",
                                               height: "1.4px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Fri 30",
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
QFlex(
                                 key: const Key("70a84b98eeba4f0b"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "#00000000",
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
                                         rowGap: "8px",
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                       grid: GridProp(
                                         vSpace: "8px",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
QParagraph(
                                     key: const Key("bae62e07f5d4433a"),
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
                                           fontSize: "h5",
                                           fontWeight: "600",
                                           color: "secondaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Time",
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
                                     key: const Key("9ce536f7ad3144a7"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         background: QBackground(
                                           bgColor: "#00000000",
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
                                           width: "100%",
                                           height: "1px",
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
                                             mainAxisAlignment: "start",
                                             crossAxisAlignment: "start",
                                             flexChildSizingType: "grow",
                                             flexChildGrow: "1",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
                                     ],
                                   ),
QParagraph(
                                     key: const Key("0b1be9e7d51b4830"),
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
                                           fontSize: "h6",
                                           fontWeight: "400",
                                           color: "secondaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.4px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "30-min slots",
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
QFlex(
                                 key: const Key("9b4f4ba6a5d14a5f"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "#00000000",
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
                                         direction: "Vertical",
                                         mainAxisAlignment: "start",
                                         crossAxisAlignment: "center",
                                         columnGap: "8px",
                                         rowGap: "8px",
                                         flexWrap: "Wrap Down",
                                         flexWrapTitle: "Left To Right",
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                       grid: GridProp(
                                         hSpace: "8px",
                                         vSpace: "8px",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
QFlex(
                                     key: const Key("b18695869ace4dfd"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("5dd4a08de79c483a"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "6:30",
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
QFlex(
                                     key: const Key("523e71225d3040f8"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("b2d7be6a00164655"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "7:00",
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
QFlex(
                                     key: const Key("2d61a67fab984a08"),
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
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("a10669aebb4b4088"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "neutralColor",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "7:30 AM",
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
QFlex(
                                     key: const Key("ed444f0b956d4650"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("43917c49c4f64b79"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "8:00",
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
QFlex(
                                     key: const Key("f5ab4d58997b4651"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("069a6160b6604539"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "8:30",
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
QFlex(
                                     key: const Key("89bfa858fe5d4170"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("1a2c391e66424f83"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "9:00",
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
QParagraph(
                                 key: const Key("88b7aa51869241d4"),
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
                                       fontSize: "h5",
                                       fontWeight: "600",
                                       color: "secondaryText",
                                       fontFamily: "DM Sans",
                                       height: "1.3px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "Repeat",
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
                                 key: const Key("b3a9314e337e434a"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "#00000000",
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
                                         direction: "Vertical",
                                         mainAxisAlignment: "start",
                                         crossAxisAlignment: "center",
                                         columnGap: "8px",
                                         rowGap: "8px",
                                         flexWrap: "Wrap Down",
                                         flexWrapTitle: "Left To Right",
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                       grid: GridProp(
                                         hSpace: "8px",
                                         vSpace: "8px",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
QFlex(
                                     key: const Key("f879936c4cb04d2a"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         background: QBackground(
                                           bgColor: "primaryColor",
                                           backgroundType: "solid",
                                           boxfit: "cover",
                                           imageRepeat: "noRepeat",
                                         ),
                                         decoration: QDecoration(
                                           borderRadiusTopLeft: "999px",
                                           borderRadiusTopRight: "999px",
                                           borderRadiusBottomLeft: "999px",
                                           borderRadiusBottomRight: "999px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "10px",
                                           paddingRight: "10px",
                                           paddingTop: "9px",
                                           paddingBottom: "9px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("baadd654e2304f64"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "neutralColor",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "None",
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
QFlex(
                                     key: const Key("44911d497ae44fbb"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("76dec04021124064"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Daily",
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
QFlex(
                                     key: const Key("b42615cf38f04232"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("580c8fdd99934702"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Weekdays",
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
QFlex(
                                     key: const Key("ec920621f9684d76"),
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
                                           borderRadiusTopLeft: "100px",
                                           borderRadiusTopRight: "100px",
                                           borderRadiusBottomLeft: "100px",
                                           borderRadiusBottomRight: "100px",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "12px",
                                           paddingRight: "12px",
                                           paddingTop: "8px",
                                           paddingBottom: "8px",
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
                                         textStyle: QTextStyle(
                                         ),
                                         content: "Add Widgets",
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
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
QParagraph(
                                         key: const Key("6244d0dbdfb24502"),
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
                                               fontSize: "h5",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Custom",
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
                           ),
QFlex(
                             key: const Key("9a7b0d36604245a8"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "#FFF5ECDB",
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
                                   paddingTop: "14px",
                                   paddingBottom: "14px",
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
                                     rowGap: "10px",
                                     flexChildGrow: "0",
                                     flexChildShrink: "1",
                                     flexChildOrder: "0",
                                   ),
                                   grid: GridProp(
                                     vSpace: "10px",
                                   ),
                                 ),
                               ),
                             ),
                             children: [
                               QImage(
                                 key: const Key("b3b9406ff1334082"),
                                 imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/calendar-blank-outline.svg",
                                 fit: "contain",
                                 color: "#FFC9A281",
                                 aspectRatio: "18:18",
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
                                       width: "18px",
                                       height: "18px",
                                       minWidth: "18px",
                                       minHeight: "18px",
                                     ),
                                     textStyle: QTextStyle(
                                       color: "#FFC9A281",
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
QParagraph(
                                 key: const Key("00c962d8e1a64287"),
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
                                       fontSize: "h5",
                                       fontWeight: "500",
                                       color: "secondaryColor",
                                       fontFamily: "DM Sans",
                                       height: "1.45px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "Scheduled for Fri, 30 Oct · 7:30 AM",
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
                   ),
                 ],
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
