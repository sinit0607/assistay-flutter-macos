import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/room_list_scene/room_list_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_room_list.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class RoomListSceneDesktop extends StatelessWidget {

  const RoomListSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RoomListSceneBloc>(
      create: (context) => RoomListSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<RoomListSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.toast:
switch (effect.componentId) {
case '01A187BA0501768FB4F22B7010E83351': QToast.show(context, Toast(), duration: const Duration(milliseconds: 3000), stacking: 'stack', maxVisible: 3, type: qToastTypeFromName('success')); break;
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
           key: const Key("e58d8acf0fe04157"),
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
                 height: "100%",
                 minHeight: "400px",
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
               key: const Key("2093fdbdac524fa0"),
               actions: QActions(
                 onLoad: () {
        context.read<RoomListSceneBloc>().add(RoomListSceneTrigger2093fdbdac524fa0OnLoadEvent());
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
                   key: const Key("50d6eb317e9a49d4"),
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
                       key: const Key("9b5da6dbb40440c7"),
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
                           key: const Key("b706f0aa96ed4d68"),
                           actions: QActions(
                             onClick: () {
        context.read<RoomListSceneBloc>().add(RoomListSceneTriggerb706f0aa96ed4d68OnClickEvent());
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
                               key: const Key("8df4beeaca7c46b7"),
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
QFlex(
                           key: const Key("7006c3c042da42e1"),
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
QParagraph(
                               key: const Key("7638e3b2dc8d4d0d"),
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
                                   content: "Room",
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
                               key: const Key("3e71a68fcad74e7b"),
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
                                           fontWeight: "400",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "(${length(context.watch<AppBloc>().state.roomList)})",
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
                     if ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ...[
QFlex(
                         key: const Key("42f403b02f8a474c"),
                         actions: QActions(
                           onClick: () {
        context.read<RoomListSceneBloc>().add(RoomListSceneTrigger42f403b02f8a474cOnClickEvent());
      },
                         ),
                         pseudoState: QPseudoState(
                           normal: QPseudoStateStyle(
                             background: QBackground(
                               bgColor: "#002E5A43",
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
                             key: const Key("196d769462e34526"),
                             imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/plus.svg",
                             fit: "contain",
                             color: "#FF000000",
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
                                   minWidth: "24px",
                                   minHeight: "24px",
                                 ),
                                 textStyle: QTextStyle(
                                   color: "#FF000000",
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
                 if (((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) && ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString())) ...[
QForm(
                     key: const Key("405227d70a5f4f7f"),
                     formId: "405227d70a5f4f7f",
                     pseudoState: QPseudoState(
                       normal: QPseudoStateStyle(
                         spacing: QSpacing(
                           paddingLeft: "auto",
                           paddingRight: "auto",
                           paddingTop: "auto",
                           paddingBottom: "auto",
                           marginLeft: "auto",
                           marginRight: "auto",
                           marginTop: "22px",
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
                         key: const Key("58027815726043cd"),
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
                             key: const Key("f6621542542f43c1"),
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
                                 key: const Key("729106c52d3a4218"),
                                 fieldConfig: QInputConfig(
                                   hintText: "Search room",
                                   textInputType: "text",
                                   maxLines: "1",
                                   autoValidate: "false",
                                   formId: "405227d70a5f4f7f",
                                   fieldName: "search",
                                   style: QTextStyle(
                                     color: "primaryText",
                                     fontSize: "h4",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   hintStyle: QTextStyle(
                                     color: "secondaryText",
                                     fontSize: "h4",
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

      final state = context.read<RoomListSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData);
      newMap['search'] = value;
      context.read<RoomListSceneBloc>().add(RoomListSceneFormInputDataEvent(newMap));

        context.read<RoomListSceneBloc>().add(RoomListSceneTrigger729106c52d3a4218OnChangeEvent());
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
                                       fontSize: "h4",
                                       color: "primaryText",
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
                                 key: const Key("81adec0cad28481e"),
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
                             key: const Key("c337e41da0c64c96"),
                             formId: "405227d70a5f4f7f",
                             fieldName: "search",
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
                 ],
                 if (((length(context.watch<AppBloc>().state.roomList)) ?? 0) > 0) ...[
QFlex(
                     key: const Key("c9d4160364bf455f"),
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
                           paddingTop: "auto",
                           paddingBottom: "12px",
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
                       QBlocSelector<AppBloc, AppState, List<AppRoomList>>(
                         selector: (state) => state.roomList,
                         builder: (context, value) {
                           return QRepeater(
                         key: const Key("33ef0696b5e04dec"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "#00000000",
                                   backgroundType: "solid",
                                   boxfit: "cover",
                                   imageRepeat: "noRepeat",
                                 ),
                                 decoration: QDecoration(
                                   borderColorBottom: "#FFEEEAE0",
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
                             repeaterId: "33ef0696b5e04dec",
                             itemCount: value.length,
                             itemBuilder: (context, index) {
                               final item = value[index];
                               final item33ef0696b5e04dec = item;
                               final index33ef0696b5e04dec = index;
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
                                     key: const Key("a854d7ae089d4183"),
                                     actions: QActions(
                                       onClick: () {
        context.read<RoomListSceneBloc>().add(RoomListSceneTriggera854d7ae089d4183OnClickEvent(item: item33ef0696b5e04dec));
      },
                                     ),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         decoration: QDecoration(
                                           borderColorTop: "borderColor",
                                           borderColorBottom: "borderColor",
                                           borderWidthTop: "${((double.tryParse((index33ef0696b5e04dec).toString()) ?? 0) > 0) ? 1 : 0}",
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
QFlex(
                                         key: const Key("eb1203bb8d814a54"),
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
                                               width: "50px",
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
                                                 flexChildGrow: "0",
                                                 flexChildShrink: "1",
                                                 flexChildOrder: "0",
                                               ),
                                             ),
                                           ),
                                         ),
                                         children: [
                                           QImage(
                                             key: const Key("8730e92177a141c2"),
                                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/suite-room.svg",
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
                                         key: const Key("2dd50da7ea3d4ee3"),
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
QFlex(
                                             key: const Key("39c6d14e404849b3"),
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
                                                     mainAxisAlignment: "start",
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
QParagraph(
                                                 key: const Key("84655dc387724a69"),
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
                                                     content: item33ef0696b5e04dec?.name?.toString() ?? "",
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
                                               if ((context.watch<AppBloc>().state.loginData?.user?.role).toString() != ('user').toString()) ...[
QFlex(
                                                   key: const Key("5f6f587bf3ca41ca"),
                                                   pseudoState: QPseudoState(
                                                     normal: QPseudoStateStyle(
                                                       background: QBackground(
                                                         bgColor: "${((item33ef0696b5e04dec?.is_active).toString() == (0).toString()) ? '#F4F4F4 ' : ((item33ef0696b5e04dec?.is_active).toString() == (1).toString()) ? '#E8FAEF' : ''}",
                                                         backgroundType: "solid",
                                                         boxfit: "cover",
                                                         imageRepeat: "noRepeat",
                                                       ),
                                                       decoration: QDecoration(
                                                         borderColorLeft: "#FF6BB654",
                                                         borderColorRight: "#FF6BB654",
                                                         borderColorTop: "#FF6BB654",
                                                         borderColorBottom: "#FF6BB654",
                                                         borderRadiusTopLeft: "15px",
                                                         borderRadiusTopRight: "15px",
                                                         borderRadiusBottomLeft: "15px",
                                                         borderRadiusBottomRight: "15px",
                                                       ),
                                                       spacing: QSpacing(
                                                         paddingLeft: "4px",
                                                         paddingRight: "4px",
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
                                                           direction: "Horizontal",
                                                           mainAxisAlignment: "center",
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
                                                     ),
                                                   ),
                                                   children: [
                                                     QWrapper(
                                                       child: Builder(
                                                         builder: (context) {
                                                           return QParagraph(
                                                       key: const Key("3dadfb0ede0642b5"),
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
                                                                   color: "${((item33ef0696b5e04dec?.is_active).toString() == (0).toString()) ? '#989898' : ((item33ef0696b5e04dec?.is_active).toString() == (1).toString()) ? '#00C855' : ''}",
                                                                   fontFamily: "DM Sans",
                                                                   height: "1.3px",
                                                                   textAlign: "center",
                                                                   backgroundType: "solid",
                                                                 ),
                                                                 content: "${((item33ef0696b5e04dec?.is_active).toString() == (0).toString()) ? 'Unavailable' : ((item33ef0696b5e04dec?.is_active).toString() == (1).toString()) ? 'Available' : ''}",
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
                                             ],
                                           ),
                                           QWrapper(
                                             child: Builder(
                                               builder: (context) {
                                                 return QParagraph(
                                             key: const Key("e03a830169644b2d"),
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
                                                         height: "1.3px",
                                                         textAlign: "left",
                                                         backgroundType: "solid",
                                                       ),
                                                       content: "Floor : ${ucWords(item33ef0696b5e04dec?.floor)} | Room code : ${item33ef0696b5e04dec?.code}",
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
                                       if ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ...[
QImage(
                                           key: const Key("1bbd1665e3c745ca"),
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
                     key: const Key("493ab3dc29834f46"),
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
                         key: const Key("54d7c7f916064562"),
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
                               height: "200px",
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
                             key: const Key("214eaf9e123a47b1"),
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
                                   borderStyleLeft: "none",
                                   borderStyleRight: "none",
                                   borderStyleTop: "none",
                                   borderStyleBottom: "none",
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
                                 key: const Key("17b5d90349784731"),
                                 imageUrl: "https://kuick-image-cdn.redoq.host/abode/not-found-alt.png",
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
                             key: const Key("37f9a5d6e3244d0b"),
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
                             key: const Key("911fa6123bad46ca"),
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
                                 content: "No room found",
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
                             key: const Key("2316320fee134271"),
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
                                 content: "No rooms are available at the moment. Please try again later.",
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
);
        }
      ),
    );
  }
}
