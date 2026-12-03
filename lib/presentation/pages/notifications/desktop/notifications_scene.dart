import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/notifications_scene/notifications_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_notication_data.dart';
import 'package:kuick_studio_export_flutter/state/pages/notifications/notifications_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class NotificationsSceneDesktop extends StatelessWidget {

  const NotificationsSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NotificationsSceneBloc>(
      create: (context) => NotificationsSceneBloc(pageBloc: context.read<NotificationsBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<NotificationsBloc>.value(
      value: context.read<NotificationsSceneBloc>().pageBloc,
      child: Material(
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
           key: const Key("7909ecbeeb794553"),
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
               key: const Key("d7be1f03bd0c40b2"),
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
                   key: const Key("450ade7e709744c9"),
                   actions: QActions(
                     onLoad: () {
        context.read<NotificationsSceneBloc>().add(NotificationsSceneTrigger450ade7e709744c9OnLoadEvent());
      },
                   ),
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
                       key: const Key("91096014de5d463a"),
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
                           key: const Key("81415e373f15490f"),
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
                               key: const Key("af38d47d4bc54dfb"),
                               actions: QActions(
                                 onClick: () {
        context.read<NotificationsSceneBloc>().add(NotificationsSceneTriggeraf38d47d4bc54dfbOnClickEvent());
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
                                   key: const Key("cb9c0e71fdd34433"),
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
                               key: const Key("7e5a4c0dcbfd48f5"),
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
                                   content: "Notifications ",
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
                       key: const Key("3c658814e55f4165"),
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
                               crossAxisAlignment: "stretch",
                               columnGap: "8px",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                             grid: GridProp(
                               hSpace: "8px",
                             ),
                           ),
                         ),
                       ),
                       children: [
QFlex(
                           key: const Key("9ebd1dbb07014bee"),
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
QParagraph(
                               key: const Key("566f06c8d0614103"),
                               actions: QActions(
                                 onLoad: () {
        context.read<NotificationsSceneBloc>().add(NotificationsSceneTrigger566f06c8d0614103OnLoadEvent());
      },
                               ),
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
                                   content: "All",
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
                           key: const Key("223fb8d195004196"),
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
                             QBlocSelector<AppBloc, AppState, List<AppNoticationData>>(
                               selector: (state) => state.noticationData,
                               builder: (context, value) {
                                 return QRepeater(
                               key: const Key("a25775bacc404f5b"),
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
                                         maxHeight: "80vh",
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
                                     ),
                                   ),
                                   repeaterId: "a25775bacc404f5b",
                                   itemCount: value.length,
                                   itemBuilder: (context, index) {
                                     final item = value[index];
                                     final itema25775bacc404f5b = item;
                                     final indexa25775bacc404f5b = index;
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
                                           key: const Key("be8fb0a5c1d04f27"),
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
                                               key: const Key("8f77e050923f4102"),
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
                                                       crossAxisAlignment: "start",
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
                                                 ),
                                               ),
                                               children: [
QFlex(
                                                   key: const Key("1cbbbf2493f34f1d"),
                                                   pseudoState: QPseudoState(
                                                     normal: QPseudoStateStyle(
                                                       spacing: QSpacing(
                                                         paddingLeft: "auto",
                                                         paddingRight: "auto",
                                                         paddingTop: "4px",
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
                                                         positionType: "static",
                                                         positionAlignment: "topLeft",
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
QFlex(
                                                       key: const Key("43f4d7ace4224f6d"),
                                                       pseudoState: QPseudoState(
                                                         normal: QPseudoStateStyle(
                                                           background: QBackground(
                                                             bgColor: "${((itema25775bacc404f5b?.kind).toString() == ('request_completed').toString()) ? '#00C855' : ((itema25775bacc404f5b?.kind).toString() == ('request_accepted').toString()) ? '#006FC8' : '#FF8D00'}",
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
                                                             width: "10px",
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
                                                               columnGap: "4px",
                                                               rowGap: "4px",
                                                               flexChildGrow: "0",
                                                               flexChildShrink: "1",
                                                               flexChildOrder: "0",
                                                             ),
                                                             grid: GridProp(
                                                               hSpace: "4px",
                                                               vSpace: "4px",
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
                                                       ],
                                                     ),
                                                   ],
                                                 ),
QFlex(
                                                   key: const Key("a397f91f8a4147a3"),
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
                                                         width: "80%",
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
                                                           mainAxisAlignment: "center",
                                                           crossAxisAlignment: "start",
                                                           columnGap: "5px",
                                                           rowGap: "5px",
                                                           flexChildSizingType: "grow",
                                                           flexChildGrow: "1",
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
QFlex(
                                                       key: const Key("56f4910b74be4e20"),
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
                                                         ),
                                                       ),
                                                       children: [
QParagraph(
                                                           key: const Key("6f66c3d3ac2c431b"),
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
                                                               content: itema25775bacc404f5b?.title?.toString() ?? "",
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
                                                       key: const Key("69c5aa6091d840ac"),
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
                                                               flexWrapTitle: "Left To Right",
                                                               flexChildGrow: "0",
                                                               flexChildShrink: "1",
                                                               flexChildOrder: "0",
                                                             ),
                                                             grid: GridProp(
                                                               hSpace: "10px",
                                                               vSpace: "10px",
                                                             ),
                                                           ),
                                                         ),
                                                       ),
                                                       children: [
QParagraph(
                                                           key: const Key("ae276474e012458e"),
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
                                                               content: itema25775bacc404f5b?.body?.toString() ?? "",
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
                                                           key: const Key("b90f5666fe114824"),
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
                                                               content: "|",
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
                                                           key: const Key("703f64ad72374c9d"),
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
                                                               content: itema25775bacc404f5b?.created_at?.toString() ?? "",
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
                                         ),
                                       ],
                                     );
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
             ),
           ],
         ),
       ],
     )
          ),
    );
        }
      ),
    );
  }
}
