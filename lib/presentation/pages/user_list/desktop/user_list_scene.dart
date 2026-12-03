import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/user_list_scene/user_list_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/user_list/user_list_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_user_list.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class UserListSceneDesktop extends StatelessWidget {

  const UserListSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<UserListSceneBloc>(
      create: (context) => UserListSceneBloc(pageBloc: context.read<UserListBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<UserListBloc>.value(
      value: context.read<UserListSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<UserListSceneBloc>().effects,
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
           key: const Key("367a02fad3944ab4"),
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
               key: const Key("c2cd004f581e4bc0"),
               actions: QActions(
                 onLoad: () {
        context.read<UserListSceneBloc>().add(UserListSceneTriggerc2cd004f581e4bc0OnLoadEvent());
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
                   key: const Key("499f248fc5c544ce"),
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
                       key: const Key("c979f8aa1d70415d"),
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
                           key: const Key("898fca442f424288"),
                           actions: QActions(
                             onClick: () {
        context.read<UserListSceneBloc>().add(UserListSceneTrigger898fca442f424288OnClickEvent());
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
                               key: const Key("6fb4b2b5d7444436"),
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
                           key: const Key("a793e1285e9646f0"),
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
                               key: const Key("5b44b4e1b9be4466"),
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
                               key: const Key("aff688e2c2bf44a0"),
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
                                         content: "(${length(context.watch<AppBloc>().state.userList)})",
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
                         key: const Key("5d0a74614d9b4e3b"),
                         actions: QActions(
                           onClick: () {
        context.read<UserListSceneBloc>().add(UserListSceneTrigger5d0a74614d9b4e3bOnClickEvent());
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
                               borderColorLeft: "#E8E3D9",
                               borderColorRight: "#E8E3D9",
                               borderColorTop: "#E8E3D9",
                               borderColorBottom: "#E8E3D9",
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
                             key: const Key("3b2072d069494035"),
                             imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/plus.svg",
                             fit: "contain",
                             color: "#FF073624",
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
                                   color: "#FF073624",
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
QForm(
                   key: const Key("bab9b85a81ff465f"),
                   formId: "bab9b85a81ff465f",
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
                       key: const Key("2a8292932f3f4347"),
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
                           key: const Key("6d5e32b650014f6e"),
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
                               key: const Key("23fe1a09df3f42b1"),
                               fieldConfig: QInputConfig(
                                 hintText: "Search users",
                                 textInputType: "text",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "bab9b85a81ff465f",
                                 fieldName: "search_list",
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

      final state = context.read<UserListSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData);
      newMap['search_list'] = value;
      context.read<UserListSceneBloc>().add(UserListSceneFormInputDataEvent(newMap));

        context.read<UserListSceneBloc>().add(UserListSceneTrigger23fe1a09df3f42b1OnChangeEvent());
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
                               key: const Key("1a61cc8817684d09"),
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
                           key: const Key("7aab7d844c10432d"),
                           formId: "bab9b85a81ff465f",
                           fieldName: "search_list",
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
QContainer(
                   key: const Key("8555b35827ec4bd6"),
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
QContainer(
                       key: const Key("5d1ba021640943a5"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#FFF8F1FE",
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
                           key: const Key("b452ef2ed7bb4c96"),
                           actions: QActions(
                             onClick: () {
        context.read<UserListSceneBloc>().add(UserListSceneTriggerb452ef2ed7bb4c96OnClickEvent());
      },
                           ),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "${((context.watch<UserListBloc>().state.allTab).toString() == (1).toString()) ? '#8923E4' : '#F8F1FE'}",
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
                                 width: "33%",
                                 height: "40px",
                                 minWidth: "auto",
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
                                   columnGap: "8px",
                                   rowGap: "8px",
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
QText(
                               key: const Key("2f8c8f1da67b4335"),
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
                                     fontWeight: "600",
                                     color: "${((context.watch<UserListBloc>().state.allTab).toString() == (1).toString()) ? '#ffffff' : '#C1BCC7'}",
                                     fontFamily: "DM Sans",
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
QFlex(
                           key: const Key("1e1e7d4ef9814b57"),
                           actions: QActions(
                             onClick: () {
        context.read<UserListSceneBloc>().add(UserListSceneTrigger1e1e7d4ef9814b57OnClickEvent());
      },
                           ),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "${((context.watch<UserListBloc>().state.adminTab).toString() == (1).toString()) ? '#8923E4' : '#F8F1FE'}",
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
                                 width: "33%",
                                 height: "40px",
                                 minWidth: "auto",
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
                                   columnGap: "8px",
                                   rowGap: "8px",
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
QText(
                               key: const Key("8dfbf0ec50374143"),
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
                                     fontWeight: "600",
                                     color: "${((context.watch<UserListBloc>().state.adminTab).toString() == (1).toString()) ? '#ffffff' : '#C1BCC7'}",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "Admin",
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
                           key: const Key("3a5b5e1a5afa42d5"),
                           actions: QActions(
                             onClick: () {
        context.read<UserListSceneBloc>().add(UserListSceneTrigger3a5b5e1a5afa42d5OnClickEvent());
      },
                           ),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "${((context.watch<UserListBloc>().state.userTab).toString() == (1).toString()) ? '#8923E4' : '#F8F1FE'}",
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
                                 width: "33%",
                                 height: "40px",
                                 minWidth: "60.00px",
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
                                   columnGap: "8px",
                                   rowGap: "8px",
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
QText(
                               key: const Key("b7368bf60e8e44d0"),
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
                                     fontWeight: "600",
                                     color: "${((context.watch<UserListBloc>().state.userTab).toString() == (1).toString()) ? '#FFFFFF' : '#C1BCC7'}",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "User",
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
                     if (((length(context.watch<AppBloc>().state.userList)) ?? 0) > 0) ...[
QFlex(
                         key: const Key("c7a14351129e4da1"),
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
                               maxHeight: "75vh",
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
                                 flexChildGrow: "0",
                                 flexChildShrink: "1",
                                 flexChildOrder: "0",
                               ),
                             ),
                           ),
                         ),
                         children: [
                           QBlocSelector<AppBloc, AppState, List<AppUserList>>(
                             selector: (state) => state.userList,
                             builder: (context, value) {
                               return QRepeater(
                             key: const Key("9be69fb4bf85401b"),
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
                                 repeaterId: "9be69fb4bf85401b",
                                 itemCount: value.length,
                                 itemBuilder: (context, index) {
                                   final item = value[index];
                                   final item9be69fb4bf85401b = item;
                                   final index9be69fb4bf85401b = index;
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
                                         key: const Key("e1f5b61cac9d48b8"),
                                         actions: QActions(
                                           onClick: () {
        context.read<UserListSceneBloc>().add(UserListSceneTriggere1f5b61cac9d48b8OnClickEvent(item: item9be69fb4bf85401b));
      },
                                         ),
                                         pseudoState: QPseudoState(
                                           normal: QPseudoStateStyle(
                                             decoration: QDecoration(
                                               borderColorLeft: "borderColor",
                                               borderColorRight: "borderColor",
                                               borderColorTop: "borderColor",
                                               borderColorBottom: "borderColor",
                                               borderWidthTop: "${((double.tryParse((index9be69fb4bf85401b).toString()) ?? 0) > 0) ? 1 : 0}",
                                               borderStyleTop: "solid",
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
                                           ),
                                         ),
                                         children: [
QFlex(
                                             key: const Key("e2c005d27c9e4793"),
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 spacing: QSpacing(
                                                   paddingLeft: "2px",
                                                   paddingRight: "2px",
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
                                                 position: QPosition(
                                                   positionType: "relative",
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
                                                 key: const Key("991919b8ce39428c"),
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
                                                   QWrapper(
                                                     child: Builder(
                                                       builder: (context) {
                                                         return QImage(
                                                     key: const Key("f7d46d42399e4fe2"),
                                                           imageUrl: "${((item9be69fb4bf85401b?.role).toString() == ('user').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/user1.svg' : ((item9be69fb4bf85401b?.role).toString() == ('admin').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/admin.svg' : ((item9be69fb4bf85401b?.role).toString() == ('staff').toString()) ? ' https://kuick-image-cdn.redoq.host/abode/staff.svg' : ''}",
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
                                                 key: const Key("6aafa366c2e24fe1"),
                                                 pseudoState: QPseudoState(
                                                   normal: QPseudoStateStyle(
                                                     background: QBackground(
                                                       bgColor: "#FFFFFFFF",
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
                                                       paddingLeft: "2px",
                                                       paddingRight: "2px",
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
                                                     ),
                                                     position: QPosition(
                                                       positionType: "absolute",
                                                       positionAlignment: "topRight",
                                                       top: "2px",
                                                       right: "2px",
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
QFlex(
                                                     key: const Key("00072afb397844b8"),
                                                     pseudoState: QPseudoState(
                                                       normal: QPseudoStateStyle(
                                                         background: QBackground(
                                                           bgColor: "${((item9be69fb4bf85401b?.is_active).toString() == (1).toString()) ? '#66B447' : '#E43D27'}",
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
                                                           width: "5px",
                                                           height: "5px",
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
                                                     ],
                                                   ),
                                                 ],
                                               ),
                                             ],
                                           ),
QFlex(
                                             key: const Key("551aa39de05e446f"),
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
                                                 key: const Key("90686aa68caf41a1"),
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
                                                       height: "24.62px",
                                                     ),
                                                     textStyle: QTextStyle(
                                                       fontSize: "14px",
                                                       fontWeight: "600",
                                                       color: "primaryText",
                                                       fontFamily: "DM Sans",
                                                       height: "1.3px",
                                                       textAlign: "left",
                                                       backgroundType: "solid",
                                                     ),
                                                     content: item9be69fb4bf85401b?.display_name?.toString() ?? "",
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
                                                 key: const Key("fa75d3bd125f4bd3"),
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
                                                       fontSize: "12px",
                                                       fontWeight: "400",
                                                       color: "secondaryText",
                                                       fontFamily: "DM Sans",
                                                       height: "1.3px",
                                                       textAlign: "left",
                                                       backgroundType: "solid",
                                                     ),
                                                     content: item9be69fb4bf85401b?.role?.toString() ?? "",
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
                                           QImage(
                                             key: const Key("6f812d7347084d5a"),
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
                                   );
                                 },
                               );
                             },
                           ),
                         ],
                       ),
                     ] else ...[
QFlex(
                         key: const Key("c10b6712c6a341ee"),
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
                             key: const Key("d3138b14d7d44d88"),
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
                                 key: const Key("6524793cb65a4a63"),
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
                                     key: const Key("06f315fb67f5440b"),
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
                                 key: const Key("1af0436836994744"),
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
                                 key: const Key("b680f39df2074110"),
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
                                     content: "No user found",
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
                                 key: const Key("b4a27069a8604faf"),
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
                                     content: "No user found at the moment. Please try again later.",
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
