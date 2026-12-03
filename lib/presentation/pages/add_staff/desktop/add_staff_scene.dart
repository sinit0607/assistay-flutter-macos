import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff_scene/add_staff_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/add_staff_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/outline_button/outline_button.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/models/add_staff_new_category_list_array_object.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class AddStaffSceneDesktop extends StatelessWidget {

  const AddStaffSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AddStaffSceneBloc>(
      create: (context) => AddStaffSceneBloc(pageBloc: context.read<AddStaffBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<AddStaffBloc>.value(
      value: context.read<AddStaffSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<AddStaffSceneBloc>().effects,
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
case 'd8b8103706ec465c':
if (QFormManager().validate('d8b8103706ec465c')) {
context.read<AddStaffSceneBloc>().add(AddStaffSceneTriggerd8b8103706ec465cFormSubmitEvent());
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
           key: const Key("d3111296896c4dc5"),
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
               key: const Key("8b9c4574b8ae43ee"),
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
                   key: const Key("944f322bcd674805"),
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
                       key: const Key("fecb7a5e8b8142cb"),
                       actions: QActions(
                         onClick: () {
        context.read<AddStaffSceneBloc>().add(AddStaffSceneTriggerfecb7a5e8b8142cbOnClickEvent());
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
                           key: const Key("dbc6d37778b24eef"),
                           imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/chevron-left.svg",
                           fit: "contain",
                           color: "#FF1F2A24",
                           aspectRatio: "22:22",
                           actions: QActions(
                             onClick: () {
        context.read<AddStaffSceneBloc>().add(AddStaffSceneTriggerdbc6d37778b24eefOnClickEvent());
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
                       key: const Key("368b675f6f604564"),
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
                           content: "Add staffs",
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
               key: const Key("7121e73f672c4c97"),
               actions: QActions(
                 onLoad: () {
        context.read<AddStaffSceneBloc>().add(AddStaffSceneTrigger7121e73f672c4c97OnLoadEvent());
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
                     paddingTop: "60px",
                     paddingBottom: "35px",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "auto",
                     marginBottom: "auto",
                   ),
                   dimension: QDimension(
                     width: "100%",
                     height: "80vh",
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
                   key: const Key("d8b8103706ec465c"),
                   formId: "d8b8103706ec465c",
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
                       key: const Key("7de13a7432ff4593"),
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
                           key: const Key("e944653d200c41fa"),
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
                               key: const Key("fa2e6cdbe0504fdb"),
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
                               key: const Key("67d6f02ddbf042f6"),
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
                           key: const Key("2a83b72df60347bc"),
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
                               key: const Key("a1d42bf005484863"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter username",
                                 textInputType: "text",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "d8b8103706ec465c",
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
      final state = context.read<AddStaffSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7);
      newMap['username'] = value;
      context.read<AddStaffSceneBloc>().add(AddStaffSceneFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7Event(newMap));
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
                           key: const Key("0b3be16d3c4c4263"),
                           formId: "d8b8103706ec465c",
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
                       key: const Key("239c2afad8234db6"),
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
                           key: const Key("70d8365d631f4b05"),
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
                               key: const Key("94310223f37b4a73"),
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
                                   content: "Staff PIN",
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
                               key: const Key("659a2622b6ae408d"),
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
                           key: const Key("c42dca3025404fcb"),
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
                               key: const Key("e4c1951b0c524af8"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter staff PIN",
                                 textInputType: "number",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "d8b8103706ec465c",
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
      final state = context.read<AddStaffSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7);
      newMap['pin'] = value;
      context.read<AddStaffSceneBloc>().add(AddStaffSceneFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7Event(newMap));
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
                           key: const Key("1350ec1999264779"),
                           formId: "d8b8103706ec465c",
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
                       key: const Key("ecbdba3a53ba47f6"),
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
                           key: const Key("168064213555472e"),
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
                               key: const Key("b97458523794459a"),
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
                               key: const Key("3aa7a1df97504e1f"),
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
                           key: const Key("82747728f3124ed7"),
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
                               key: const Key("09ebce3c81214da4"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter display name",
                                 textInputType: "text",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "d8b8103706ec465c",
                                 fieldName: "text_copy1",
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
      final state = context.read<AddStaffSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7);
      newMap['text_copy1'] = value;
      context.read<AddStaffSceneBloc>().add(AddStaffSceneFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7Event(newMap));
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
                           key: const Key("30e3a4de78f84d38"),
                           formId: "d8b8103706ec465c",
                           fieldName: "text_copy1",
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
                       key: const Key("e4df07671bff474e"),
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
                           key: const Key("ecf8c115c6934c8a"),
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
                               key: const Key("7b0ef55e7ca3493b"),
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
                               key: const Key("0fd2923b0f774e0f"),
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
                           key: const Key("88d7fe515bb44bf4"),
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
                               key: const Key("6c070615527e43cb"),
                               fieldConfig: QInputConfig(
                                 hintText: "Enter phone number",
                                 textInputType: "number",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "d8b8103706ec465c",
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
                                 requiredError: "Enter phone number",
                                 validationStyle: QTextStyle(
                                   color: "#FFFF0000",
                                   fontSize: "12px",
                                 ),
                               ),
                               onChanged: (value) {
      final state = context.read<AddStaffSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A19CC62E467DDBA4D0DEDF28BC89C7);
      newMap['phone'] = value;
      context.read<AddStaffSceneBloc>().add(AddStaffSceneFormInputData01A19CC62E467DDBA4D0DEDF28BC89C7Event(newMap));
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
                           key: const Key("eecd43cf93824c43"),
                           formId: "d8b8103706ec465c",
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
QFlex(
                       key: const Key("1dde57e8165149e1"),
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
                           key: const Key("4c9667d60fdb456b"),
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
QText(
                               key: const Key("974281ff2bc542c3"),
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
                                     color: "#000000",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "Staff categories",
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
                               key: const Key("fc09d00ff0a84dea"),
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
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "Tag one or more",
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
                         QBlocSelector<AddStaffBloc, AddStaffState, List<AddStaffNewCategoryListArrayObject>>(
                           selector: (state) => state.newCategoryListArrayObject,
                           builder: (context, value) {
                             return QRepeater(
                           key: const Key("677ada5e13444725"),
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
                                       direction: "vertical",
                                       mainAxisAlignment: "start",
                                       crossAxisAlignment: "start",
                                       columnGap: "12px",
                                       rowGap: "12px",
                                       flexWrap: "Wrap Down",
                                       flexWrapTitle: "Left To Right",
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
                               repeaterId: "677ada5e13444725",
                               itemCount: value.length,
                               itemBuilder: (context, index) {
                                 final item = value[index];
                                 final item677ada5e13444725 = item;
                                 final index677ada5e13444725 = index;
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
                                       key: const Key("9fa24f41d4404625"),
                                       actions: QActions(
                                         onClick: () {
        context.read<AddStaffSceneBloc>().add(AddStaffSceneTrigger9fa24f41d4404625OnClickEvent(itemIndex: index677ada5e13444725));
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
                                           key: const Key("03b053d17ec64aa2"),
                                           pseudoState: QPseudoState(
                                             normal: QPseudoStateStyle(
                                               background: QBackground(
                                                 bgColor: "#ffffff",
                                                 backgroundType: "solid",
                                                 boxfit: "cover",
                                                 imageRepeat: "noRepeat",
                                               ),
                                               decoration: QDecoration(
                                                 borderColorLeft: "${((item677ada5e13444725?.is_checked).toString() == (true).toString()) ? '#8923E4' : '#E7D3FA'}",
                                                 borderColorRight: "${((item677ada5e13444725?.is_checked).toString() == (true).toString()) ? '#8923E4' : '#E7D3FA'}",
                                                 borderColorTop: "${((item677ada5e13444725?.is_checked).toString() == (true).toString()) ? '#8923E4' : '#E7D3FA'}",
                                                 borderColorBottom: "${((item677ada5e13444725?.is_checked).toString() == (true).toString()) ? '#8923E4' : '#E7D3FA'}",
                                                 borderWidthLeft: "1px",
                                                 borderWidthRight: "1px",
                                                 borderWidthTop: "1px",
                                                 borderWidthBottom: "1px",
                                                 borderStyleLeft: "solid",
                                                 borderStyleRight: "solid",
                                                 borderStyleTop: "solid",
                                                 borderStyleBottom: "solid",
                                                 borderRadiusTopLeft: "100px",
                                                 borderRadiusTopRight: "100px",
                                                 borderRadiusBottomLeft: "100px",
                                                 borderRadiusBottomRight: "100px",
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
                                               key: const Key("84ad90c60d014d82"),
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
                                                     color: "${((item677ada5e13444725?.is_checked).toString() == (true).toString()) ? '#8923E4' : '#000000'}",
                                                     fontFamily: "DM Sans",
                                                     textAlign: "left",
                                                     backgroundType: "solid",
                                                   ),
                                                   content: item677ada5e13444725?.name?.toString() ?? "",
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
                       key: const Key("429952ad55db44ae"),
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
                           key: const Key("b7c2ba18265741cc"),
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
                               key: const Key("7388630f56754731"),
                               actions: QActions(
                                 onClick: () {
        context.read<AddStaffSceneBloc>().add(AddStaffSceneTrigger7388630f56754731OnClickEvent());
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
                                 QWrapper(child: const PrimaryButton(key: Key("7388630f56754731"))),
                               ],
                             ),
                             QContainer(
                               key: const Key("d9189addbad64f71"),
                               actions: QActions(
                                 onClick: () {
        context.read<AddStaffSceneBloc>().add(AddStaffSceneTriggerd9189addbad64f71OnClickEvent());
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
                                   key: const Key("d9189addbad64f71"),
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
),
    );
        }
      ),
    );
  }
}
