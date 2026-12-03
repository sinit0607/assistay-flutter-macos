import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/new_request_scene/new_request_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/new_request/new_request_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class NewRequestSceneDesktop extends StatelessWidget {

  const NewRequestSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NewRequestSceneBloc>(
      create: (context) => NewRequestSceneBloc(pageBloc: context.read<NewRequestBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<NewRequestBloc>.value(
      value: context.read<NewRequestSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<NewRequestSceneBloc>().effects,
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
case 'eaefd88a59a6485b':
case '5592d6a950204075':
if (QFormManager().validate('5592d6a950204075') || QFormManager().validate('eaefd88a59a6485b')) {
context.read<NewRequestSceneBloc>().add(NewRequestSceneTrigger5592d6a950204075FormSubmitEvent());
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
           key: const Key("87b12db51e5c4ed7"),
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
               key: const Key("794b39518e6b4141"),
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
                   key: const Key("1c91121aff984a62"),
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
                       key: const Key("cacb6af615e1433a"),
                       actions: QActions(
                         onClick: () {
        context.read<NewRequestSceneBloc>().add(NewRequestSceneTriggercacb6af615e1433aOnClickEvent());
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
                           key: const Key("cc301536c5e74f98"),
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
                       key: const Key("3d924d9999b344e1"),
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
                           content: "New Request",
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
                   key: const Key("a9b037d997164ff5"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "secondaryColor",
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
                         paddingLeft: "18px",
                         paddingRight: "18px",
                         paddingTop: "18px",
                         paddingBottom: "18px",
                         marginLeft: "auto",
                         marginRight: "auto",
                         marginTop: "26px",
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
                       key: const Key("3562d7bd56784d38"),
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QImage(
                           key: const Key("1fd4dd6ad9f84a6e"),
                                 imageUrl: "https://kuick-image-cdn.redoq.host/abode/${context.watch<AppBloc>().state.selectedCategory?.icon}.svg",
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
                       key: const Key("d2046729c82343d9"),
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
                             key: const Key("c3459045ec4e4202"),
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
                                   color: "neutralColor",
                                   fontFamily: "DM Sans",
                                   height: "1.3px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: appState.selectedCategory?.name?.toString() ?? "",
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
                           key: const Key("ab575ca1b78045eb"),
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
                                 color: "neutralColor",
                                 fontFamily: "DM Sans",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "Cleaning · towels · toiletries",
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
QButton(
                       key: const Key("d40ec07b617c426e"),
                       actions: QActions(
                         onClick: () {
        context.read<NewRequestSceneBloc>().add(NewRequestSceneTriggerd40ec07b617c426eOnClickEvent());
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
                             marginTop: "auto",
                             marginBottom: "auto",
                           ),
                           dimension: QDimension(
                             width: "auto",
                             height: "24px",
                             minHeight: "auto",
                           ),
                           textStyle: QTextStyle(
                             fontSize: "h6",
                             fontWeight: "700",
                             color: "neutralColor",
                             fontFamily: "DM Sans",
                             decoration: "underline",
                             backgroundType: "solid",
                           ),
                           content: "Change",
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
               key: const Key("3c6eea73fd184894"),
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
                     height: "76vh",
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
                   key: const Key("eaefd88a59a6485b"),
                   formId: "eaefd88a59a6485b",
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
                         marginBottom: "50px",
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
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                       ),
                     ),
                   ),
                   children: [
QFlex(
                       key: const Key("a697d2028f54453e"),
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
                           key: const Key("4a3adc9910d24ef8"),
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
QText(
                               key: const Key("7956d899e05841c3"),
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
                           ],
                         ),
QFlex(
                           key: const Key("d3e51c98f4c44dc4"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#FFFFFF",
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
                                   return QText(
                               key: const Key("a642e23a944640f3"),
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
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Room ${context.watch<AppBloc>().state.selectedRoom?.code} - ${context.watch<AppBloc>().state.selectedRoom?.name}",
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
QContainer(
                       key: const Key("cf407a9c6370475c"),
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
                           key: const Key("c03d8360f7a142f2"),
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
                               key: const Key("eb88ead4d25d4daf"),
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
                                     backgroundType: "solid",
                                   ),
                                   content: "Details (optional)",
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
                           key: const Key("e33944c1328e4403"),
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
                               key: const Key("28e98cf99c5e4ae7"),
                               fieldConfig: QInputConfig(
                                 hintText: "Anything staff should know…",
                                 textInputType: "text",
                                 maxLines: "1",
                                 autoValidate: "false",
                                 formId: "eaefd88a59a6485b",
                                 fieldName: "note",
                                 style: QTextStyle(
                                   color: "primaryText",
                                   fontSize: "h4",
                                   fontWeight: "400",
                                   fontFamily: "DM Sans",
                                   backgroundType: "solid",
                                 ),
                                 hintStyle: QTextStyle(
                                   color: "secondaryText",
                                   fontSize: "h5",
                                   fontWeight: "400",
                                   fontFamily: "DMSans",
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
      final state = context.read<NewRequestSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A186AB040077FABE3BC733BE9F5A72);
      newMap['note'] = value;
      context.read<NewRequestSceneBloc>().add(NewRequestSceneFormInputData01A186AB040077FABE3BC733BE9F5A72Event(newMap));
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
                           key: const Key("ac982d29cc7d43b6"),
                           formId: "eaefd88a59a6485b",
                           fieldName: "note",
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
QFlex(
                       key: const Key("44cf94ae64f44390"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           spacing: QSpacing(
                             paddingLeft: "auto",
                             paddingRight: "auto",
                             paddingTop: "16px",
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
                           widgetId: "42f28b931a4a47c3",
                           key: const Key("42f28b931a4a47c3"),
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
                               borderColorLeft: "#FFE7D3FA",
                               borderColorRight: "#FFE7D3FA",
                               borderColorTop: "#FFE7D3FA",
                               borderColorBottom: "#FFE7D3FA",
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
                           childrenBuilder: (currentTab42f28b931a4a47c3) {
                             return [
                               QTab(
                                 headerChildren: [
QTabHeader(
                                     key: const Key("75629cd111554d0e"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         background: QBackground(
                                           bgColor: "${((currentTab42f28b931a4a47c3).toString() == (0).toString()) ? '#8923E4' : '#F8F1F7'}",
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
                                           width: "50%",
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
                                         key: const Key("6273d6b02dd142ea"),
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
                                               color: "${((currentTab42f28b931a4a47c3).toString() == (0).toString()) ? '#FFFFFF' : '#C1BCC7'}",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "As soon as possible",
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
                                     key: const Key("b99ebeaeab3148ab"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
                                           paddingRight: "auto",
                                           paddingTop: "16px",
                                           paddingBottom: "40px",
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
QText(
                                         key: const Key("d28f11ecdd0f4961"),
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
                                               fontSize: "h4",
                                               fontWeight: "500",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Staff will be notified now. We\'ll update you when someone accepts.",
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
                               QTab(
                                 headerChildren: [
QTabHeader(
                                     key: const Key("7a147a3e5a2b472e"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         background: QBackground(
                                           bgColor: "${((currentTab42f28b931a4a47c3).toString() == (1).toString()) ? '#8923E4' : '#F8F1F7'}",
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
                                           width: "50%",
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
                                         key: const Key("21b39f5413534cd7"),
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
                                               color: "${((currentTab42f28b931a4a47c3).toString() == (1).toString()) ? '#FFFFFF' : '#C1BCC7'}",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Schedule",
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
                                     key: const Key("41b2737879c74562"),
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
                                         key: const Key("53c891702a5c4a77"),
                                         pseudoState: QPseudoState(
                                           normal: QPseudoStateStyle(
                                             spacing: QSpacing(
                                               paddingLeft: "auto",
                                               paddingRight: "auto",
                                               paddingTop: "auto",
                                               paddingBottom: "20px",
                                               marginLeft: "auto",
                                               marginRight: "auto",
                                               marginTop: "16px",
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
                                             key: const Key("1d1346be932b493f"),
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
                                                     direction: "Vertical",
                                                     mainAxisAlignment: "start",
                                                     crossAxisAlignment: "start",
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
QForm(
                                                 key: const Key("5592d6a950204075"),
                                                 formId: "5592d6a950204075",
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
                                                     key: const Key("82eb92aaba5a4940"),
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
                                                         key: const Key("07d893ed2475493e"),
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
                                                             key: const Key("de04ea4ed6f441d7"),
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
                                                                   backgroundType: "solid",
                                                                 ),
                                                                 content: "Date",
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
                                                         key: const Key("364a051282324f5c"),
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
                                                             key: const Key("8eed3386f6a24e45"),
                                                             fieldConfig: QInputConfig(
                                                               hintText: "dd/mm/yyyy",
                                                               textInputType: "date",
                                                               maxLines: "1",
                                                               autoValidate: "false",
                                                               formId: "5592d6a950204075",
                                                               fieldName: "text_copy1",
                                                               style: QTextStyle(
                                                                 color: "primaryText",
                                                                 fontSize: "h4",
                                                                 fontWeight: "400",
                                                                 fontFamily: "DM Sans",
                                                                 backgroundType: "solid",
                                                               ),
                                                               hintStyle: QTextStyle(
                                                                 color: "secondaryText",
                                                                 fontSize: "h5",
                                                                 fontWeight: "400",
                                                                 fontFamily: "DMSans",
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
      final state = context.read<NewRequestSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1E3E8C49E777BA61680ACE15D16BA);
      newMap['text_copy1'] = value;
      context.read<NewRequestSceneBloc>().add(NewRequestSceneFormInputData01A1E3E8C49E777BA61680ACE15D16BAEvent(newMap));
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
                                                                   borderRadiusTopLeft: "12px",
                                                                   borderRadiusTopRight: "12px",
                                                                   borderRadiusBottomLeft: "12px",
                                                                   borderRadiusBottomRight: "12px",
                                                                 ),
                                                                 spacing: QSpacing(
                                                                   paddingLeft: "35px",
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
                                                                   borderRadiusTopLeft: "12px",
                                                                   borderRadiusTopRight: "12px",
                                                                   borderRadiusBottomLeft: "12px",
                                                                   borderRadiusBottomRight: "12px",
                                                                 ),
                                                               ),
                                                             ),
                                                           ),
                                                           QImage(
                                                             key: const Key("9cc8bc56ca99471a"),
                                                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/calendar-day.png",
                                                             fit: "contain",
                                                             aspectRatio: "18:18",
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
                                                                   width: "18px",
                                                                   height: "18px",
                                                                   minHeight: "auto",
                                                                 ),
                                                                 position: QPosition(
                                                                   positionType: "absolute",
                                                                   positionAlignment: "topLeft",
                                                                   top: "18px",
                                                                   left: "10px",
                                                                 ),
                                                                 textStyle: QTextStyle(
                                                                 ),
                                                                 content: "Add Widgets Vertically",
                                                                 fit: "none",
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
                                                         key: const Key("62b3503d4f0c4853"),
                                                         formId: "5592d6a950204075",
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
                                                     key: const Key("a727959af9fe43d5"),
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
                                                         key: const Key("a935cf0abb274673"),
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
                                                             key: const Key("9f36660c42d7429c"),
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
                                                                   backgroundType: "solid",
                                                                 ),
                                                                 content: "Time",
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
                                                         key: const Key("45feecc3fded4d05"),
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
                                                             key: const Key("9b304a0a90c94820"),
                                                             fieldConfig: QInputConfig(
                                                               hintText: "12:00 AM",
                                                               textInputType: "time",
                                                               maxLines: "1",
                                                               autoValidate: "false",
                                                               formId: "5592d6a950204075",
                                                               fieldName: "text_copy1_copy",
                                                               style: QTextStyle(
                                                                 color: "primaryText",
                                                                 fontSize: "h4",
                                                                 fontWeight: "400",
                                                                 fontFamily: "DM Sans",
                                                                 backgroundType: "solid",
                                                               ),
                                                               hintStyle: QTextStyle(
                                                                 color: "secondaryText",
                                                                 fontSize: "h5",
                                                                 fontWeight: "400",
                                                                 fontFamily: "DMSans",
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
      final state = context.read<NewRequestSceneBloc>().state;
      final newMap = Map<String, dynamic>.from(state.formInputData01A1E3E8C49E777BA61680ACE15D16BA);
      newMap['text_copy1_copy'] = value;
      context.read<NewRequestSceneBloc>().add(NewRequestSceneFormInputData01A1E3E8C49E777BA61680ACE15D16BAEvent(newMap));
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
                                                                   borderRadiusTopLeft: "12px",
                                                                   borderRadiusTopRight: "12px",
                                                                   borderRadiusBottomLeft: "12px",
                                                                   borderRadiusBottomRight: "12px",
                                                                 ),
                                                                 spacing: QSpacing(
                                                                   paddingLeft: "35px",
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
                                                                   borderRadiusTopLeft: "12px",
                                                                   borderRadiusTopRight: "12px",
                                                                   borderRadiusBottomLeft: "12px",
                                                                   borderRadiusBottomRight: "12px",
                                                                 ),
                                                               ),
                                                             ),
                                                           ),
                                                           QImage(
                                                             key: const Key("e6abf329c1544802"),
                                                             imageUrl: "https://kuick-image-cdn.redoq.host/abode/clock.png",
                                                             fit: "contain",
                                                             aspectRatio: "18:18",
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
                                                                   width: "18px",
                                                                   height: "18px",
                                                                   minHeight: "auto",
                                                                 ),
                                                                 position: QPosition(
                                                                   positionType: "absolute",
                                                                   positionAlignment: "topLeft",
                                                                   top: "18px",
                                                                   left: "10px",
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
QErrorMessage(
                                                         key: const Key("ec8275a0dbdf46ea"),
                                                         formId: "5592d6a950204075",
                                                         fieldName: "text_copy1_copy",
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
                                           ),
QFlex(
                                             key: const Key("304aa0c7604d47c8"),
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
                                                   paddingLeft: "16px",
                                                   paddingRight: "16px",
                                                   paddingTop: "14px",
                                                   paddingBottom: "14px",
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
                                               QImage(
                                                 key: const Key("c14e8acddf6645fa"),
                                                 imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/calendar-blank-outline.svg",
                                                 fit: "contain",
                                                 color: "#FF8923E4",
                                                 aspectRatio: "18:18",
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
                                                       width: "18px",
                                                       height: "18px",
                                                       minWidth: "18px",
                                                       minHeight: "18px",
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
QParagraph(
                                                 key: const Key("169320a0461343a8"),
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
                                                       color: "secondaryColor",
                                                       fontFamily: "DM Sans",
                                                       height: "1.45px",
                                                       textAlign: "left",
                                                       backgroundType: "solid",
                                                     ),
                                                     content: "Scheduled for Fri, 30 Oct · 7:30 AM",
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
                             ];
                           },
                         ),
                       ],
                     ),
QFlex(
                       key: const Key("9501194999994888"),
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
                             minHeight: "100px",
                           ),
                           position: QPosition(
                             positionType: "fixed",
                             positionAlignment: "bottomLeft",
                             bottom: "0px",
                             left: "0px",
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
                         QContainer(
                           key: const Key("880235f26bc14da6"),
                           actions: QActions(
                             onClick: () {
        context.read<NewRequestSceneBloc>().add(NewRequestSceneTrigger880235f26bc14da6OnClickEvent());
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
                             QWrapper(child: PrimaryButton(
                               key: const Key("880235f26bc14da6"),
                               primaryButtonName: context.watch<NewRequestBloc>().state.submitReqBtn?.toString(),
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
     )
          ),
),
    );
        }
      ),
    );
  }
}
