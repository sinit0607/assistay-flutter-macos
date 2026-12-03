import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/admin_settings_scene/admin_settings_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/logout/logout.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class AdminSettingsSceneDesktop extends StatelessWidget {

  const AdminSettingsSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AdminSettingsSceneBloc>(
      create: (context) => AdminSettingsSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<AdminSettingsSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.dialog:
switch (effect.componentId) {
case '01A18C3D6B7A79F5AD3122B58F2A8974': QDialog.show(context, Logout()); break;
default: break;
}
break;
default: break;
}
},
child: Material(
            color: Colors.transparent,
            child: QContainer(
       key: const Key("e569f423eb6f4ce4"),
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
               direction: "Vertical",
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
           key: const Key("aba11756ba7f41c2"),
           actions: QActions(
             onLoad: () {
        context.read<AdminSettingsSceneBloc>().add(AdminSettingsSceneTriggeraba11756ba7f41c2OnLoadEvent());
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
                 paddingLeft: "20px",
                 paddingRight: "20px",
                 paddingTop: "auto",
                 paddingBottom: "80px",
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
               key: const Key("2105c8429d2b4763"),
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
QParagraph(
                   key: const Key("a2144407e2d04278"),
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
                       content: "Settings",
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
                   key: const Key("9c3a20d69c804dee"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "iconBG",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderRadiusTopLeft: "18px",
                         borderRadiusTopRight: "18px",
                         borderRadiusBottomLeft: "18px",
                         borderRadiusBottomRight: "18px",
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
                         width: "auto",
                         height: "36px",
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
                           rowGap: "7px",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                         grid: GridProp(
                           vSpace: "7px",
                         ),
                       ),
                     ),
                   ),
                   children: [
                     QImage(
                       key: const Key("f013e2603522441e"),
                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/shield-outline.svg",
                       fit: "contain",
                       color: "#FF8923E4",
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
                             color: "#FF8923E4",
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
                     QBlocSelector<AppBloc, AppState, AppState>(
                       selector: (state) => state,
                       builder: (context, appState) => QParagraph(
                         key: const Key("cf37579d79f743dc"),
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
                               fontSize: "15px",
                               fontWeight: "600",
                               color: "primaryColor",
                               fontFamily: "DM Sans",
                               height: "1.3px",
                               textAlign: "left",
                               backgroundType: "solid",
                             ),
                             content: (ucWords(appState.loginData == null ? null : qTry(() => (appState.loginData as dynamic)?.user?.role)))?.toString() ?? "",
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
                     ),
                   ],
                 ),
               ],
             ),
QFlex(
               key: const Key("9329a23c11844559"),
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
                     paddingLeft: "12px",
                     paddingRight: "12px",
                     paddingTop: "12px",
                     paddingBottom: "12px",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "28px",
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
                   key: const Key("5574da4a395b4535"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "iconBG",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderRadiusTopLeft: "28px",
                         borderRadiusTopRight: "28px",
                         borderRadiusBottomLeft: "28px",
                         borderRadiusBottomRight: "28px",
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
                         width: "56px",
                         height: "56px",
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
                     QWrapper(
                       child: Builder(
                         builder: (context) {
                           return QParagraph(
                       key: const Key("c466ca9f66ec45eb"),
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
                                   fontSize: "18px",
                                   fontWeight: "700",
                                   color: "secondaryColor",
                                   fontFamily: "DM Sans",
                                   height: "1.3px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: "${toUpperCase(subString(context.watch<AppBloc>().state.loginData?.user?.name, 0, 1))}${((toUpperCase(subString(first(split(trim(replaceFirst(replaceFirst(context.watch<AppBloc>().state.loginData?.user?.name, " ", "("), " ", ")")), " ")), 0, 1))).toString() != (toUpperCase(subString(last(split(trim(replaceFirst(replaceFirst(context.watch<AppBloc>().state.loginData?.user?.name, " ", "("), " ", ")")), " ")), 0, 1))).toString()) ? toUpperCase(subString(last(split(trim(replaceFirst(replaceFirst(context.watch<AppBloc>().state.loginData?.user?.name, " ", "("), " ", ")")), " ")), 0, 1)) : ''}",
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
                           );
                         },
                       ),
                     ),
                   ],
                 ),
QFlex(
                   key: const Key("2338aaadd8a8496d"),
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
                     QBlocSelector<AppBloc, AppState, AppState>(
                       selector: (state) => state,
                       builder: (context, appState) => QParagraph(
                         key: const Key("9360378f653b4918"),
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
                               fontWeight: "700",
                               color: "primaryText",
                               fontFamily: "DM Sans",
                               height: "1.3px",
                               textAlign: "left",
                               backgroundType: "solid",
                             ),
                             content: (ucWords(appState.loginData == null ? null : qTry(() => (appState.loginData as dynamic)?.user?.name)))?.toString() ?? "",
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
                     ),
                     QWrapper(
                       child: Builder(
                         builder: (context) {
                           return QParagraph(
                       key: const Key("f2cd0183eebc436d"),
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
                                   fontSize: "h5",
                                   fontWeight: "400",
                                   color: "secondaryText",
                                   fontFamily: "DM Sans",
                                   height: "1.3px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: "${context.watch<AppBloc>().state.loginData?.user?.role}",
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
                           );
                         },
                       ),
                     ),
                   ],
                 ),
               ],
             ),
