import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_user_scene/add_user_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/outline_button/outline_button.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class AddUserSceneDesktop extends StatelessWidget {

  const AddUserSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AddUserSceneBloc>(
      create: (context) => AddUserSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<AddUserSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.toast:
switch (effect.componentId) {
case '01A187BA0501768FB4F22B7010E83351': QToast.show(context, Toast(), duration: const Duration(milliseconds: 3000), stacking: 'stack', maxVisible: 3, type: qToastTypeFromName('success')); break;
default: break;
}
break;
case UiEffectKind.formSubmit:
switch (effect.payload['formId']) {
case '6535c92aa56c4915':
if (QFormManager().validate('6535c92aa56c4915')) {
context.read<AddUserSceneBloc>().add(AddUserSceneTrigger6535c92aa56c4915FormSubmitEvent());
}
break;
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
           key: const Key("5081069940eb4181"),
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
                 overflowType: "scroll",
                 scrollType: "overflow-y",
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
               key: const Key("d804fae9a10f4e4a"),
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
                   key: const Key("8197515b3ae14673"),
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
                       key: const Key("86961935959d4ca5"),
                       actions: QActions(
                         onClick: () {
        context.read<AddUserSceneBloc>().add(AddUserSceneTrigger86961935959d4ca5OnClickEvent());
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
                           key: const Key("ed131248aaf54f86"),
                           imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-left.svg",
                           fit: "contain",
                           color: "#FF1F2A24",
                           aspectRatio: "22:22",
                           actions: QActions(
                             onClick: () {
        context.read<AddUserSceneBloc>().add(AddUserSceneTriggered131248aaf54f86OnClickEvent());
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
                       key: const Key("b19ae78fafb045ba"),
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
                           content: "Add user",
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
               key: const Key("3610b4bfa1fb454f"),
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
                     paddingTop: "60px",
                     paddingBottom: "35px",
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
QForm(
                   key: const Key("6535c92aa56c4915"),
                   formId: "6535c92aa56c4915",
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
                         minHeight: "auto",
                         overflowType: "scroll",
                         scrollType: "overflow-y",
                       ),
                       textStyle: QTextStyle(
                       ),
                       content: "Form",
                       layout: QLayout(
                         displayType: "flex",
                         visibility: true,
                         flex: FlexProp(
                           direction: "Vertical",
                           mainAxisAlignment: "start",
                           crossAxisAlignment: "start",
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
QContainer(
                       key: const Key("c57ffe7747154338"),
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
                       children: [
QFlex(
                           key: const Key("195b4ea3b2094d53"),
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
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QText(
                               key: const Key("58b598ab467f4a3c"),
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
                                     color: "#FF1D1B19",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   content: "Username",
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
QText(
                               key: const Key("3f770090993b45c2"),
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
                                     fontWeight: "400",
                                     color: "#FFE50000",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "*",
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
                           key: const Key("ccb64b94ba884259"),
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
                               key: const Key("88996626224a4f6d"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter username",
                                 textInputType: "text",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "6535c92aa56c4915",
                                 fieldName: "username",
                                 style: QTextStyle(
                                   color: "#FF1D1B19",
                                   fontSize: "16px",
                                   fontFamily: "DM Sans",
                                   backgroundType: "solid",
                                 ),
                                 hintStyle: QTextStyle(
                                   color: "#FFA8A4A0",
                                   fontSize: "16px",
                                   fontWeight: "400",
                                   fontFamily: "DMSans",
                                 ),
                               ),
                               validationConfig: InputValidationConfig(
                                 required: "true",
                                 requiredError: "Enter a username",
                                 validationStyle: QTextStyle(
                                   color: "#FFFF0000",
                                   fontSize: "12px",
                                 ),
                               ),
                               onChanged: (value) {
      final state = context.read<AddUserSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1A1A3A59F703B8D7AAF374599F105);
      newMap['username'] = value;
      context.read<AddUserSceneBloc>().add(AddUserSceneFormInputData01A1A1A3A59F703B8D7AAF374599F105Event(newMap));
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
                                     paddingLeft: "10px",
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
                                   textStyle: QTextStyle(
                                     fontSize: "16px",
                                     color: "#FF1D1B19",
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
                           ],
                         ),
QErrorMessage(
                           key: const Key("d629db1a9ebf468f"),
                           formId: "6535c92aa56c4915",
                           fieldName: "username",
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
                                 fontSize: "10px",
                                 fontWeight: "400",
                                 color: "#FF0000",
                                 fontFamily: "DM Sans",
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
QContainer(
                       key: const Key("16c11f64fb9d4b0a"),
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
                       children: [
QFlex(
                           key: const Key("3f10cd276e7d45c9"),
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
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QText(
                               key: const Key("a78401bd3b7f43ca"),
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
                                     color: "#FF1D1B19",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   content: "User PIN",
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
QText(
                               key: const Key("4e84ab0808684d4b"),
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
                                     fontWeight: "400",
                                     color: "#FFE50000",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "*",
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
                           key: const Key("bdcfaea964744c1b"),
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
                               key: const Key("20aecb25baf74416"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter PIN",
                                 textInputType: "number",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "6535c92aa56c4915",
                                 fieldName: "pin",
                                 style: QTextStyle(
                                   color: "#FF1D1B19",
                                   fontSize: "16px",
                                   fontFamily: "DM Sans",
                                   backgroundType: "solid",
                                 ),
                                 hintStyle: QTextStyle(
                                   color: "#FFA8A4A0",
                                   fontSize: "16px",
                                   fontWeight: "400",
                                   fontFamily: "DMSans",
                                 ),
                               ),
                               validationConfig: InputValidationConfig(
                                 required: "false",
                                 maxLength: "6",
                                 maxLengthError: "PIN must be 6 digits",
                                 validationStyle: QTextStyle(
                                   color: "#FFFF0000",
                                   fontSize: "12px",
                                 ),
                               ),
                               onChanged: (value) {
      final state = context.read<AddUserSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1A1A3A59F703B8D7AAF374599F105);
      newMap['pin'] = value;
      context.read<AddUserSceneBloc>().add(AddUserSceneFormInputData01A1A1A3A59F703B8D7AAF374599F105Event(newMap));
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
                                     paddingLeft: "10px",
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
                                   textStyle: QTextStyle(
                                     fontSize: "16px",
                                     color: "#FF1D1B19",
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
                           ],
                         ),
QErrorMessage(
                           key: const Key("1ac593c99fc44139"),
                           formId: "6535c92aa56c4915",
                           fieldName: "pin",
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
                                 fontSize: "10px",
                                 fontWeight: "400",
                                 color: "#FF0000",
                                 fontFamily: "DM Sans",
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
QContainer(
                       key: const Key("5510f9371d894f5d"),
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
                       children: [
QFlex(
                           key: const Key("806a0c3c333941d0"),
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
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QText(
                               key: const Key("bbbbd651336a43ad"),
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
                                     color: "#FF1D1B19",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   content: "Display name",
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
QText(
                               key: const Key("6518cc69c87545bf"),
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
                                     fontWeight: "400",
                                     color: "#FFE50000",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "*",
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
                           key: const Key("497813f4a4ac4874"),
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
                               key: const Key("edfdccb2303b4e08"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter display name",
                                 textInputType: "text",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "6535c92aa56c4915",
                                 fieldName: "displayname",
                                 style: QTextStyle(
                                   color: "#FF1D1B19",
                                   fontSize: "16px",
                                   fontFamily: "DM Sans",
                                   backgroundType: "solid",
                                 ),
                                 hintStyle: QTextStyle(
                                   color: "#FFA8A4A0",
                                   fontSize: "16px",
                                   fontWeight: "400",
                                   fontFamily: "DMSans",
                                 ),
                               ),
                               validationConfig: InputValidationConfig(
                                 required: "true",
                                 requiredError: "Enter a display name",
                                 validationStyle: QTextStyle(
                                   color: "#FFFF0000",
                                   fontSize: "12px",
                                 ),
                               ),
                               onChanged: (value) {
      final state = context.read<AddUserSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1A1A3A59F703B8D7AAF374599F105);
      newMap['displayname'] = value;
      context.read<AddUserSceneBloc>().add(AddUserSceneFormInputData01A1A1A3A59F703B8D7AAF374599F105Event(newMap));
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
                                     paddingLeft: "10px",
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
                                   textStyle: QTextStyle(
                                     fontSize: "16px",
                                     color: "#FF1D1B19",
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
                           ],
                         ),
QErrorMessage(
                           key: const Key("a10cefe69ad844d7"),
                           formId: "6535c92aa56c4915",
                           fieldName: "displayname",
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
                                 fontSize: "10px",
                                 fontWeight: "400",
                                 color: "#FF0000",
                                 fontFamily: "DM Sans",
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
QContainer(
                       key: const Key("209da76a8ace461e"),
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
                       children: [
QFlex(
                           key: const Key("b5a3abb70a4b4f58"),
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
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                               ),
                             ),
                           ),
                           children: [
QText(
                               key: const Key("1285a7d46ddd4316"),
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
                                     color: "#FF1D1B19",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   content: "Phone number",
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
QText(
                               key: const Key("92dd5739069b4a95"),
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
                                     fontWeight: "400",
                                     color: "#FFE50000",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "*",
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
                           key: const Key("ee01e2aff99a4dc4"),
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
                               key: const Key("cb47068b5062439d"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter phone number",
                                 textInputType: "number",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "6535c92aa56c4915",
                                 fieldName: "phone",
                                 style: QTextStyle(
                                   color: "#FF1D1B19",
                                   fontSize: "16px",
                                   fontFamily: "DM Sans",
                                   backgroundType: "solid",
                                 ),
                                 hintStyle: QTextStyle(
                                   color: "#FFA8A4A0",
                                   fontSize: "16px",
                                   fontWeight: "400",
                                   fontFamily: "DMSans",
                                 ),
                               ),
                               validationConfig: InputValidationConfig(
                                 required: "true",
                                 requiredError: "Enter a phone number",
                                 validationStyle: QTextStyle(
                                   color: "#FFFF0000",
                                   fontSize: "12px",
                                 ),
                               ),
                               onChanged: (value) {
      final state = context.read<AddUserSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1A1A3A59F703B8D7AAF374599F105);
      newMap['phone'] = value;
      context.read<AddUserSceneBloc>().add(AddUserSceneFormInputData01A1A1A3A59F703B8D7AAF374599F105Event(newMap));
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
                                     paddingLeft: "10px",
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
                                   textStyle: QTextStyle(
                                     fontSize: "16px",
                                     color: "#FF1D1B19",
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
                           ],
                         ),
QErrorMessage(
                           key: const Key("37f2de1b0c3b491c"),
                           formId: "6535c92aa56c4915",
                           fieldName: "phone",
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
                                 fontSize: "10px",
                                 fontWeight: "400",
                                 color: "#FF0000",
                                 fontFamily: "DM Sans",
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
QErrorMessage(
                       key: const Key("e47e81936c4e4c89"),
                       formId: "6535c92aa56c4915",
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
                             fontSize: "14px",
                             fontWeight: "400",
                             color: "#FF0000",
                             fontFamily: "DM Sans",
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
QContainer(
                       key: const Key("813a702f3dec4a11"),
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
                           content: "dropdown",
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
                           key: const Key("5adc4eb43d454cbb"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               spacing: QSpacing(
                                 paddingLeft: "auto",
                                 paddingRight: "auto",
                                 paddingTop: "auto",
                                 paddingBottom: "10px",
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
                           ),
                           children: [
QText(
                               key: const Key("a46f7f20bf9848fe"),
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
                                     color: "#FF1D1B19",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   content: "Role",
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
QText(
                               key: const Key("d14095379a634932"),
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
                                     fontWeight: "400",
                                     color: "#FFE50000",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "*",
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
                           key: const Key("5db3e292784b4998"),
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
QDropdown(
                               key: const Key("90f164858df14c46"),
                               items: ["User", "Admin"],
                               itemValues: ["user", "admin"],
                               validationConfig: SelectionValidationConfig(
                                 required: "true",
                                 requiredError: "Select a role",
                                 validationStyle: QTextStyle(
                                   color: "#FFFF0000",
                                   fontSize: "12px",
                                 ),
                               ),
                               onChanged: (value) {
      final state = context.read<AddUserSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1A1A3A59F703B8D7AAF374599F105);
      newMap['role'] = value;
      context.read<AddUserSceneBloc>().add(AddUserSceneFormInputData01A1A1A3A59F703B8D7AAF374599F105Event(newMap));
},
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "#FFFFFF",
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
                                     paddingLeft: "10px",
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
                                     height: "54.00px",
                                   ),
                                   textStyle: QTextStyle(
                                     fontSize: "16px",
                                     color: "#FF1D1B19",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   content: "dropdown",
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
                                 qDropdownConfig: QDropdownConfig(
                                   selectedValue: "user",
                                   hintText: "Select a role",
                                   formId: "6535c92aa56c4915",
                                   fieldName: "role",
                                   style: QTextStyle(
                                     color: "#FF1D1B19",
                                     fontSize: "16px",
                                     fontFamily: "DM Sans",
                                     backgroundType: "solid",
                                   ),
                                   hintStyle: QTextStyle(
                                     color: "#A8A4A0",
                                     fontSize: "16px",
                                     fontFamily: "DM Sans",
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
                           ],
                         ),
QErrorMessage(
                           key: const Key("d0f6f604e5e94ea1"),
                           formId: "6535c92aa56c4915",
                           fieldName: "role",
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
                                 fontSize: "10px",
                                 fontWeight: "400",
                                 color: "#FF0000",
                                 fontFamily: "DM Sans",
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
QFlex(
                       key: const Key("627035007ca94348"),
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
                           key: const Key("f86322529f1c4c74"),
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
                               ),
                               position: QPosition(
                                 positionType: "fixed",
                                 positionAlignment: "bottomLeft",
                                 bottom: "20px",
                                 left: "0px",
                               ),
                               textStyle: QTextStyle(
                               ),
                               layout: QLayout(
                                 displayType: "flex",
                                 visibility: true,
                                 flex: FlexProp(
                                   direction: "Vertical",
                                   mainAxisAlignment: "center",
                                   crossAxisAlignment: "center",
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
                             QContainer(
                               key: const Key("39ca292696024672"),
                               actions: QActions(
                                 onClick: () {
        context.read<AddUserSceneBloc>().add(AddUserSceneTrigger39ca292696024672OnClickEvent());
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
                                     paddingLeft: "auto",
                                     paddingRight: "auto",
                                     paddingTop: "auto",
                                     paddingBottom: "auto",
                                     marginLeft: "auto",
                                     marginRight: "auto",
                                     marginTop: "auto",
                                     marginBottom: "auto",
                                   ),
                                   dimension: QDimension(
                                     width: "90%",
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
                                 QWrapper(child: const PrimaryButton(key: Key("39ca292696024672"))),
                               ],
                             ),
                             QContainer(
                               key: const Key("7dd72fa7ecdb4422"),
                               actions: QActions(
                                 onClick: () {
        context.read<AddUserSceneBloc>().add(AddUserSceneTrigger7dd72fa7ecdb4422OnClickEvent());
      },
                               ),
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
                                     width: "90%",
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
                                   key: const Key("7dd72fa7ecdb4422"),
                                   cancelRequest: context.watch<AppBloc>().state.cancelBtn?.toString(),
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
