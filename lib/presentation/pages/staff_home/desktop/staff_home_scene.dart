import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home_scene/staff_home_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home/staff_home_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_staff_accepted_req_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_staff_completed_list.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_staff_home_req_list.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home/models/staff_home_user_category.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/logout_staff/logout_staff.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class StaffHomeSceneDesktop extends StatelessWidget {

  const StaffHomeSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffHomeSceneBloc>(
      create: (context) => StaffHomeSceneBloc(pageBloc: context.read<StaffHomeBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<StaffHomeBloc>.value(
      value: context.read<StaffHomeSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<StaffHomeSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.dialog:
switch (effect.componentId) {
case '01A19B270F467E28BF070196B6FFA607': QDialog.show(context, LogoutStaff()); break;
default: break;
}
break;
default: break;
}
},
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
           key: const Key("a47647b08c984601"),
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
QFlex(
               key: const Key("ff8889843bb74b9b"),
               actions: QActions(
                 onLoad: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTriggerff8889843bb74b9bOnLoadEvent());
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
                   spacing: QSpacing(
                     paddingLeft: "20px",
                     paddingRight: "20px",
                     paddingTop: "10px",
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
                   key: const Key("061da6e5b39f45c5"),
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
                       key: const Key("aec307e659d74d1c"),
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
                             color: "secondaryText",
                             fontFamily: "DM Sans",
                             height: "1.3px",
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
                         key: const Key("35c666bca69f44e2"),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             spacing: QSpacing(
                               paddingLeft: "auto",
                               paddingRight: "auto",
                               paddingTop: "auto",
                               paddingBottom: "auto",
                               marginLeft: "auto",
                               marginRight: "auto",
                               marginTop: "2px",
                               marginBottom: "auto",
                             ),
                             dimension: QDimension(
                               width: "100%",
                               height: "auto",
                             ),
                             textStyle: QTextStyle(
                               fontSize: "h2",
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
                   ],
                 ),
QFlex(
                   key: const Key("43e61abce32e48ac"),
                   actions: QActions(
                     onLoad: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger43e61abce32e48acOnLoadEvent());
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
                         width: "30%",
                         height: "auto",
                       ),
                       textStyle: QTextStyle(
                       ),
                       layout: QLayout(
                         displayType: "flex",
                         visibility: true,
                         flex: FlexProp(
                           direction: "Horizontal",
                           mainAxisAlignment: "end",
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
                       key: const Key("132b654773be41bf"),
                       actions: QActions(
                         onClick: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger132b654773be41bfOnClickEvent());
      },
                         onLoad: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger132b654773be41bfOnLoadEvent());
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
                             borderRadiusTopLeft: "24px",
                             borderRadiusTopRight: "24px",
                             borderRadiusBottomLeft: "24px",
                             borderRadiusBottomRight: "24px",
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
                           key: const Key("d12fa5797b1b4b9a"),
                           imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/bell-outline.svg",
                           fit: "contain",
                           color: "#FF1D1B19",
                           aspectRatio: "22:22",
                           actions: QActions(
                             onClick: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTriggerd12fa5797b1b4b9aOnClickEvent());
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
                                 width: "22px",
                                 height: "22px",
                                 minWidth: "22px",
                                 minHeight: "22px",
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
QFlex(
                           key: const Key("21c7f763b87a42c7"),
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
                                 positionType: "absolute",
                                 positionAlignment: "topRight",
                                 top: "9px",
                                 right: "6px",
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
                             if ((context.watch<StaffHomeBloc>().state.notiReadCount).toString() != (0).toString()) ...[
QFlex(
                                 key: const Key("3a61b501632d404e"),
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
                                       positionType: "static",
                                       positionAlignment: "topRight",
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
                                   QBlocSelector<StaffHomeBloc, StaffHomeState, StaffHomeState>(
                                     bloc: context.read<StaffHomeSceneBloc>().pageBloc,
                                     selector: (state) => state,
                                     builder: (context, pageState) => QText(
                                       key: const Key("e67777d528ea4b54"),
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
                                           content: pageState.notiReadCount?.toString() ?? "",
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
                       key: const Key("0bf2acce026844af"),
                       actions: QActions(
                         onClick: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger0bf2acce026844afOnClickEvent());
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
                             borderRadiusTopLeft: "24px",
                             borderRadiusTopRight: "24px",
                             borderRadiusBottomLeft: "24px",
                             borderRadiusBottomRight: "24px",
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
                           key: const Key("ba79288bbabb4592"),
                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/logout-staff.svg",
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
                   ],
                 ),
               ],
             ),
QFlex(
               key: const Key("2986e1e80cc641df"),
               actions: QActions(
                 onLoad: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger2986e1e80cc641dfOnLoadEvent());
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
                     paddingTop: "72px",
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
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                   ),
                 ),
               ),
               children: [
QFlex(
                   key: const Key("ca86399daef14fd8"),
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
                     QBlocSelector<StaffHomeBloc, StaffHomeState, List<StaffHomeUserCategory>>(
                       selector: (state) => state.userCategory,
                       builder: (context, value) {
                         return QRepeater(
                       key: const Key("dbbbd355c6984f16"),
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
                                   flexWrapTitle: "Top To Bottom",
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
                           repeaterId: "dbbbd355c6984f16",
                           itemCount: value.length,
                           itemBuilder: (context, index) {
                             final item = value[index];
                             final itemdbbbd355c6984f16 = item;
                             final indexdbbbd355c6984f16 = index;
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
                                   key: const Key("c21d88277a4e46b9"),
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
                                       key: const Key("851fc859114747b5"),
                                       pseudoState: QPseudoState(
                                         normal: QPseudoStateStyle(
                                           background: QBackground(
                                             bgColor: "#00072436",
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
                                             borderRadiusTopLeft: "18px",
                                             borderRadiusTopRight: "18px",
                                             borderRadiusBottomLeft: "18px",
                                             borderRadiusBottomRight: "18px",
                                           ),
                                           spacing: QSpacing(
                                             paddingLeft: "6px",
                                             paddingRight: "6px",
                                             paddingTop: "2px",
                                             paddingBottom: "2px",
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
                                           key: const Key("9ff76a7dd880495a"),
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
                                                 color: "primaryColor",
                                                 fontFamily: "DM Sans",
                                                 height: "1.3px",
                                                 textAlign: "left",
                                                 backgroundType: "solid",
                                               ),
                                               content: itemdbbbd355c6984f16?.name?.toString() ?? "",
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
QFlex(
                   key: const Key("0a814bca29584373"),
                   actions: QActions(
                     onLoad: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger0a814bca29584373OnLoadEvent());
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
                           mainAxisAlignment: "start",
                           crossAxisAlignment: "center",
                           columnGap: "9px",
                           rowGap: "9px",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                         grid: GridProp(
                           hSpace: "9px",
                           vSpace: "9px",
                         ),
                       ),
                     ),
                   ),
                   children: [
QFlex(
                       key: const Key("9790352bf3684762"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#FFE7E7E7",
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
                             paddingTop: "18px",
                             paddingBottom: "16px",
                             marginLeft: "auto",
                             marginRight: "auto",
                             marginTop: "auto",
                             marginBottom: "auto",
                           ),
                           dimension: QDimension(
                             width: "31%",
                             height: "auto",
                             minHeight: "96px",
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
                         QBlocSelector<AppBloc, AppState, AppState>(
                           selector: (state) => state,
                           builder: (context, appState) => QParagraph(
                             key: const Key("fa6489a76bde4402"),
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
                                   fontSize: "h1",
                                   fontWeight: "700",
                                   color: "primaryText",
                                   fontFamily: "DM Sans",
                                   height: "1px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: appState.summary?.newValue?.toString() ?? "",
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
QParagraph(
                           key: const Key("74eaf12f672c43c5"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               spacing: QSpacing(
                                 paddingLeft: "auto",
                                 paddingRight: "auto",
                                 paddingTop: "auto",
                                 paddingBottom: "auto",
                                 marginLeft: "auto",
                                 marginRight: "auto",
                                 marginTop: "6px",
                                 marginBottom: "auto",
                               ),
                               dimension: QDimension(
                                 width: "auto",
                                 height: "auto",
                               ),
                               textStyle: QTextStyle(
                                 fontSize: "h6",
                                 fontWeight: "500",
                                 color: "primaryText",
                                 fontFamily: "DM Sans",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "New",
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
                       key: const Key("9af6e46bf5334b73"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#FFE7E7E7",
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
                             paddingTop: "18px",
                             paddingBottom: "16px",
                             marginLeft: "auto",
                             marginRight: "auto",
                             marginTop: "auto",
                             marginBottom: "auto",
                           ),
                           dimension: QDimension(
                             width: "31%",
                             height: "auto",
                             minHeight: "96px",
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
                         QBlocSelector<AppBloc, AppState, AppState>(
                           selector: (state) => state,
                           builder: (context, appState) => QParagraph(
                             key: const Key("d5579bb893424ae2"),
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
                                   fontSize: "h1",
                                   fontWeight: "700",
                                   color: "primaryText",
                                   fontFamily: "DM Sans",
                                   height: "1px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: appState.summary?.accepted?.toString() ?? "",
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
QParagraph(
                           key: const Key("ecad10577da84f2a"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               spacing: QSpacing(
                                 paddingLeft: "auto",
                                 paddingRight: "auto",
                                 paddingTop: "auto",
                                 paddingBottom: "auto",
                                 marginLeft: "auto",
                                 marginRight: "auto",
                                 marginTop: "6px",
                                 marginBottom: "auto",
                               ),
                               dimension: QDimension(
                                 width: "auto",
                                 height: "auto",
                               ),
                               textStyle: QTextStyle(
                                 fontSize: "h6",
                                 fontWeight: "500",
                                 color: "primaryText",
                                 fontFamily: "DM Sans",
                                 height: "1.3px",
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
                       ],
                     ),
QFlex(
                       key: const Key("1fb162c89a464c16"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#FFE7E7E7",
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
                             paddingTop: "18px",
                             paddingBottom: "16px",
                             marginLeft: "auto",
                             marginRight: "auto",
                             marginTop: "auto",
                             marginBottom: "auto",
                           ),
                           dimension: QDimension(
                             width: "31%",
                             height: "auto",
                             minHeight: "96px",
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
                         QBlocSelector<AppBloc, AppState, AppState>(
                           selector: (state) => state,
                           builder: (context, appState) => QParagraph(
                             key: const Key("86619682048f4b23"),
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
                                   fontSize: "h1",
                                   fontWeight: "700",
                                   color: "primaryText",
                                   fontFamily: "DM Sans",
                                   height: "1px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: appState.summary?.done_today?.toString() ?? "",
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
QParagraph(
                           key: const Key("73511f089ada4d79"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               spacing: QSpacing(
                                 paddingLeft: "auto",
                                 paddingRight: "auto",
                                 paddingTop: "auto",
                                 paddingBottom: "auto",
                                 marginLeft: "auto",
                                 marginRight: "auto",
                                 marginTop: "6px",
                                 marginBottom: "auto",
                               ),
                               dimension: QDimension(
                                 width: "auto",
                                 height: "auto",
                               ),
                               textStyle: QTextStyle(
                                 fontSize: "h6",
                                 fontWeight: "500",
                                 color: "primaryText",
                                 fontFamily: "DM Sans",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "Done today",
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
                   key: const Key("069e4dc4608a442a"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       spacing: QSpacing(
                         paddingLeft: "auto",
                         paddingRight: "auto",
                         paddingTop: "16px",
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
                     QTabBar(
                       widgetId: "1a32e2effadd4113",
                       key: const Key("1a32e2effadd4113"),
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
                         ),
                       ),
                       headerStyle: QPseudoStateStyle(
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
                           paddingLeft: "8px",
                           paddingRight: "8px",
                           paddingTop: "8px",
                           paddingBottom: "8px",
                           marginLeft: "auto",
                           marginRight: "auto",
                           marginTop: "auto",
                           marginBottom: "auto",
                         ),
                         dimension: QDimension(
                           width: "100%",
                           height: "54px",
                         ),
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
                       childrenBuilder: (currentTab1a32e2effadd4113) {
                         return [
                           QTab(
                             headerChildren: [
QTabHeader(
                                 key: const Key("9202172b0b304a0a"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "${((currentTab1a32e2effadd4113).toString() == (0).toString()) ? '#8923E4' : '#F8F1F7'}",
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
                                       width: "33.33%",
                                       height: "40px",
                                       minHeight: "auto",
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
                                     key: const Key("dd0cede888db4dcf"),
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
                                           color: "${((currentTab1a32e2effadd4113).toString() == (0).toString()) ? '#FFFFFF' : '#C1BCC7'}",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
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
                                 ],
                               ),
                             ],
                             bodyChildren: [
QTabBody(
                                 key: const Key("2bcb7c7d25d64bfb"),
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
                                       maxHeight: "auto",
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
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
                                   if (qIsSet(context.watch<AppBloc>().state.staffHomeReqList)) ...[
QFlex(
                                       key: const Key("13a73d2451564d34"),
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
                                         QBlocSelector<AppBloc, AppState, List<AppStaffHomeReqList>>(
                                           selector: (state) => state.staffHomeReqList,
                                           builder: (context, value) {
                                             return QRepeater(
                                           key: const Key("c88e704804c44ca2"),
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
                                                     height: "500px",
                                                     minHeight: "auto",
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
                                               repeaterId: "c88e704804c44ca2",
                                               itemCount: value.length,
                                               itemBuilder: (context, index) {
                                                 final item = value[index];
                                                 final itemc88e704804c44ca2 = item;
                                                 final indexc88e704804c44ca2 = index;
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
                                                       key: const Key("6b89b6cd380d4eff"),
                                                       actions: QActions(
                                                         onClick: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger6b89b6cd380d4effOnClickEvent(item: itemc88e704804c44ca2));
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
                                                           key: const Key("3899baaceca6411c"),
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
                                                               background: QBackground(
                                                                 bgColor: "#FFFFFFFF",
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
                                                                 borderRadiusTopLeft: "12px",
                                                                 borderRadiusTopRight: "12px",
                                                                 borderRadiusBottomLeft: "12px",
                                                                 borderRadiusBottomRight: "12px",
                                                               ),
                                                             ),
                                                           ),
                                                           children: [
QFlex(
                                                               key: const Key("f1c9c9a6cd0e4c97"),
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
                                                                   key: const Key("eb382a7ca1184be8"),
                                                                         imageUrl: "https://kuick-image-cdn.redoq.host/abode/${itemc88e704804c44ca2?.category_icon}.svg",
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
                                                               key: const Key("b9f6c2a48f8643ca"),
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
                                                                       flexChildSizingType: "grow",
                                                                       flexChildGrow: "1",
                                                                       flexChildShrink: "1",
                                                                       flexChildOrder: "0",
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                               children: [
QFlex(
                                                                   key: const Key("6a0d7c4f49964a43"),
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
QParagraph(
                                                                       key: const Key("3694711df1de4f2c"),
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
                                                                             softWrap: "true",
                                                                             backgroundType: "solid",
                                                                           ),
                                                                           content: itemc88e704804c44ca2?.label?.toString() ?? "",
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
QContainer(
                                                                       key: const Key("bdedcd2bec324449"),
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
                                                                           key: const Key("521b51fccc1044af"),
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
                                                                 QWrapper(
                                                                   child: Builder(
                                                                     builder: (context) {
                                                                       return QParagraph(
                                                                   key: const Key("3db38942dd214b32"),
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
                                                                               color: "secondaryText",
                                                                               fontFamily: "DM Sans",
                                                                               height: "1.3px",
                                                                               textAlign: "left",
                                                                               softWrap: "true",
                                                                               backgroundType: "solid",
                                                                             ),
                                                                             content: "Requested by : ${itemc88e704804c44ca2?.requester}",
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
                                                                   key: const Key("6c29f721768e4f89"),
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
                                                                               positionAlignment: "topRight",
                                                                             ),
                                                                             textStyle: QTextStyle(
                                                                               fontSize: "p",
                                                                               fontWeight: "400",
                                                                               color: "#FFB9B9B9",
                                                                               fontFamily: "DM Sans",
                                                                               height: "1.3px",
                                                                               textAlign: "left",
                                                                               softWrap: "true",
                                                                               backgroundType: "solid",
                                                                             ),
                                                                             content: "Req ID ${itemc88e704804c44ca2?.id} | Req On ${forMatDate(now(itemc88e704804c44ca2?.created_at), "dd-mm-yyyy hh:mm")}",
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
                                   ] else ...[
QFlex(
                                       key: const Key("dba358f2dde04f0e"),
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
                                           key: const Key("28e453a4a6364e47"),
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
                                               key: const Key("8d225aca327b42a9"),
                                               pseudoState: QPseudoState(
                                                 normal: QPseudoStateStyle(
                                                   background: QBackground(
                                                     bgColor: "#1A8329E4",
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
                                                     borderRadiusTopLeft: "60px",
                                                     borderRadiusTopRight: "60px",
                                                     borderRadiusBottomLeft: "60px",
                                                     borderRadiusBottomRight: "60px",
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
                                                   key: const Key("b86fdcfe0ef1444d"),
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
                                               key: const Key("af4245dc25644a79"),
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
                                               key: const Key("ea1b76fe86e449d1"),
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
                                               key: const Key("68009b10025841ed"),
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
                                                     color: "secondaryText",
                                                     fontFamily: "DM Sans",
                                                     height: "1.45px",
                                                     textAlign: "center",
                                                     backgroundType: "solid",
                                                   ),
                                                   content: "You\'re all caught up! There are no pending requests at the moment.",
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
                           QTab(
                             headerChildren: [
QTabHeader(
                                 key: const Key("5c12584ae7e54b8b"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "${((currentTab1a32e2effadd4113).toString() == (1).toString()) ? '#8923E4' : '#F8F1F7'}",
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
                                       width: "33.33%",
                                       height: "40px",
                                       minHeight: "auto",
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
                                     key: const Key("ca60f1d8b75443e3"),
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
                                           color: "${((currentTab1a32e2effadd4113).toString() == (1).toString()) ? '#FFFFFF' : '#C1BCC7'}",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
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
                                 ],
                               ),
                             ],
                             bodyChildren: [
QTabBody(
                                 key: const Key("640f9cf822844feb"),
                                 actions: QActions(
                                   onLoad: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger640f9cf822844febOnLoadEvent());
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
                                       maxHeight: "auto",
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
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
QFlex(
                                     key: const Key("ff0a2a4de5094c39"),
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
                                       QBlocSelector<AppBloc, AppState, List<AppStaffAcceptedReqList>>(
                                         selector: (state) => state.staffAcceptedReqList,
                                         builder: (context, value) {
                                           return QRepeater(
                                         key: const Key("12c6a357e87a416c"),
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
                                                   height: "500px",
                                                   minHeight: "auto",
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
                                             repeaterId: "12c6a357e87a416c",
                                             itemCount: value.length,
                                             itemBuilder: (context, index) {
                                               final item = value[index];
                                               final item12c6a357e87a416c = item;
                                               final index12c6a357e87a416c = index;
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
                                                     key: const Key("a1dfb2e6026e4ac2"),
                                                     actions: QActions(
                                                       onClick: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTriggera1dfb2e6026e4ac2OnClickEvent(item: item12c6a357e87a416c));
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
                                                         key: const Key("e03d8e66ffa6476d"),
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
                                                             key: const Key("b52d51b134b6452e"),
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
                                                                 key: const Key("a303d47345604f52"),
                                                                       imageUrl: "https://kuick-image-cdn.redoq.host/abode/${item12c6a357e87a416c?.category_icon}.svg",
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
                                                             key: const Key("cfe3b1de586d44c1"),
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
                                                                 key: const Key("bd8caea69c104dec"),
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
                                                                       softWrap: "true",
                                                                       backgroundType: "solid",
                                                                     ),
                                                                     content: item12c6a357e87a416c?.label?.toString() ?? "",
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
                                                                 key: const Key("28403e6c324347dd"),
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
                                                                             color: "secondaryText",
                                                                             fontFamily: "DM Sans",
                                                                             height: "1.3px",
                                                                             textAlign: "left",
                                                                             softWrap: "true",
                                                                             backgroundType: "solid",
                                                                           ),
                                                                           content: "Accepted by : ${item12c6a357e87a416c?.accepted_by_name}",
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
                                                                 key: const Key("79ccea1b00654799"),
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
                                                                           textStyle: QTextStyle(
                                                                             fontSize: "p",
                                                                             fontWeight: "400",
                                                                             color: "#FFB9B9B9",
                                                                             fontFamily: "DM Sans",
                                                                             height: "1.3px",
                                                                             textAlign: "left",
                                                                             softWrap: "true",
                                                                             backgroundType: "solid",
                                                                           ),
                                                                           content: "Req ID ${item12c6a357e87a416c?.id} | Req on ${forMatDate(now(item12c6a357e87a416c?.accepted_at), "dd-mm-yyyy hh:mm")}",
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
QFlex(
                                     key: const Key("9a6786ce30e04b65"),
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
                                     ],
                                   ),
                                 ],
                               ),
                             ],
                           ),
                           QTab(
                             headerChildren: [
QTabHeader(
                                 key: const Key("861440aca2254406"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "${((currentTab1a32e2effadd4113).toString() == (2).toString()) ? '#8923E4' : '#F8F1F7'}",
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
                                       width: "33.33%",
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
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
QParagraph(
                                     key: const Key("7818e595d1dd484c"),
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
                                           color: "${((currentTab1a32e2effadd4113).toString() == (2).toString()) ? '#FFFFFF' : '#C1BCC7'}",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Completed ",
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
                             bodyChildren: [
QTabBody(
                                 key: const Key("56b52840fb3b40fb"),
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
QFlex(
                                     key: const Key("cfaac6371b114fe1"),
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
                                       if (qIsSet(context.watch<AppBloc>().state.staffAcceptedReqList)) ...[
QBlocSelector<AppBloc, AppState, List<AppStaffCompletedList>>(
                                           selector: (state) => state.staffCompletedList,
                                           builder: (context, value) {
                                             return QRepeater(
                                           key: const Key("dc58ef84f73147b7"),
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
                                                     height: "500px",
                                                     minHeight: "auto",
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
                                               repeaterId: "dc58ef84f73147b7",
                                               itemCount: value.length,
                                               itemBuilder: (context, index) {
                                                 final item = value[index];
                                                 final itemdc58ef84f73147b7 = item;
                                                 final indexdc58ef84f73147b7 = index;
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
                                                       key: const Key("b9cf25b558d6417b"),
                                                       actions: QActions(
                                                         onClick: () {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTriggerb9cf25b558d6417bOnClickEvent(item: item));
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
                                                           key: const Key("9a0bde1a682a424a"),
                                                           actions: QActions(
                                                             onClick: () async {
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTrigger9a0bde1a682a424aOnClickEvent(item: item));
        await Future<void>.delayed(Duration.zero);
        context.read<StaffHomeSceneBloc>().add(StaffHomeSceneTriggerb9cf25b558d6417bOnClickEvent(item: item));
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
                                                               key: const Key("7bde37d890b24d9d"),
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
                                                                   key: const Key("4c512c70dca44ce5"),
                                                                         imageUrl: "https://kuick-image-cdn.redoq.host/abode/${itemdc58ef84f73147b7?.category_icon}.svg",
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
                                                               key: const Key("abda1af92d924ff3"),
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
                                                                   key: const Key("c3df136ce0164979"),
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
                                                                         softWrap: "true",
                                                                         backgroundType: "solid",
                                                                       ),
                                                                       content: itemdc58ef84f73147b7?.label?.toString() ?? "",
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
                                                                   key: const Key("cf3b593bf53143ed"),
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
                                                                               color: "secondaryText",
                                                                               fontFamily: "DM Sans",
                                                                               height: "1.3px",
                                                                               textAlign: "left",
                                                                               softWrap: "true",
                                                                               backgroundType: "solid",
                                                                             ),
                                                                             content: "Completed by : ${ucWords(itemdc58ef84f73147b7?.accepted_by_name)}",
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
                                                                   key: const Key("105b7358c49345df"),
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
                                                                             textStyle: QTextStyle(
                                                                               fontSize: "p",
                                                                               fontWeight: "400",
                                                                               color: "#FFB9B9B9",
                                                                               fontFamily: "DM Sans",
                                                                               height: "1.3px",
                                                                               textAlign: "left",
                                                                               softWrap: "true",
                                                                               backgroundType: "solid",
                                                                             ),
                                                                             content: "Req ID ${itemdc58ef84f73147b7?.id} | Req on  ${forMatDate(now(itemdc58ef84f73147b7?.completed_at), "dd-mm-yyyy hh:mm")}",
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
                                                       ],
                                                     ),
                                                   ],
                                                 );
                                               },
                                             );
                                           },
                                         ),
                                       ] else ...[
QFlex(
                                           key: const Key("8df4a62437bf43c2"),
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
                                               key: const Key("b8c5a16318af4d0a"),
                                               pseudoState: QPseudoState(
                                                 normal: QPseudoStateStyle(
                                                   background: QBackground(
                                                     bgColor: "#FFFFFFFF",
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
                                                   key: const Key("6e42115ffd3d4439"),
                                                   pseudoState: QPseudoState(
                                                     normal: QPseudoStateStyle(
                                                       background: QBackground(
                                                         bgColor: "#1A082537",
                                                         backgroundType: "solid",
                                                         boxfit: "cover",
                                                         imageRepeat: "noRepeat",
                                                       ),
                                                       decoration: QDecoration(
                                                         borderColorLeft: "#072436",
                                                         borderColorRight: "#072436",
                                                         borderColorTop: "#072436",
                                                         borderColorBottom: "#072436",
                                                         borderWidthLeft: "1px",
                                                         borderWidthRight: "1px",
                                                         borderWidthTop: "1px",
                                                         borderWidthBottom: "1px",
                                                         borderRadiusTopLeft: "60px",
                                                         borderRadiusTopRight: "60px",
                                                         borderRadiusBottomLeft: "60px",
                                                         borderRadiusBottomRight: "60px",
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
                                                       key: const Key("6b46ecf160984443"),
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
                                                   key: const Key("061d15db3a634a38"),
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
                                                   key: const Key("77ead944a8ee4008"),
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
                                                         fontWeight: "600",
                                                         color: "#FF292F2B",
                                                         fontFamily: "DM Sans",
                                                         height: "1.3px",
                                                         textAlign: "center",
                                                         backgroundType: "solid",
                                                       ),
                                                       content: "No accepted requests",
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
                                                   key: const Key("9a4e3e37527b4794"),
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
                                                         fontSize: "14px",
                                                         fontWeight: "400",
                                                         color: "#FF777A73",
                                                         fontFamily: "DM Sans",
                                                         height: "1.45px",
                                                         textAlign: "center",
                                                         backgroundType: "solid",
                                                       ),
                                                       content: "Everything\'s taken care of. Tap a service above whenever you \nneed something.",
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
                           ),
                         ];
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
          ),
),
    );
        }
      ),
    );
  }
}
