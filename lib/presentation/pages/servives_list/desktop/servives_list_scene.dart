import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/servives_list_scene/servives_list_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_category_list.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class ServivesListSceneDesktop extends StatelessWidget {

  const ServivesListSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ServivesListSceneBloc>(
      create: (context) => ServivesListSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<ServivesListSceneBloc>().effects,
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
           key: const Key("9ed4abf140ce4eda"),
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
               key: const Key("8c0d8c31b4184d35"),
               actions: QActions(
                 onLoad: () {
        context.read<ServivesListSceneBloc>().add(ServivesListSceneTrigger8c0d8c31b4184d35OnLoadEvent());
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
                   key: const Key("2164172b9ae1442f"),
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
                       key: const Key("797321bd8c8c4059"),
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
                           key: const Key("b15eeb4a890c40f0"),
                           actions: QActions(
                             onClick: () {
        context.read<ServivesListSceneBloc>().add(ServivesListSceneTriggerb15eeb4a890c40f0OnClickEvent());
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
                               key: const Key("4648bba6addc47aa"),
                               imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-left.svg",
                               fit: "contain",
                               color: "#FF000000",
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
QFlex(
                           key: const Key("2dfa8607442f411f"),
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
                               key: const Key("2e0f27aee37d4453"),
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
                                   content: "Services",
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
                               key: const Key("3ef289c5313e4aaf"),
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
                                         content: "(${length(context.watch<AppBloc>().state.categoryList)})",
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
                         key: const Key("ba24ec9332fd42c5"),
                         actions: QActions(
                           onClick: () {
        context.read<ServivesListSceneBloc>().add(ServivesListSceneTriggerba24ec9332fd42c5OnClickEvent());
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
                             key: const Key("ab65c09a49aa4a00"),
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
QForm(
                   key: const Key("a6a6bbd121314249"),
                   formId: "a6a6bbd121314249",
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
                       key: const Key("ea7f26670cc141fa"),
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
                           key: const Key("bf2d404b50d34dfd"),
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
                               key: const Key("d0d9f03191734489"),
                               fieldConfig: QInputConfig(
                                 hintText: "Search services",
                                 textInputType: "text",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "a6a6bbd121314249",
                                 fieldName: "search",
                                 style: QTextStyle(
                                   color: "primaryText",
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

      final state = context.read<ServivesListSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A18C7DC99771679B65CCB0FA432B4E);
      newMap['search'] = value;
      context.read<ServivesListSceneBloc>().add(ServivesListSceneFormInputData01A18C7DC99771679B65CCB0FA432B4EEvent(newMap));

        context.read<ServivesListSceneBloc>().add(ServivesListSceneTriggerd0d9f03191734489OnChangeEvent());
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
                               key: const Key("0c575ed3013b433f"),
                               imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/magnify.svg",
                               fit: "contain",
                               color: "#FF000000",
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
QErrorMessage(
                           key: const Key("c2c1ed9eb7754469"),
                           formId: "a6a6bbd121314249",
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
QContainer(
                   key: const Key("f6c1fb22c48e4e61"),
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
                     if (((length(context.watch<AppBloc>().state.categoryList)) ?? 0) > 0) ...[
QFlex(
                         key: const Key("3e515577f80a4bdb"),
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
                               marginTop: "auto",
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
                           QBlocSelector<AppBloc, AppState, List<AppCategoryList>>(
                             selector: (state) => state.categoryList,
                             builder: (context, value) {
                               return QRepeater(
                             key: const Key("943810d0c52e43d0"),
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
                                 repeaterId: "943810d0c52e43d0",
                                 itemCount: value.length,
                                 itemBuilder: (context, index) {
                                   final item = value[index];
                                   final item943810d0c52e43d0 = item;
                                   final index943810d0c52e43d0 = index;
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
                                         key: const Key("039362b7ec114eeb"),
                                         actions: QActions(
                                           onClick: () {
        context.read<ServivesListSceneBloc>().add(ServivesListSceneTrigger039362b7ec114eebOnClickEvent(item: item943810d0c52e43d0));
      },
                                         ),
                                         pseudoState: QPseudoState(
                                           normal: QPseudoStateStyle(
                                             decoration: QDecoration(
                                               borderColorLeft: "borderColor",
                                               borderColorRight: "borderColor",
                                               borderColorTop: "borderColor",
                                               borderColorBottom: "${((double.tryParse((index943810d0c52e43d0).toString()) ?? 0) > 1) ? '#000000' : '#cccccc'}",
                                               borderWidthTop: "${((double.tryParse((index943810d0c52e43d0).toString()) ?? 0) > 0) ? 1 : 0}",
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
                                             key: const Key("8f4d5cc8c1f74655"),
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
                                                 key: const Key("e04107b599fe4e93"),
                                                       imageUrl: "https://kuick-image-cdn.redoq.host/abode/${item943810d0c52e43d0?.icon}.svg",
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
                                             key: const Key("b3cbad84c4234809"),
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
                                                 key: const Key("b7032fe4e1bb44df"),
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
                                                     key: const Key("6ef13a8dc66c4d51"),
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
                                                         content: item943810d0c52e43d0?.name?.toString() ?? "",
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
                                                     key: const Key("c6cef35a8ccd4088"),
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
                                                         key: const Key("5b53de064b994e9f"),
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
QFlex(
                                                             key: const Key("f8b1ce2316454c32"),
                                                             pseudoState: QPseudoState(
                                                               normal: QPseudoStateStyle(
                                                                 background: QBackground(
                                                                   bgColor: "${((item943810d0c52e43d0?.is_active).toString() == (0).toString()) ? '#F4F4F4' : ((item943810d0c52e43d0?.is_active).toString() == (1).toString()) ? '#E8FAEF' : ''}",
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
                                                               QWrapper(
                                                                 child: Builder(
                                                                   builder: (context) {
                                                                     return QParagraph(
                                                                 key: const Key("898f896f25cb4da8"),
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
                                                                             color: "${((item943810d0c52e43d0?.is_active).toString() == (0).toString()) ? '#CCCCCC' : ((item943810d0c52e43d0?.is_active).toString() == (1).toString()) ? '#00C855' : ''}",
                                                                             fontFamily: "DM Sans",
                                                                             height: "1.3px",
                                                                             textAlign: "center",
                                                                             backgroundType: "solid",
                                                                           ),
                                                                           content: "${((item943810d0c52e43d0?.is_active).toString() == (0).toString()) ? 'Inactive' : ((item943810d0c52e43d0?.is_active).toString() == (1).toString()) ? 'Active' : ''}",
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
                                               ),
                                               QWrapper(
                                                 child: Builder(
                                                   builder: (context) {
                                                     return QParagraph(
                                                 key: const Key("89dac3640c614144"),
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
                                                           content: "Updated at : ${forMatDate(item943810d0c52e43d0?.updated_at, "dd-mm-yyyy HH:mm")}",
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
QContainer(
                                                 key: const Key("fac8c377cc73476f"),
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
                                                     key: const Key("6e2935e646564e72"),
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
                                           QImage(
                                             key: const Key("5c9c48e01af14b66"),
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
                         key: const Key("8ede725a04a24a45"),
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
                             key: const Key("11912e92c67a412d"),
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
                                 key: const Key("7b5875805d4b4792"),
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
                                     key: const Key("8490cd3155ae49e5"),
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
                                 key: const Key("7f0a98df930f4a01"),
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
                                 key: const Key("a91f6d7e4c5a40d4"),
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
                                     content: "No service found",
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
                                 key: const Key("64445d590b8e4ca6"),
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
                                     content: "No services found the moment. Please try again later.",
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
);
        }
      ),
    );
  }
}
