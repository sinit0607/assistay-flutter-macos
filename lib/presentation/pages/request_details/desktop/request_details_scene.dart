import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_details_scene/request_details_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_details/request_details_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/outline_button/outline_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class RequestDetailsSceneDesktop extends StatelessWidget {

  const RequestDetailsSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestDetailsSceneBloc>(
      create: (context) => RequestDetailsSceneBloc(),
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
           key: const Key("a26e133f017544c6"),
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
               key: const Key("c5cdc6dff83d4fe4"),
               actions: QActions(
                 onLoad: () {
        context.read<RequestDetailsSceneBloc>().add(RequestDetailsSceneTriggerc5cdc6dff83d4fe4OnLoadEvent());
      },
               ),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "backgroundColor",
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
                   key: const Key("bd11cdbf69db4ddc"),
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
                           direction: "Vertical",
                           mainAxisAlignment: "start",
                           crossAxisAlignment: "stretch",
                           columnGap: "15px",
                           rowGap: "15px",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                         grid: GridProp(
                           hSpace: "15px",
                           vSpace: "15px",
                         ),
                       ),
                     ),
                   ),
                   children: [
QFlex(
                       key: const Key("870a678bad564d59"),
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
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                         ),
                       ),
                       children: [
QFlex(
                           key: const Key("886a12a3d6424f23"),
                           actions: QActions(
                             onClick: () {
        context.read<RequestDetailsSceneBloc>().add(RequestDetailsSceneTrigger886a12a3d6424f23OnClickEvent());
      },
                           ),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFFFFFFF",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
                                 borderColorLeft: "border2",
                                 borderColorRight: "border2",
                                 borderColorTop: "border2",
                                 borderColorBottom: "border2",
                                 borderWidthLeft: "1px",
                                 borderWidthRight: "1px",
                                 borderWidthTop: "1px",
                                 borderWidthBottom: "1px",
                                 borderStyleLeft: "solid",
                                 borderStyleRight: "solid",
                                 borderStyleTop: "solid",
                                 borderStyleBottom: "solid",
                                 borderRadiusTopLeft: "20px",
                                 borderRadiusTopRight: "20px",
                                 borderRadiusBottomLeft: "20px",
                                 borderRadiusBottomRight: "20px",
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
                               key: const Key("905051a47ab2406f"),
                               imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-left.svg",
                               fit: "contain",
                               color: "#FF292F2B",
                               aspectRatio: "20:20",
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
                                     width: "20px",
                                     height: "20px",
                                     minWidth: "20px",
                                     minHeight: "20px",
                                   ),
                                   textStyle: QTextStyle(
                                     color: "#FF292F2B",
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
                           key: const Key("58d59c851f694c47"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               spacing: QSpacing(
                                 paddingLeft: "auto",
                                 paddingRight: "auto",
                                 paddingTop: "auto",
                                 paddingBottom: "auto",
                                 marginLeft: "12px",
                                 marginRight: "auto",
                                 marginTop: "auto",
                                 marginBottom: "auto",
                               ),
                               dimension: QDimension(
                                 width: "100%",
                                 height: "auto",
                               ),
                               textStyle: QTextStyle(
                                 fontSize: "header",
                                 fontWeight: "600",
                                 color: "primaryText",
                                 fontFamily: "DM Sans",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "Req #1042",
                               layout: QLayout(
                                 displayType: "block",
                                 visibility: true,
                                 flex: FlexProp(
                                   direction: "vertical",
                                   flexChildSizingType: "grow",
                                   flexChildGrow: "1",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                               ),
                             ),
                           ),
                         ),
                         QContainer(
                           key: const Key("1102db4ce5de4a31"),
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
                             QWrapper(child: const PillsButton(key: Key("1102db4ce5de4a31"))),
                           ],
                         ),
                       ],
                     ),
