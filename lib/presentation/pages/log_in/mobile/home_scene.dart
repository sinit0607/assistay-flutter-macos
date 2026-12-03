import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/home_scene/home_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/log_in/log_in_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class HomeSceneMobile extends StatelessWidget {

  const HomeSceneMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<HomeSceneBloc>(
      create: (context) => HomeSceneBloc(pageBloc: context.read<LogInBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<LogInBloc>.value(
      value: context.read<HomeSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<HomeSceneBloc>().effects,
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
case 'd5efb4f84fcc4782':
if (QFormManager().validate('d5efb4f84fcc4782')) {
context.read<HomeSceneBloc>().add(HomeSceneTriggerd5efb4f84fcc4782FormSubmitEvent());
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
             bgColor: "neutralColor",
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
           key: const Key("15fe2024fe234c87"),
           pseudoState: QPseudoState(
             normal: QPseudoStateStyle(
               background: QBackground(
                 bgColor: "primaryColor",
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
               key: const Key("6bd57622d0b74ac4"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "secondaryColor",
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
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                   ),
                 ),
               ),
               children: [
QFlex(
                   key: const Key("56c1e06afe684724"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "secondaryColor",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       spacing: QSpacing(
                         paddingLeft: "20px",
                         paddingRight: "20px",
                         paddingTop: "50px",
                         paddingBottom: "50px",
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
                       key: const Key("d2cedc0afa8c462c"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "tertiaryColor",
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
                             paddingLeft: "auto",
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
                           key: const Key("0c373d9e18004b67"),
                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/icon.svg",
                           fit: "cover",
                           aspectRatio: "35:40",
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
                                 width: "35px",
                                 height: "40px",
                                 minHeight: "auto",
                               ),
                               textStyle: QTextStyle(
                               ),
                               content: "Add Widgets Vertically",
                               fit: "cover",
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
                       key: const Key("d6fe47f7d5ba44b6"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           spacing: QSpacing(
                             paddingLeft: "auto",
                             paddingRight: "auto",
                             paddingTop: "auto",
                             paddingBottom: "auto",
                             marginLeft: "auto",
                             marginRight: "auto",
                             marginTop: "10px",
                             marginBottom: "auto",
                           ),
                           dimension: QDimension(
                             width: "100%",
                             height: "auto",
                           ),
                           textStyle: QTextStyle(
                             fontSize: "h1",
                             fontWeight: "500",
                             color: "neutralColor",
                             fontFamily: "DM Sans",
                             height: "1.1px",
                             textAlign: "left",
                             backgroundType: "solid",
                           ),
                           content: "Welcome to Assistay",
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
                       key: const Key("d171a461fcce4016"),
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
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                           ),
                         ),
                       ),
                       children: [
QParagraph(
                           key: const Key("42cef7263a114000"),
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
                                 color: "tertiaryColor",
                                 fontFamily: "DM Sans",
                                 height: "1.4px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "Log in with the username and PIN shared",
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
                           key: const Key("667561dd516443fc"),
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
                                 color: "tertiaryColor",
                                 fontFamily: "DM Sans",
                                 height: "1.4px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "by your admin",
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
                   key: const Key("c04d199447b04a10"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "neutralColor",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderRadiusTopLeft: "16px",
                         borderRadiusTopRight: "16px",
                       ),
                       spacing: QSpacing(
                         paddingLeft: "20px",
                         paddingRight: "20px",
                         paddingTop: "32px",
                         paddingBottom: "32px",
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
QForm(
                       key: const Key("d5efb4f84fcc4782"),
                       formId: "d5efb4f84fcc4782",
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
                           key: const Key("b02f409153334bac"),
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
                               key: const Key("d0e881f3afee4cea"),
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
QText(
                                   key: const Key("926cef7eeaf944f8"),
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
                                         color: "secondaryColor",
                                         fontFamily: "DM Sans",
                                         backgroundType: "solid",
                                       ),
                                       content: "Login as",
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
                               key: const Key("4c13e5c1fc704b31"),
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
                                   key: const Key("7f05177d581c49a8"),
                                   items: ["User", "Admin", "Staff"],
                                   itemValues: ["user", "admin", "staff"],
                                   validationConfig: SelectionValidationConfig(
                                     required: "false",
                                     validationStyle: QTextStyle(
                                       color: "#FFFF0000",
                                       fontSize: "12px",
                                     ),
                                   ),
                                   onChanged: (value) {
      final state = context.read<HomeSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData);
      newMap['app'] = value;
      context.read<HomeSceneBloc>().add(HomeSceneFormInputDataEvent(newMap));
},
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "placeholderColor",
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
                                         fontSize: "h4",
                                         color: "secondaryColor",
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
                                       hintText: "User",
                                       formId: "d5efb4f84fcc4782",
                                       fieldName: "app",
                                       style: QTextStyle(
                                         color: "secondaryColor",
                                         fontSize: "h4",
                                         fontFamily: "DM Sans",
                                         backgroundType: "solid",
                                       ),
                                       hintStyle: QTextStyle(
                                         color: "secondaryText",
                                         fontSize: "h4",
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
                               key: const Key("dd796fa8355c4535"),
                               formId: "d5efb4f84fcc4782",
                               fieldName: "app",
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
                                     positionAlignment: "bottomRight",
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
QContainer(
                           key: const Key("4cd97e3acd3e43c4"),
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
                               key: const Key("6084f7ce1d4746b2"),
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
                                     width: "100%",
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
QText(
                                   key: const Key("6a8bb20e5db6493b"),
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
                                         color: "secondaryColor",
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
                               ],
                             ),
QFlex(
                               key: const Key("4ffc7b921b974af0"),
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
                                   key: const Key("fa5fb7b4ba6a42a1"),
                                   fieldConfig: QInputConfig(
                                     initialValue: "admin",
                                     hintText: "aditi.sharmaa",
                                     textInputType: "email",
                                     maxLines: "1",
                                     autoValidate: "true",
                                     formId: "d5efb4f84fcc4782",
                                     fieldName: "username",
                                     style: QTextStyle(
                                       color: "primaryText",
                                       fontSize: "h4",
                                       fontWeight: "400",
                                       fontFamily: "DM Sans",
                                       backgroundType: "solid",
                                     ),
                                     hintStyle: QTextStyle(
                                       color: "secondaryText",
                                       fontSize: "h4",
                                       fontWeight: "400",
                                       fontFamily: "DMSans",
                                     ),
                                   ),
                                   validationConfig: InputValidationConfig(
                                     required: "true",
                                     requiredError: "Username is required",
                                     validationStyle: QTextStyle(
                                       color: "#FFFF0000",
                                       fontSize: "12px",
                                     ),
                                   ),
                                   onChanged: (value) {
      final state = context.read<HomeSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData);
      newMap['username'] = value;
      context.read<HomeSceneBloc>().add(HomeSceneFormInputDataEvent(newMap));
},
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "placeholderColor",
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
                                         height: "54px",
                                       ),
                                       textStyle: QTextStyle(
                                         fontSize: "h4",
                                         fontWeight: "400",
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
                               ],
                             ),
QErrorMessage(
                               key: const Key("70e0ea30012845e2"),
                               formId: "d5efb4f84fcc4782",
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
QFlex(
                           key: const Key("a8028c2666794203"),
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
QText(
                               key: const Key("aa587bf594534faa"),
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
                                     color: "secondaryColor",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "PIN",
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
                               key: const Key("28441d867b4740f3"),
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
                                     maxHeight: "auto",
                                   ),
                                   position: QPosition(
                                     positionType: "relative",
                                   ),
                                   textStyle: QTextStyle(
                                   ),
                                   content: "QInputOTP",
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
QOtpView(
                                   key: const Key("41b99f23a517496d"),
                                   otpConfig: QOtpConfig(
                                     formId: "d5efb4f84fcc4782",
                                     fieldName: "pin",
                                     autoValidate: "false",
                                     style: QTextStyle(
                                       color: "#FF000000",
                                       fontSize: "h4",
                                       fontFamily: "DM Sans",
                                       backgroundType: "solid",
                                     ),
                                     hintStyle: QTextStyle(
                                       color: "secondaryText",
                                     ),
                                     otpLength: '6',
                                     otpObscureValue: '*',
                                     otpFieldHeight: '54px',
                                     otpFieldWidth: '50px',
                                     obscure: 'true',
                                     cursorColor: '#FF000000',
                                     cursorWidth: '2',
                                     cursorAnimationDuration: '0',
                                     cursorAnimationCurve: 'linear',
                                     cursorAnimationType: 'none',
                                   ),
                                   validationConfig: InputValidationConfig(
                                     required: "false",
                                     validationStyle: QTextStyle(
                                       color: "#FFFF0000",
                                       fontSize: "12px",
                                     ),
                                   ),
                                   onChanged: (value) {
      final state = context.read<HomeSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData);
      newMap['pin'] = value;
      context.read<HomeSceneBloc>().add(HomeSceneFormInputDataEvent(newMap));
},
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "placeholderColor",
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
                                         paddingLeft: "auto",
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
                                         height: "54px",
                                         minWidth: "auto",
                                         minHeight: "auto",
                                         maxWidth: "auto",
                                         maxHeight: "auto",
                                       ),
                                       position: QPosition(
                                         positionType: "static",
                                         positionAlignment: "topLeft",
                                       ),
                                       textStyle: QTextStyle(
                                         fontSize: "h4",
                                         color: "#FF000000",
                                         fontFamily: "DM Sans",
                                         backgroundType: "solid",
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
                                     focus: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "placeholderColor",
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
                                 ),
                               ],
                             ),
                           ],
                         ),
                       ],
                     ),
                     if ((context.watch<LogInBloc>().state.isLoadingLogin).toString() == (true).toString()) ...[
QContainer(
                         key: const Key("fde23efa5b0448d5"),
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
                             key: const Key("4aeda191752347e5"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "#FF000000",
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
                               QImage(
                                 key: const Key("44f09413ce174c14"),
                                 imageUrl: "https://kuick-image-cdn.redoq.host/abode/dual-ring.gif",
                                 fit: "contain",
                                 aspectRatio: "30:30",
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
                                       width: "30px",
                                       height: "30px",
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
                     ] else ...[
QContainer(
                         key: const Key("31cebff3f2054da0"),
                         actions: QActions(
                           onClick: () {
        context.read<HomeSceneBloc>().add(HomeSceneTrigger31cebff3f2054da0OnClickEvent());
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
                           QContainer(
                             key: const Key("7a54fe8a4af4433e"),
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
                               QWrapper(child: PrimaryButton(
                                 key: const Key("7a54fe8a4af4433e"),
                                 primaryButtonName: context.watch<LogInBloc>().state.loginButton?.toString(),
                               )),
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
