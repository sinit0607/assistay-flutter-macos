import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_new_scene/all_request_new_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class AllRequestNewSceneDesktop extends StatelessWidget {

  const AllRequestNewSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AllRequestNewSceneBloc>(
      create: (context) => AllRequestNewSceneBloc(),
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
           key: const Key("19ed0898acb94b83"),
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
                 height: "100vh",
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
QFlex(
               key: const Key("0fca7a8918ee4894"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "backgroundColor",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                   spacing: QSpacing(
                     paddingLeft: "20px",
                     paddingRight: "20px",
                     paddingTop: "auto",
                     paddingBottom: "34px",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "auto",
                     marginBottom: "auto",
                   ),
                   dimension: QDimension(
                     width: "100%",
                     height: "100%",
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
                       crossAxisAlignment: "stretch",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                   ),
                 ),
               ),
               children: [
QFlex(
                   key: const Key("cb0d90c0a4f94140"),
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
                         marginTop: "20px",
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
                       key: const Key("c01c1dc14e2d4f8c"),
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
                           key: const Key("a67175d4f77c419b"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFFFFFFF",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
                                 borderColorLeft: "#FFE3E0D6",
                                 borderColorRight: "#FFE3E0D6",
                                 borderColorTop: "#FFE3E0D6",
                                 borderColorBottom: "#FFE3E0D6",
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
                               key: const Key("1c973d222f8848e4"),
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
                           key: const Key("cee1087f6b224126"),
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
                                 fontSize: "24px",
                                 fontWeight: "700",
                                 color: "#FF1F2A24",
                                 fontFamily: "DM Sans",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "All requests",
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
QContainer(
                   key: const Key("1e3b7a863e7a4b23"),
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
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                       ),
                     ),
                   ),
                   children: [
                     QBlocSelector<AllRequestNewSceneBloc, AllRequestNewSceneState, List<String>>(
                       selector: (state) => state.allRequest,
                       builder: (context, tabValue) {
                         return QTabBar(
                           widgetId: "961feb09c23040f6",
                       key: const Key("961feb09c23040f6"),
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
                               ),
                               textStyle: QTextStyle(
                               ),
                               layout: QLayout(
                                 displayType: "flex",
                                 visibility: true,
                                 flex: FlexProp(
                                   direction: "Vertical",
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                               ),
                               qTabBarStyle: QTabBarStyle(
                                 indicatorType: "Capsule",
                                 indicatorColor: "#FF000000",
                                 indicatorRadius: "100px",
                               ),
                             ),
                           ),
                           headerStyle: QPseudoStateStyle(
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
                               height: "42px",
                             ),
                             layout: QLayout(
                               displayType: "flex",
                               visibility: true,
                               flex: FlexProp(
                                 direction: "Horizontal",
                                 flexChildGrow: "0",
                                 flexChildShrink: "1",
                                 flexChildOrder: "0",
                               ),
                             ),
                           ),
                           childrenBuilder: (currentTab961feb09c23040f6) {
                             return List<QTab>.generate((tabValue ?? const []).length, (index961feb09c23040f6) {
                               final item961feb09c23040f6 = (tabValue ?? const [])[index961feb09c23040f6];
                               return
                               QTab(
                                 headerChildren: [
QTabHeader(
                                     key: const Key("5104b85fbfb941dd"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "20px",
                                           paddingRight: "20px",
                                           paddingTop: "auto",
                                           paddingBottom: "auto",
                                           marginLeft: "auto",
                                           marginRight: "auto",
                                           marginTop: "auto",
                                           marginBottom: "auto",
                                         ),
                                         dimension: QDimension(
                                           width: "auto",
                                           height: "100%",
                                         ),
                                         textStyle: QTextStyle(
                                         ),
                                         layout: QLayout(
                                           displayType: "flex",
                                           visibility: true,
                                           flex: FlexProp(
                                             direction: "Horizontal",
                                             mainAxisAlignment: "center",
                                             crossAxisAlignment: "center",
                                             columnGap: "5px",
                                             rowGap: "5px",
                                             flexChildGrow: "0",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             hSpace: "5px",
                                             vSpace: "5px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
QText(
                                         key: const Key("2db3b1e193f5484f"),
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
                                               fontWeight: "500",
                                               color: "${((currentTab961feb09c23040f6).toString() == (index961feb09c23040f6).toString()) ? '#FFFFFF' : '#000000'}",
                                               fontFamily: "DM Sans",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: item961feb09c23040f6?.toString() ?? "",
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
                                         key: const Key("951c0bd0196c4a06"),
                                         pseudoState: QPseudoState(
                                           normal: QPseudoStateStyle(
                                             background: QBackground(
                                               bgColor: "#FF8D2DCA",
                                               backgroundType: "solid",
                                               boxfit: "cover",
                                               imageRepeat: "noRepeat",
                                             ),
                                             decoration: QDecoration(
                                               borderColorLeft: "#FFFF5F74",
                                               borderColorRight: "#FFFF5F74",
                                               borderColorTop: "#FFFF5F74",
                                               borderColorBottom: "#FFFF5F74",
                                               borderRadiusTopLeft: "1000px",
                                               borderRadiusTopRight: "1000px",
                                               borderRadiusBottomLeft: "1000px",
                                               borderRadiusBottomRight: "1000px",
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
                                               width: "18px",
                                               height: "18px",
                                             ),
                                             position: QPosition(
                                               positionType: "static",
                                               positionAlignment: "topLeft",
                                             ),
                                             textStyle: QTextStyle(
                                             ),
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
                                             key: const Key("9a47096e4b854f11"),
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
                                                   fontSize: "8px",
                                                   fontWeight: "600",
                                                   color: "#FFFFFFFF",
                                                   fontFamily: "DM Sans",
                                                   height: "1px",
                                                   textAlign: "left",
                                                   backgroundType: "solid",
                                                 ),
                                                 content: "1",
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
                                 bodyChildren: [
QTabBody(
                                     key: const Key("dc2d0c421e2243dd"),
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
                                           minHeight: "300px",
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
QForm(
                                         key: const Key("21ae96efe1f041f5"),
                                         formId: "21ae96efe1f041f5",
                                         pseudoState: QPseudoState(
                                           normal: QPseudoStateStyle(
                                             spacing: QSpacing(
                                               paddingLeft: "auto",
                                               paddingRight: "auto",
                                               paddingTop: "auto",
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
                                             content: "Form",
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
                                             key: const Key("66e646bd6aa54d02"),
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
                                                 content: "text",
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
                                                 key: const Key("3990f40705584dcf"),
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
QInputText(
                                                     key: const Key("2d917cd452ad4c85"),
                                                     fieldConfig: QInputConfig(
                                                       hintText: "Search all request",
                                                       textInputType: "text",
                                                       maxLines: "1",
                                                       autoValidate: "false",
                                                       formId: "21ae96efe1f041f5",
                                                       fieldName: "text",
                                                       style: QTextStyle(
                                                         color: "#1D1B19",
                                                         fontSize: "16px",
                                                         fontFamily: "DM Sans",
                                                         backgroundType: "solid",
                                                       ),
                                                       hintStyle: QTextStyle(
                                                         color: "secondaryText",
                                                         fontSize: "14px",
                                                         fontWeight: "400",
                                                         fontFamily: "DM Sans",
                                                       ),
                                                     ),
                                                     validationConfig: InputValidationConfig(
                                                       required: "false",
                                                       validationStyle: QTextStyle(
                                                         color: "#FFFF0000",
                                                         fontSize: "12px",
                                                       ),
                                                     ),
                                                     onChanged: (value) {
      final state = context.read<AllRequestNewSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1E903DBCF7195B68264A8E5BD12F5);
      newMap['text'] = value;
      context.read<AllRequestNewSceneBloc>().add(AllRequestNewSceneFormInputData01A1E903DBCF7195B68264A8E5BD12F5Event(newMap));
},
                                                     pseudoState: QPseudoState(
                                                       normal: QPseudoStateStyle(
                                                         decoration: QDecoration(
                                                           borderColorLeft: "#FFE7D3FA",
                                                           borderColorRight: "#FFE7D3FA",
                                                           borderColorTop: "#FFE7D3FA",
                                                           borderColorBottom: "#FFE7D3FA",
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
                                                           paddingLeft: "40px",
                                                           paddingRight: "10px",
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
                                                         ),
                                                         position: QPosition(
                                                           positionType: "relative",
                                                         ),
                                                         textStyle: QTextStyle(
                                                           fontSize: "16px",
                                                           color: "#1D1B19",
                                                           fontFamily: "DM Sans",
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
                                                       focus: QPseudoStateStyle(
                                                         decoration: QDecoration(
                                                           borderColorLeft: "#FF8923E4",
                                                           borderColorRight: "#FF8923E4",
                                                           borderColorTop: "#FF8923E4",
                                                           borderColorBottom: "#FF8923E4",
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
                                                       ),
                                                     ),
                                                   ),
                                                   QImage(
                                                     key: const Key("bbd5ec7cff024eea"),
                                                     imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/magnify.svg",
                                                     fit: "contain",
                                                     color: "#FF1D1B19",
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
                                                         position: QPosition(
                                                           positionType: "absolute",
                                                           positionAlignment: "topLeft",
                                                           top: "15px",
                                                           left: "15px",
                                                         ),
                                                         textStyle: QTextStyle(
                                                           color: "#FF1D1B19",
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
QErrorMessage(
                                                 key: const Key("7e3e0e8a51044802"),
                                                 formId: "21ae96efe1f041f5",
                                                 fieldName: "text",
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
                                                     position: QPosition(
                                                       positionType: "absolute",
                                                       positionAlignment: "topRight",
                                                       top: "0px",
                                                       right: "0px",
                                                     ),
                                                     textStyle: QTextStyle(
                                                       fontSize: "20px",
                                                       fontWeight: "400",
                                                       color: "#FF0000",
                                                       backgroundType: "solid",
                                                     ),
                                                     content: "",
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
                                       QRepeater(
                                         key: const Key("14e36e94f17146a9"),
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
                                               maxHeight: "60vh",
                                               overflowType: "scroll",
                                               scrollType: "overflow-y",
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
                                         repeaterId: "14e36e94f17146a9",
                                         itemCount: const [].length,
                                         itemBuilder: (context, index) {
                                           final item = const [][index];
                                           final item14e36e94f17146a9 = item;
                                           final index14e36e94f17146a9 = index;
                                           return QFlex(
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 layout: QLayout(
                                                   displayType: "flex",
                                                   flex: FlexProp(
                                                     direction: "Vertical",
                                                     mainAxisAlignment: "start",
                                                     crossAxisAlignment: "start",
                                                   ),
                                                 ),
                                               ),
                                             ),
                                             children: [
QFlex(
                                                 key: const Key("6191602690ed4c8c"),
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
                                                         flexChildGrow: "0",
                                                         flexChildShrink: "1",
                                                         flexChildOrder: "0",
                                                       ),
                                                     ),
                                                   ),
                                                 ),
                                                 children: [
QFlex(
                                                     key: const Key("63c84500b38b405c"),
                                                     pseudoState: QPseudoState(
                                                       normal: QPseudoStateStyle(
                                                         background: QBackground(
                                                           bgColor: "#FFFFFFFF",
                                                           backgroundType: "solid",
                                                           boxfit: "cover",
                                                           imageRepeat: "noRepeat",
                                                         ),
                                                         decoration: QDecoration(
                                                           borderColorLeft: "#FFE7D3FA",
                                                           borderColorRight: "#FFE7D3FA",
                                                           borderColorTop: "#FFE7D3FA",
                                                           borderColorBottom: "#FFE7D3FA",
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
                                                             rowGap: "14px",
                                                             flexChildGrow: "0",
                                                             flexChildShrink: "1",
                                                             flexChildOrder: "0",
                                                           ),
                                                           grid: GridProp(
                                                             vSpace: "14px",
                                                           ),
                                                         ),
                                                       ),
                                                       active: QPseudoStateStyle(
                                                         decoration: QDecoration(
                                                           borderColorLeft: "#FF8923E4",
                                                           borderColorRight: "#FF8923E4",
                                                           borderColorTop: "#FF8923E4",
                                                           borderColorBottom: "#FF8923E4",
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
                                                       ),
                                                     ),
                                                     children: [
QFlex(
                                                         key: const Key("63b0ae273a3741b8"),
                                                         pseudoState: QPseudoState(
                                                           normal: QPseudoStateStyle(
                                                             background: QBackground(
                                                               bgColor: "iconBG",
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
                                                             key: const Key("7728e8302f5e41fe"),
                                                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/kitchen1.svg",
                                                             fit: "contain",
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
                                                                   minHeight: "auto",
                                                                 ),
                                                                 textStyle: QTextStyle(
                                                                 ),
                                                                 content: "Add Widgets Vertically",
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
                                                         key: const Key("9f5de489d50741e8"),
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
                                                               width: "50%",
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
                                                             key: const Key("d65ba40a18704264"),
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
                                                                   color: "#FF1F2A24",
                                                                   fontFamily: "DM Sans",
                                                                   height: "1.3px",
                                                                   textAlign: "left",
                                                                   softWrap: "true",
                                                                   backgroundType: "solid",
                                                                 ),
                                                                 content: "Laundry · Room 205",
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
                                                             key: const Key("6f01de04e4684fa2"),
                                                             pseudoState: QPseudoState(
                                                               normal: QPseudoStateStyle(
                                                                 spacing: QSpacing(
                                                                   paddingLeft: "auto",
                                                                   paddingRight: "auto",
                                                                   paddingTop: "auto",
                                                                   paddingBottom: "auto",
                                                                   marginLeft: "auto",
                                                                   marginRight: "auto",
                                                                   marginTop: "4px",
                                                                   marginBottom: "auto",
                                                                 ),
                                                                 dimension: QDimension(
                                                                   width: "auto",
                                                                   height: "auto",
                                                                 ),
                                                                 textStyle: QTextStyle(
                                                                   fontSize: "h6",
                                                                   fontWeight: "400",
                                                                   color: "#FF55615A",
                                                                   fontFamily: "DM Sans",
                                                                   height: "1.3px",
                                                                   textAlign: "left",
                                                                   softWrap: "true",
                                                                   backgroundType: "solid",
                                                                 ),
                                                                 content: "Cancelled by Kabir · 11:2…",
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
                                                       QContainer(
                                                         key: const Key("453363bd1d094065"),
                                                         pseudoState: QPseudoState(
                                                           normal: QPseudoStateStyle(
                                                             background: QBackground(
                                                               bgColor: "#FFFFF4EC",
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
                                                               displayType: "block",
                                                               visibility: true,
                                                               flex: FlexProp(
                                                                 direction: "Vertical",
                                                                 flexChildGrow: "0",
                                                                 flexChildShrink: "1",
                                                                 flexChildOrder: "0",
                                                               ),
                                                             ),
                                                           ),
                                                         ),
                                                         children: [
                                                           QWrapper(child: const PillsButton(key: Key("453363bd1d094065"))),
                                                         ],
                                                       ),
                                                     ],
                                                   ),
                                                 ],
                                               ),
                                             ],
                                           );
                                         },
                                       ),
                                     ],
                                   ),
                                 ],
                               );
                             });
                           },
                         );
                       },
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