QFlex(
                       key: const Key("1c9bf9f83fff474a"),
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
                               direction: "Vertical",
                               mainAxisAlignment: "start",
                               crossAxisAlignment: "start",
                               columnGap: "12px",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                             grid: GridProp(
                               hSpace: "12px",
                             ),
                           ),
                         ),
                       ),
                       children: [
QFlex(
                           key: const Key("b133352beaac41c2"),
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
                                   rowGap: "12px",
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                                 grid: GridProp(
                                   vSpace: "12px",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QFlex(
                               key: const Key("04891bfcc8ab4ca8"),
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
                                     width: "44px",
                                     height: "44px",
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
                                   key: const Key("2d2980bc66634b78"),
                                   imageUrl: "https://kuick-image-cdn.redoq.host/abode/housekeeping2.svg",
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
                               key: const Key("8828b2db30f24290"),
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
                                       crossAxisAlignment: "start",
                                       columnGap: "2px",
                                       flexChildSizingType: "grow",
                                       flexChildGrow: "1",
                                       flexChildShrink: "1",
                                       flexChildOrder: "0",
                                     ),
                                     grid: GridProp(
                                       hSpace: "2px",
                                     ),
                                   ),
                                 ),
                               ),
                               children: [
QParagraph(
                                   key: const Key("09b5ec6a3e23465c"),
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
                                         fontSize: "h3",
                                         fontWeight: "600",
                                         color: "primaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.3px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Housekeeping",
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
                                   key: const Key("0ba5f3dba91248d3"),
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
                                         width: "62%",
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
                                       content: "Room 204 · Master bedroom",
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
                           key: const Key("ab6bd139dc8c4252"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "borderColor",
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
                                 width: "288px",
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
                           ],
                         ),
QParagraph(
                           key: const Key("eaefe428874a42ae"),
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
                                 fontSize: "h5",
                                 fontWeight: "400",
                                 color: "primaryText",
                                 fontFamily: "DM Sans",
                                 height: "1.45px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "“Fresh towels, please — 2 bath, 2 hand.”",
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
                           key: const Key("e2b7764061dc4099"),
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
                             QImage(
                               key: const Key("616b97a78705498e"),
                               imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/clock-outline.svg",
                               fit: "contain",
                               color: "#FF777A73",
                               aspectRatio: "16:16",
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
                                     width: "16px",
                                     height: "16px",
                                     minWidth: "16px",
                                     minHeight: "16px",
                                   ),
                                   textStyle: QTextStyle(
                                     color: "#FF777A73",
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
                               key: const Key("b793c0bfa86a4fb3"),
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
                                   content: "Requested today, 10:24 AM",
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
                       key: const Key("2cb53d30bd0542dc"),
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
                             fontWeight: "700",
                             color: "secondaryText",
                             fontFamily: "DM Sans",
                             letterSpacing: "0.88px",
                             height: "1.3px",
                             textAlign: "left",
                             backgroundType: "solid",
                           ),
                           content: "PROGRESS",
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
                       key: const Key("c742114bafa04c71"),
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
                               direction: "Vertical",
                               mainAxisAlignment: "start",
                               crossAxisAlignment: "start",
                               columnGap: "4px",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                             grid: GridProp(
                               hSpace: "4px",
                             ),
                           ),
                         ),
                       ),
                       children: [
QFlex(
                           key: const Key("5ba41dc557b64923"),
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
                                   crossAxisAlignment: "start",
                                   rowGap: "12px",
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                                 grid: GridProp(
                                   vSpace: "12px",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QFlex(
                               key: const Key("6f7d08e5160545fd"),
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
                                       direction: "Vertical",
                                       mainAxisAlignment: "start",
                                       crossAxisAlignment: "center",
                                       columnGap: "4px",
                                       flexChildGrow: "0",
                                       flexChildShrink: "1",
                                       flexChildOrder: "0",
                                     ),
                                     grid: GridProp(
                                       hSpace: "4px",
                                     ),
                                   ),
                                 ),
                               ),
                               children: [
QFlex(
                                   key: const Key("13b498cb62894127"),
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
                                         width: "24px",
                                         height: "24px",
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
                                       key: const Key("1e4879e707e04a91"),
                                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/check.svg",
                                       fit: "contain",
                                       color: "#FFFFFFFF",
                                       aspectRatio: "14:14",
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
                                             width: "14px",
                                             height: "14px",
                                             minWidth: "14px",
                                             minHeight: "14px",
                                           ),
                                           textStyle: QTextStyle(
                                             color: "#FFFFFFFF",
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
QFlex(
                                   key: const Key("4711fb1a93c24b21"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "#FFDCE7E1",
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
                                         width: "2px",
                                         height: "22px",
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
                                   ],
                                 ),
                               ],
                             ),
