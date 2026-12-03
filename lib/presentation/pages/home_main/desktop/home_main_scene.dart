import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/home_main_scene/home_main_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/home_main/home_main_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_category_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_my_request_list.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/switch_room/switch_room.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class HomeMainSceneDesktop extends StatelessWidget {

  const HomeMainSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<HomeMainSceneBloc>(
      create: (context) => HomeMainSceneBloc(pageBloc: context.read<HomeMainBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<HomeMainBloc>.value(
      value: context.read<HomeMainSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<HomeMainSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.toast:
switch (effect.componentId) {
case '01A187BA0501768FB4F22B7010E83351': QToast.show(context, Toast(), duration: const Duration(milliseconds: 3000), stacking: 'stack', maxVisible: 3, type: qToastTypeFromName('success')); break;
default: break;
}
break;
case UiEffectKind.dialog:
switch (effect.componentId) {
case '01A1813CFBB57BA484200BC3F3BE03D7': QDialog.show(context, SwitchRoom(), alignment: Alignment.bottomCenter); break;
default: break;
}
break;
default: break;
}
},
child: Material(
            color: Colors.transparent,
            child: QContainer(
       key: const Key("c945742d6dcc448c"),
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
           key: const Key("2f44df944d2f4607"),
           actions: QActions(
             onLoad: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTrigger2f44df944d2f4607OnLoadEvent());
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
               key: const Key("b9573af8ad664575"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#FFFFFFFF",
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
                   key: const Key("281fd385234f43c0"),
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
                       key: const Key("a2dfc9b7b379437a"),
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
                             fontWeight: "400",
                             color: "secondaryText",
                             fontFamily: "DM Sans",
                             height: "1.45px",
                             textAlign: "left",
                             backgroundType: "solid",
                           ),
                           content: "Welcome back,",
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
                         key: const Key("d437b399ee0e4455"),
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
                               fontSize: "h2",
                               fontWeight: "600",
                               color: "secondaryColor",
                               fontFamily: "DM Sans",
                               height: "1.25px",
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
                   ],
                 ),
QFlex(
                   key: const Key("de34e4fbc3064780"),
                   actions: QActions(
                     onClick: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTriggerde34e4fbc3064780OnClickEvent());
      },
                     onLoad: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTriggerde34e4fbc3064780OnLoadEvent());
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
                       position: QPosition(
                         positionType: "relative",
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
                       key: const Key("50179988ece845ae"),
                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/bell-outline.svg",
                       fit: "contain",
                       color: "#FF292F2B",
                       aspectRatio: "20:20",
                       actions: QActions(
                         onClick: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTrigger50179988ece845aeOnClickEvent());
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
                     if ((context.watch<HomeMainBloc>().state.unreadNoti).toString() != (0).toString()) ...[
QFlex(
                         key: const Key("ead9d3c0ba214f22"),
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
                               width: "12px",
                               height: "12px",
                             ),
                             position: QPosition(
                               positionType: "absolute",
                               positionAlignment: "topRight",
                               top: "9px",
                               right: "6px",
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
                           QBlocSelector<HomeMainBloc, HomeMainState, HomeMainState>(
                             bloc: context.read<HomeMainSceneBloc>().pageBloc,
                             selector: (state) => state,
                             builder: (context, pageState) => QText(
                               key: const Key("02120ff3168e4470"),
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
                                     fontWeight: "400",
                                     color: "#FFFFFFFF",
                                     fontFamily: "DM Sans",
                                     height: "1px",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: pageState.unreadNoti?.toString() ?? "",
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
                   ],
                 ),
               ],
             ),
QFlex(
               key: const Key("a40c163e7b82436d"),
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
                     paddingTop: "90px",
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
QFlex(
                   key: const Key("8807f274b7784610"),
                   actions: QActions(
                     onClick: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTrigger8807f274b7784610OnClickEvent());
      },
                   ),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "secondaryColor",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderRadiusTopLeft: "16px",
                         borderRadiusTopRight: "16px",
                         borderRadiusBottomLeft: "16px",
                         borderRadiusBottomRight: "16px",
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
                       key: const Key("3e22caad221248c4"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "neutralColor",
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
                           key: const Key("24920881aa0b4d2f"),
                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/bed-room.svg",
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
                       key: const Key("fe24bb3ab4f740c2"),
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
                             width: "70%",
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
                           key: const Key("c3c4a3115e614203"),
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
                                 fontSize: "p",
                                 fontWeight: "700",
                                 color: "neutralColor",
                                 fontFamily: "DM Sans",
                                 letterSpacing: "0.88px",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "CURRENT ROOM",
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
                           key: const Key("947aee85f5ce42f4"),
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
                                       color: "neutralColor",
                                       fontFamily: "DM Sans",
                                       height: "1.45px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "Room ${context.watch<AppBloc>().state.selectedRoom?.code} · ${context.watch<AppBloc>().state.selectedRoom?.name}",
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
                       key: const Key("59d3d403ad1c4d14"),
                       imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-down.svg",
                       fit: "contain",
                       color: "#FFFFFFFF",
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
QParagraph(
                   key: const Key("2744bb31cdd5400b"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       spacing: QSpacing(
                         paddingLeft: "auto",
                         paddingRight: "auto",
                         paddingTop: "auto",
                         paddingBottom: "auto",
                         marginLeft: "auto",
                         marginRight: "auto",
                         marginTop: "12px",
                         marginBottom: "auto",
                       ),
                       dimension: QDimension(
                         width: "auto",
                         height: "auto",
                       ),
                       textStyle: QTextStyle(
                         fontSize: "h3",
                         fontWeight: "600",
                         color: "secondaryColor",
                         fontFamily: "DM Sans",
                         height: "1.3px",
                         textAlign: "left",
                         backgroundType: "solid",
                       ),
                       content: "Request a service",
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
                   key: const Key("875c30964ed3455c"),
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
                       key: const Key("d789eccc114f451e"),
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
QContainer(
                           key: const Key("61ffc6ce638e4129"),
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
                             QBlocSelector<AppBloc, AppState, List<AppCategoryList>>(
                               selector: (state) => state.categoryList,
                               builder: (context, value) {
                                 return QRepeater(
                               key: const Key("9537021238c64a37"),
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
                                         displayType: "flex",
                                         visibility: true,
                                         flex: FlexProp(
                                           direction: "vertical",
                                           mainAxisAlignment: "start",
                                           crossAxisAlignment: "start",
                                           columnGap: "10px",
                                           rowGap: "10px",
                                           flexWrap: "Wrap Down",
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
                                   repeaterId: "9537021238c64a37",
                                   itemCount: value.length,
                                   itemBuilder: (context, index) {
                                     final item = value[index];
                                     final item9537021238c64a37 = item;
                                     final index9537021238c64a37 = index;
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
                                           key: const Key("bdaa8633a11a4a52"),
                                           actions: QActions(
                                             onClick: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTriggerbdaa8633a11a4a52OnClickEvent(item: item9537021238c64a37));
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
                                                 width: "31%",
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
QFlex(
                                               key: const Key("096eb3fb874f4ac4"),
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
                                                     borderRadiusTopLeft: "16px",
                                                     borderRadiusTopRight: "16px",
                                                     borderRadiusBottomLeft: "16px",
                                                     borderRadiusBottomRight: "16px",
                                                     shadowColor: "#0F292F2B",
                                                     shadowBlurRadius: "12px",
                                                     shadowSpreadRadius: "0px",
                                                     shadowOffsetX: "0px",
                                                     shadowOffsetY: "2px",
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
                                                     height: "92px",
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
                                                       columnGap: "8px",
                                                       flexChildSizingType: "grow",
                                                       flexChildGrow: "1",
                                                       flexChildShrink: "1",
                                                       flexChildOrder: "0",
                                                     ),
                                                     grid: GridProp(
                                                       hSpace: "8px",
                                                     ),
                                                   ),
                                                 ),
                                                 active: QPseudoStateStyle(
                                                   background: QBackground(
                                                     bgColor: "#0D8923E4",
                                                     backgroundType: "solid",
                                                     boxfit: "cover",
                                                     imageRepeat: "noRepeat",
                                                   ),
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
                                                     borderRadiusTopLeft: "16px",
                                                     borderRadiusTopRight: "16px",
                                                     borderRadiusBottomLeft: "16px",
                                                     borderRadiusBottomRight: "16px",
                                                     shadowColor: "#0F292F2B",
                                                     shadowBlurRadius: "12px",
                                                     shadowSpreadRadius: "0px",
                                                     shadowOffsetX: "0px",
                                                     shadowOffsetY: "2px",
                                                   ),
                                                 ),
                                               ),
                                               children: [
QFlex(
                                                   key: const Key("1ad614b049ba46a2"),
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
                                                     QWrapper(
                                                       child: Builder(
                                                         builder: (context) {
                                                           return QImage(
                                                       key: const Key("f111a62396004700"),
                                                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/${item9537021238c64a37?.icon}.svg",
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
                                                           );
                                                         },
                                                       ),
                                                     ),
                                                   ],
                                                 ),
QParagraph(
                                                   key: const Key("cf092ad97dfd4106"),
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
                                                         fontWeight: "600",
                                                         color: "primaryText",
                                                         fontFamily: "DM Sans",
                                                         height: "1.3px",
                                                         textAlign: "center",
                                                         backgroundType: "solid",
                                                       ),
                                                       content: item9537021238c64a37?.name?.toString() ?? "",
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
QFlex(
                   key: const Key("49c7c980aed740ef"),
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
                       key: const Key("bf05e0a6c1624b5c"),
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
                           key: const Key("580f610975da4080"),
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
                                 color: "secondaryColor",
                                 fontFamily: "DM Sans",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "Pending requests",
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
                         if (qIsSet(context.watch<AppBloc>().state.myRequestList)) ...[
QFlex(
                             key: const Key("e5adba52636c47c2"),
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
                                   width: "20px",
                                   height: "20px",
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
                               QBlocSelector<AppBloc, AppState, AppState>(
                                 selector: (state) => state,
                                 builder: (context, appState) => QParagraph(
                                   key: const Key("475bb3748ada462e"),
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
                                         fontSize: "p",
                                         fontWeight: "700",
                                         color: "neutralColor",
                                         fontFamily: "DM Sans",
                                         height: "1.3px",
                                         textAlign: "center",
                                         backgroundType: "solid",
                                       ),
                                       content: (length(appState.myRequestList))?.toString() ?? "",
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
                       ],
                     ),
                     if (qIsSet(context.watch<AppBloc>().state.myRequestList)) ...[
QParagraph(
                         key: const Key("de203a50b334402b"),
                         actions: QActions(
                           onClick: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTriggerde203a50b334402bOnClickEvent());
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
                               fontSize: "h6",
                               fontWeight: "600",
                               color: "primaryColor",
                               fontFamily: "DM Sans",
                               height: "1.3px",
                               textAlign: "left",
                               backgroundType: "solid",
                             ),
                             content: "View all",
                             cursor: "Click",
                             layout: QLayout(
                               displayType: "block",
                               visibility: true,
                               cursor: "Click",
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
                   ],
                 ),
                 if (qIsSet(context.watch<AppBloc>().state.myRequestList)) ...[
QFlex(
                     key: const Key("c49313e549514884"),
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
                             mainAxisAlignment: "center",
                             crossAxisAlignment: "center",
                             columnGap: "12px",
                             rowGap: "12px",
                             flexChildGrow: "0",
                             flexChildShrink: "1",
                             flexChildOrder: "0",
                           ),
                           grid: GridProp(
                             hSpace: "12px",
                             vSpace: "12px",
                           ),
                         ),
                       ),
                     ),
                     children: [
                       QBlocSelector<AppBloc, AppState, List<AppMyRequestList>>(
                         selector: (state) => state.myRequestList,
                         builder: (context, value) {
                           return QRepeater(
                         key: const Key("783597b228154f71"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 spacing: QSpacing(
                                   paddingLeft: "auto",
                                   paddingRight: "auto",
                                   paddingTop: "auto",
                                   paddingBottom: "70px",
                                   marginLeft: "auto",
                                   marginRight: "auto",
                                   marginTop: "auto",
                                   marginBottom: "auto",
                                 ),
                                 dimension: QDimension(
                                   width: "100%",
                                   height: "42vh",
                                   maxWidth: "auto",
                                   overflowType: "scroll",
                                   scrollType: "overflow-y",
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
                             repeaterId: "783597b228154f71",
                             itemCount: value.length,
                             itemBuilder: (context, index) {
                               final item = value[index];
                               final item783597b228154f71 = item;
                               final index783597b228154f71 = index;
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
                                     key: const Key("071502221a274e71"),
                                     actions: QActions(
                                       onClick: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTrigger071502221a274e71OnClickEvent(item: item783597b228154f71));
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
QFlex(
                                         key: const Key("bb19ffb1d5684b2b"),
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
                                               borderRadiusTopLeft: "16px",
                                               borderRadiusTopRight: "16px",
                                               borderRadiusBottomLeft: "16px",
                                               borderRadiusBottomRight: "16px",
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
                                                 mainAxisAlignment: "spaceBetween",
                                                 crossAxisAlignment: "center",
                                                 flexChildGrow: "0",
                                                 flexChildShrink: "1",
                                                 flexChildOrder: "0",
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
                                               borderRadiusTopLeft: "16px",
                                               borderRadiusTopRight: "16px",
                                               borderRadiusBottomLeft: "16px",
                                               borderRadiusBottomRight: "16px",
                                             ),
                                           ),
                                         ),
                                         children: [
QFlex(
                                             key: const Key("a4604109d7e14281"),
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
                                               QWrapper(
                                                 child: Builder(
                                                   builder: (context) {
                                                     return QImage(
                                                 key: const Key("875990c3f83b4bd0"),
                                                       imageUrl: "https://kuick-image-cdn.redoq.host/abode/${item783597b228154f71?.category_icon}.svg",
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
                                                     );
                                                   },
                                                 ),
                                               ),
                                             ],
                                           ),
QFlex(
                                             key: const Key("3e6444b466f54322"),
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 background: QBackground(
                                                   bgColor: "#00000000",
                                                   backgroundType: "solid",
                                                   boxfit: "cover",
                                                   imageRepeat: "noRepeat",
                                                 ),
                                                 spacing: QSpacing(
                                                   paddingLeft: "12px",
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
                                               QWrapper(
                                                 child: Builder(
                                                   builder: (context) {
                                                     return QParagraph(
                                                 key: const Key("dad56d7aca804615"),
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
                                                             color: "primaryText",
                                                             fontFamily: "DM Sans",
                                                             height: "1.45px",
                                                             textAlign: "left",
                                                             softWrap: "true",
                                                             backgroundType: "solid",
                                                           ),
                                                           content: "${item783597b228154f71?.category} ·  Room ${((item783597b228154f71?.room).toString() == ('Master Bedroom').toString()) ? 'MB' : ''}",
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
                                               QWrapper(
                                                 child: Builder(
                                                   builder: (context) {
                                                     return QParagraph(
                                                 key: const Key("4639632260274c8c"),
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
                                                             softWrap: "true",
                                                             backgroundType: "solid",
                                                           ),
                                                           content: "Req ID ${item783597b228154f71?.id} | Req On  ${forMatDate(string_to_date(item783597b228154f71?.created_at), "dd-mm-yy")}",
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
                                           QContainer(
                                             key: const Key("143c162728a84071"),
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
                                               QWrapper(child: PillsButton(
                                                 key: const Key("143c162728a84071"),
                                                 pillsButton: item783597b228154f71?.status?.toString(),
                                               )),
                                             ],
                                           ),
QContainer(
                                             key: const Key("4be405f718d2478e"),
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
QFlex(
                                                 key: const Key("c9dc1a5f41f44416"),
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
                 ] else if ((context.watch<HomeMainBloc>().state.homeReqLoading).toString() == (true).toString()) ...[
QFlex(
                     key: const Key("45938f8c717044f4"),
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
QContainer(
                         key: const Key("45c00e79312d49d8"),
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
                             key: const Key("52a30d5c3b5144eb"),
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
                                 key: const Key("da5cc5b3c4eb4508"),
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
                                     key: const Key("421cd393ffdc42fc"),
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
                                         key: const Key("eb03056003dc4189"),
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
                                     key: const Key("a9b6518a73b248d8"),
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
                                         key: const Key("77ccf7d4c9364b99"),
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
                                             key: const Key("e4e88dd36ea14831"),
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
                                         key: const Key("53b46dfcfe614d45"),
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
                                             key: const Key("efc3d330cefc407e"),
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
                                 key: const Key("84832a8971664d57"),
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
                                     key: const Key("2aa7229fb7ab40ba"),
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
                                         key: const Key("ee853aab71774c7e"),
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
                                     key: const Key("4cf2ac931855423d"),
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
                                         key: const Key("1922d00c83f14b1d"),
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
                                             key: const Key("1be41cddd45f4bf7"),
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
                                         key: const Key("133411b083df4553"),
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
                                             key: const Key("767836629eed43f7"),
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
                                 key: const Key("2ca3b3d6223f40ba"),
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
                                     key: const Key("57cb454f2a4c409e"),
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
                                         key: const Key("18f93e2d79e64083"),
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
                                     key: const Key("c051223ea31b40df"),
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
                                         key: const Key("98f93106b1d04968"),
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
                                             key: const Key("91675d6be5694a79"),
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
                                         key: const Key("9a46b19aec93443b"),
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
                                             key: const Key("1989c23c032a4f80"),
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
                                 key: const Key("7af6e9f4101b4d8d"),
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
                                     key: const Key("af4ab3a6e58f450a"),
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
                                         key: const Key("f51e60b090a24947"),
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
                                     key: const Key("9128920ab3bd4fe2"),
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
                                         key: const Key("5f8b36cee6324c80"),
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
                                             key: const Key("61ed25f6f8d54bdc"),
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
                                         key: const Key("a9c47ba8fffe4235"),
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
                                             key: const Key("d646ecc019904f08"),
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
                   ),
                 ] else ...[
QContainer(
                     key: const Key("feac83d305f5465e"),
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
QFlex(
                         key: const Key("790095c59fda46bb"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "backgroundColor",
                               backgroundType: "solid",
                               boxfit: "cover",
                               imageRepeat: "noRepeat",
                             ),
                             decoration: QDecoration(
                               borderColorLeft: "#FFE8E3D9",
                               borderColorRight: "#FFE8E3D9",
                               borderColorTop: "#FFE8E3D9",
                               borderColorBottom: "#FFE8E3D9",
                               borderWidthLeft: "1px",
                               borderWidthRight: "1px",
                               borderWidthTop: "1px",
                               borderWidthBottom: "1px",
                               borderStyleLeft: "dashed",
                               borderStyleRight: "dashed",
                               borderStyleTop: "dashed",
                               borderStyleBottom: "dashed",
                               borderRadiusTopLeft: "12px",
                               borderRadiusTopRight: "12px",
                               borderRadiusBottomLeft: "12px",
                               borderRadiusBottomRight: "12px",
                             ),
                             spacing: QSpacing(
                               paddingLeft: "20px",
                               paddingRight: "20px",
                               paddingTop: "24px",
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
                                 crossAxisAlignment: "center",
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
                             key: const Key("77c2e13a045949ba"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "#1A8923E4",
                                   backgroundType: "solid",
                                   boxfit: "cover",
                                   imageRepeat: "noRepeat",
                                 ),
                                 decoration: QDecoration(
                                   borderColorLeft: "primaryColor",
                                   borderColorRight: "primaryColor",
                                   borderColorTop: "primaryColor",
                                   borderColorBottom: "primaryColor",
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
                                   width: "64px",
                                   height: "64px",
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
                                 key: const Key("82f348b6e9bb45f0"),
                                 imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/check.svg",
                                 fit: "contain",
                                 color: "#FF8923E4",
                                 aspectRatio: "24:24",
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
                                       width: "24px",
                                       height: "24px",
                                       minWidth: "24.00px",
                                       minHeight: "24.00px",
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
                             ],
                           ),
QFlex(
                             key: const Key("fba3876cb844483e"),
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
                                   height: "4px",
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
QParagraph(
                             key: const Key("162ee6d7949f4941"),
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
                                   textAlign: "center",
                                   backgroundType: "solid",
                                 ),
                                 content: "No pending requests",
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
                             key: const Key("1283da382c524ea7"),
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
                                   width: "260px",
                                   height: "auto",
                                 ),
                                 textStyle: QTextStyle(
                                   fontSize: "h5",
                                   fontWeight: "400",
                                   color: "secondaryText",
                                   fontFamily: "DM Sans",
                                   height: "1.45px",
                                   textAlign: "center",
                                   backgroundType: "solid",
                                 ),
                                 content: "Everything\'s taken care of. Tap a service above whenever you need something.",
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
QButton(
                             key: const Key("5b3db2cbfb8b4926"),
                             actions: QActions(
                               onClick: () {
        context.read<HomeMainSceneBloc>().add(HomeMainSceneTrigger5b3db2cbfb8b4926OnClickEvent());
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
                                   borderRadiusTopLeft: "16px",
                                   borderRadiusTopRight: "16px",
                                   borderRadiusBottomLeft: "16px",
                                   borderRadiusBottomRight: "16px",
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
                                   width: "220px",
                                   height: "44px",
                                   minHeight: "auto",
                                 ),
                                 textStyle: QTextStyle(
                                   fontSize: "15px",
                                   fontWeight: "600",
                                   color: "primaryColor",
                                   fontFamily: "DM Sans",
                                   backgroundType: "solid",
                                 ),
                                 content: "View past requests",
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
               ],
             ),
           ],
         ),
       ],
     )
          ),
),
    );
        }
      ),
    );
  }
}