QParagraph(
               key: const Key("6eedab81343c40c3"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   spacing: QSpacing(
                     paddingLeft: "auto",
                     paddingRight: "auto",
                     paddingTop: "auto",
                     paddingBottom: "auto",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "30px",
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
                     letterSpacing: "1px",
                     height: "1.3px",
                     textAlign: "left",
                     backgroundType: "solid",
                   ),
                   content: "MANAGE",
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
               key: const Key("4ebcd4dcbef94117"),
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
                     marginTop: "14px",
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
                   key: const Key("335e7f5183c848eb"),
                   actions: QActions(
                     onClick: () {
        context.read<AdminSettingsSceneBloc>().add(AdminSettingsSceneTrigger335e7f5183c848ebOnClickEvent());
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
                       decoration: QDecoration(
                         borderColorBottom: "borderColor",
                         borderStyleBottom: "solid",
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
                       key: const Key("e35758cc73684fb9"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "iconBG",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "14px",
                             borderRadiusTopRight: "14px",
                             borderRadiusBottomLeft: "14px",
                             borderRadiusBottomRight: "14px",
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
                             width: "48px",
                             height: "48px",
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
                           key: const Key("1573874599fa42c2"),
                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/door1.svg",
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
                       key: const Key("ed04dc5a64524803"),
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
                           key: const Key("d7b784d757b64a4b"),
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
                                 height: "1.2px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "Rooms",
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QParagraph(
                           key: const Key("4d15b025ce664034"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     spacing: QSpacing(
                                       paddingLeft: "auto",
                                       paddingRight: "auto",
                                       paddingTop: "auto",
                                       paddingBottom: "auto",
                                       marginLeft: "auto",
                                       marginRight: "auto",
                                       marginTop: "3px",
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
                                       height: "1.2px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "${length(context.watch<AppBloc>().state.roomList)} Rooms",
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
                               );
                             },
                           ),
                         ),
                       ],
                     ),
                     QImage(
                       key: const Key("4f8530bf271d48be"),
                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-right.svg",
                       fit: "contain",
                       color: "#FF9AA39B",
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
                             color: "#FF9AA39B",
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
                 if ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ...[
QFlex(
                     key: const Key("3fd1fde17b7b4866"),
                     actions: QActions(
                       onClick: () {
        context.read<AdminSettingsSceneBloc>().add(AdminSettingsSceneTrigger3fd1fde17b7b4866OnClickEvent());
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
                         decoration: QDecoration(
                           borderColorTop: "borderColor",
                           borderColorBottom: "borderColor",
                           borderWidthTop: "1px",
                           borderStyleTop: "solid",
                         ),
                         spacing: QSpacing(
                           paddingLeft: "auto",
                           paddingRight: "auto",
                           paddingTop: "12px",
                           paddingBottom: "12px",
                           marginLeft: "auto",
                           marginRight: "auto",
                           marginTop: "12px",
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
                         key: const Key("b3b6d5080434497e"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "iconBG",
                               backgroundType: "solid",
                               boxfit: "cover",
                               imageRepeat: "noRepeat",
                             ),
                             decoration: QDecoration(
                               borderRadiusTopLeft: "14px",
                               borderRadiusTopRight: "14px",
                               borderRadiusBottomLeft: "14px",
                               borderRadiusBottomRight: "14px",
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
                               width: "48px",
                               height: "48px",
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
                             key: const Key("f4111a99bbef48eb"),
                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/grid1.svg",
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
                         key: const Key("6fc856056dd84059"),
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
                             key: const Key("4cb0690ecb13468a"),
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
                                   height: "1.2px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: "Services / Categories",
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
                           QWrapper(
                             child: Builder(
                               builder: (context) {
                                 return QParagraph(
                             key: const Key("146d23e70b3645a2"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       spacing: QSpacing(
                                         paddingLeft: "auto",
                                         paddingRight: "auto",
                                         paddingTop: "auto",
                                         paddingBottom: "auto",
                                         marginLeft: "auto",
                                         marginRight: "auto",
                                         marginTop: "3px",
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
                                         height: "1.2px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "${length(context.watch<AppBloc>().state.categoryList)} services",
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
                                 );
                               },
                             ),
                           ),
                         ],
                       ),
                       QImage(
                         key: const Key("597daf30d981468a"),
                         imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-right.svg",
                         fit: "contain",
                         color: "#FF9AA39B",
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
                               color: "#FF9AA39B",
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
                 ],
                 if ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ...[
QFlex(
                     key: const Key("3eb52be2d6774b6d"),
                     actions: QActions(
                       onClick: () {
        context.read<AdminSettingsSceneBloc>().add(AdminSettingsSceneTrigger3eb52be2d6774b6dOnClickEvent());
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
                         decoration: QDecoration(
                           borderColorTop: "borderColor",
                           borderColorBottom: "borderColor",
                           borderWidthTop: "1px",
                           borderStyleTop: "solid",
                         ),
                         spacing: QSpacing(
                           paddingLeft: "auto",
                           paddingRight: "auto",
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
                         key: const Key("94528de3ffc447f9"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "iconBG",
                               backgroundType: "solid",
                               boxfit: "cover",
                               imageRepeat: "noRepeat",
                             ),
                             decoration: QDecoration(
                               borderRadiusTopLeft: "14px",
                               borderRadiusTopRight: "14px",
                               borderRadiusBottomLeft: "14px",
                               borderRadiusBottomRight: "14px",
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
                               width: "48px",
                               height: "48px",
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
                             key: const Key("1f4cb6bf255444e3"),
                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/user5.svg",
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
                         key: const Key("a9a6ae8bc5064421"),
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
                             key: const Key("3da11aeaa5084268"),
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
                                   height: "1.2px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: "Users",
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
                           QWrapper(
                             child: Builder(
                               builder: (context) {
                                 return QParagraph(
                             key: const Key("6b60311b6c874b4b"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       spacing: QSpacing(
                                         paddingLeft: "auto",
                                         paddingRight: "auto",
                                         paddingTop: "auto",
                                         paddingBottom: "auto",
                                         marginLeft: "auto",
                                         marginRight: "auto",
                                         marginTop: "3px",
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
                                         height: "1.2px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "${length(context.watch<AppBloc>().state.userList)} users",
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
                                 );
                               },
                             ),
                           ),
                         ],
                       ),
                       QImage(
                         key: const Key("a7204d9e39084044"),
                         imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-right.svg",
                         fit: "contain",
                         color: "#FF9AA39B",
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
                               color: "#FF9AA39B",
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
                 ],
                 if ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ...[
QFlex(
                     key: const Key("931dcef8f27149b9"),
                     actions: QActions(
                       onClick: () {
        context.read<AdminSettingsSceneBloc>().add(AdminSettingsSceneTrigger931dcef8f27149b9OnClickEvent());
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
                         decoration: QDecoration(
                           borderColorTop: "borderColor",
                           borderWidthTop: "1px",
                         ),
                         spacing: QSpacing(
                           paddingLeft: "auto",
                           paddingRight: "auto",
                           paddingTop: "12px",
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
                         key: const Key("948071bd54304a7a"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "iconBG",
                               backgroundType: "solid",
                               boxfit: "cover",
                               imageRepeat: "noRepeat",
                             ),
                             decoration: QDecoration(
                               borderRadiusTopLeft: "14px",
                               borderRadiusTopRight: "14px",
                               borderRadiusBottomLeft: "14px",
                               borderRadiusBottomRight: "14px",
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
                               width: "48px",
                               height: "48px",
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
                             key: const Key("34804db5318e4b9d"),
                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/staff.svg",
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
                         key: const Key("fe996e94de064795"),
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
                             key: const Key("5fa07d60a6f746f6"),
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
                                   height: "1.2px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: "Staff",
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
                           QWrapper(
                             child: Builder(
                               builder: (context) {
                                 return QParagraph(
                             key: const Key("d81edb126b6c403b"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       spacing: QSpacing(
                                         paddingLeft: "auto",
                                         paddingRight: "auto",
                                         paddingTop: "auto",
                                         paddingBottom: "auto",
                                         marginLeft: "auto",
                                         marginRight: "auto",
                                         marginTop: "3px",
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
                                         height: "1.2px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "${length(context.watch<AppBloc>().state.staffListData)} staff",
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
                                 );
                               },
                             ),
                           ),
                         ],
                       ),
                       QImage(
                         key: const Key("4a2eb8ab3a95429d"),
                         imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-right.svg",
                         fit: "contain",
                         color: "#FF9AA39B",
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
                               color: "#FF9AA39B",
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
                 ],
               ],
             ),
QParagraph(
               key: const Key("4b1bee4b17414434"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   spacing: QSpacing(
                     paddingLeft: "auto",
                     paddingRight: "auto",
                     paddingTop: "auto",
                     paddingBottom: "auto",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "30px",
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
                     letterSpacing: "1px",
                     height: "1.3px",
                     textAlign: "left",
                     backgroundType: "solid",
                   ),
                   content: "ACCOUNT",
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
               key: const Key("5cd558fbe19c4e2f"),
               actions: QActions(
                 onClick: () {
        context.read<AdminSettingsSceneBloc>().add(AdminSettingsSceneTrigger5cd558fbe19c4e2fOnClickEvent());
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
                     marginTop: "14px",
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
                   key: const Key("4fa08ac6df434a83"),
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
                       key: const Key("47f3fba00dfe4cfb"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "iconBG",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "14px",
                             borderRadiusTopRight: "14px",
                             borderRadiusBottomLeft: "14px",
                             borderRadiusBottomRight: "14px",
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
                             width: "48px",
                             height: "48px",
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
                           key: const Key("d367838f4c0e40cd"),
                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/logout.svg",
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
                       key: const Key("290a2d2a070f4dff"),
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
                           key: const Key("bb1509cc4214420c"),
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
                                 height: "1.2px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "Log out",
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QParagraph(
                           key: const Key("f6de1364c1f749ce"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     spacing: QSpacing(
                                       paddingLeft: "auto",
                                       paddingRight: "auto",
                                       paddingTop: "auto",
                                       paddingBottom: "auto",
                                       marginLeft: "auto",
                                       marginRight: "auto",
                                       marginTop: "3px",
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
                                       height: "1.2px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "Signed in as ${context.watch<AppBloc>().state.loginData?.user?.role}",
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
                               );
                             },
                           ),
                         ),
                       ],
                     ),
                     QImage(
                       key: const Key("18d0509caf40441c"),
                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-right.svg",
                       fit: "contain",
                       color: "#FF9AA39B",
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
                             color: "#FF9AA39B",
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