QFlex(
                               key: const Key("bf15dc3bd41e45d5"),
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
                                       crossAxisAlignment: "start",
                                       columnGap: "2px",
                                       flexChildSizingType: "grow",
                                       flexChildGrow: "1",
                                       flexChildShrink: "1",
                                       flexChildOrder: "0",
                                     ),
                                     grid: GridProp(
                                       hSpace: "2px",
                                     ),
                                   ),
                                 ),
                               ),
                               children: [
QParagraph(
                                   key: const Key("a0dd69b54ff6475c"),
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
                                         fontSize: "h4",
                                         fontWeight: "500",
                                         color: "primaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.45px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Pending",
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
                                   key: const Key("9f78dc32c07347a6"),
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
                                       content: "Request created · 10:24 AM",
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
                           key: const Key("a6f7ddca2bde4c48"),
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
                                   crossAxisAlignment: "start",
                                   rowGap: "12px",
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                                 grid: GridProp(
                                   vSpace: "12px",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QFlex(
                               key: const Key("e99ab94e4a674717"),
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
                                       direction: "Vertical",
                                       mainAxisAlignment: "start",
                                       crossAxisAlignment: "center",
                                       columnGap: "4px",
                                       flexChildGrow: "0",
                                       flexChildShrink: "1",
                                       flexChildOrder: "0",
                                     ),
                                     grid: GridProp(
                                       hSpace: "4px",
                                     ),
                                   ),
                                 ),
                               ),
                               children: [
QFlex(
                                   key: const Key("e404aabe495c4f2b"),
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
                                         width: "24px",
                                         height: "24px",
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
                                       key: const Key("d431f22aa6e647c9"),
                                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/check.svg",
                                       fit: "contain",
                                       color: "#FFFFFFFF",
                                       aspectRatio: "14:14",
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
                                             width: "14px",
                                             height: "14px",
                                             minWidth: "14px",
                                             minHeight: "14px",
                                           ),
                                           textStyle: QTextStyle(
                                             color: "#FFFFFFFF",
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
QFlex(
                                   key: const Key("106de340a6c644a4"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "#FFDCE7E1",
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
                                         width: "2px",
                                         height: "22px",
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
                                   ],
                                 ),
                               ],
                             ),
QFlex(
                               key: const Key("d8d28a13b9934324"),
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
                                       crossAxisAlignment: "start",
                                       columnGap: "2px",
                                       flexChildSizingType: "grow",
                                       flexChildGrow: "1",
                                       flexChildShrink: "1",
                                       flexChildOrder: "0",
                                     ),
                                     grid: GridProp(
                                       hSpace: "2px",
                                     ),
                                   ),
                                 ),
                               ),
                               children: [
QParagraph(
                                   key: const Key("f82f6ed4f609426c"),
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
                                         fontSize: "h4",
                                         fontWeight: "500",
                                         color: "primaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.45px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Accepted",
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
                                   key: const Key("c74c2fad38ca4d1e"),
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
                                       content: "Ravi Kumar · 10:31 AM",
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
                           key: const Key("790f331ef81c4915"),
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
                                   crossAxisAlignment: "start",
                                   rowGap: "12px",
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                                 grid: GridProp(
                                   vSpace: "12px",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QFlex(
                               key: const Key("eafb49417e0b4cee"),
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
                                       direction: "Vertical",
                                       mainAxisAlignment: "start",
                                       crossAxisAlignment: "center",
                                       columnGap: "4px",
                                       flexChildGrow: "0",
                                       flexChildShrink: "1",
                                       flexChildOrder: "0",
                                     ),
                                     grid: GridProp(
                                       hSpace: "4px",
                                     ),
                                   ),
                                 ),
                               ),
                               children: [
QFlex(
                                   key: const Key("ac8e192292e04a40"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "#FFFFFFFF",
                                         backgroundType: "solid",
                                         boxfit: "cover",
                                         imageRepeat: "noRepeat",
                                       ),
                                       decoration: QDecoration(
                                         borderColorLeft: "#661D1B19",
                                         borderColorRight: "#661D1B19",
                                         borderColorTop: "#661D1B19",
                                         borderColorBottom: "#661D1B19",
                                         borderWidthLeft: "1.5px",
                                         borderWidthRight: "1.5px",
                                         borderWidthTop: "1.5px",
                                         borderWidthBottom: "1.5px",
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
                                         width: "24px",
                                         height: "24px",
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
                                   ],
                                 ),
                               ],
                             ),
QFlex(
                               key: const Key("d081144000104f5f"),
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
                                       crossAxisAlignment: "start",
                                       columnGap: "2px",
                                       flexChildSizingType: "grow",
                                       flexChildGrow: "1",
                                       flexChildShrink: "1",
                                       flexChildOrder: "0",
                                     ),
                                     grid: GridProp(
                                       hSpace: "2px",
                                     ),
                                   ),
                                 ),
                               ),
                               children: [
QParagraph(
                                   key: const Key("2532ee65ea794ae4"),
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
                                         fontSize: "h4",
                                         fontWeight: "500",
                                         color: "#661D1B19",
                                         fontFamily: "DM Sans",
                                         height: "1.45px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Completed",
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
                                   key: const Key("59274a4507f1470b"),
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
                                       content: "Mark it when you\'ve received it",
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
                       key: const Key("ee752f27b87740e7"),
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
                               rowGap: "12px",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                             grid: GridProp(
                               vSpace: "12px",
                             ),
                           ),
                         ),
                       ),
                       children: [
QFlex(
                           key: const Key("7a2152d23170451e"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "iconBG",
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
                                 width: "44px",
                                 height: "44px",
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
QParagraph(
                               key: const Key("6c1a16337dfa4f1d"),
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
                                     fontSize: "h4",
                                     fontWeight: "600",
                                     color: "secondaryColor",
                                     fontFamily: "DM Sans",
                                     height: "1.3px",
                                     textAlign: "center",
                                     backgroundType: "solid",
                                   ),
                                   content: "RK",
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
                           key: const Key("bc27650ddaf8411a"),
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
                                   crossAxisAlignment: "start",
                                   columnGap: "2px",
                                   flexChildSizingType: "grow",
                                   flexChildGrow: "1",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                                 grid: GridProp(
                                   hSpace: "2px",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QParagraph(
                               key: const Key("e45ccb124de54c44"),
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
                                     fontSize: "h4",
                                     fontWeight: "600",
                                     color: "#FF292F2B",
                                     fontFamily: "DM Sans",
                                     height: "1.45px",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "Ravi Kumar",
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
                               key: const Key("f7de33fa156a44b0"),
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
                                   content: "Housekeeping staff",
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
                       key: const Key("581f63db5f824c3d"),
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
                             height: "8px",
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
                       ],
                     ),
                     QContainer(
                       key: const Key("82dce2bf3fc24cd0"),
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
                         QWrapper(child: PrimaryButton(
                           key: const Key("82dce2bf3fc24cd0"),
                           primaryButtonName: context.watch<RequestDetailsBloc>().state.markBtn?.toString(),
                         )),
                       ],
                     ),
                     QContainer(
                       key: const Key("8383797534644ab6"),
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
                             width: "100vw",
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
                         QWrapper(child: OutlineButton(
                           key: const Key("8383797534644ab6"),
                           cancelRequest: context.watch<AppBloc>().state.cancelRequest?.toString(),
                         )),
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
