import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_detail_scene/staff_request_detail_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_pending/staff_request_pending_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class StaffRequestDetailSceneDesktop extends StatelessWidget {

  const StaffRequestDetailSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffRequestDetailSceneBloc>(
      create: (context) => StaffRequestDetailSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<StaffRequestDetailSceneBloc>().effects,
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
           key: const Key("233028049e424652"),
           pseudoState: QPseudoState(
             normal: QPseudoStateStyle(
               spacing: QSpacing(
                 paddingLeft: "auto",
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
               key: const Key("84a1b880ce0f46b7"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   spacing: QSpacing(
                     paddingLeft: "20px",
                     paddingRight: "20px",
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
                     positionAlignment: "bottom",
                     bottom: "20px",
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
                   key: const Key("358921f3d9e84a47"),
                   actions: QActions(
                     onClick: () {
        context.read<StaffRequestDetailSceneBloc>().add(StaffRequestDetailSceneTrigger358921f3d9e84a47OnClickEvent());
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
                       key: const Key("358921f3d9e84a47"),
                       primaryButtonName: context.watch<StaffRequestPendingBloc>().state.acceptReqBtn?.toString(),
                     )),
                   ],
                 ),
               ],
             ),
QFlex(
               key: const Key("7a9284d700a84da3"),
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
                       crossAxisAlignment: "center",
                       columnGap: "30px",
                       rowGap: "30px",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       hSpace: "30px",
                       vSpace: "30px",
                     ),
                   ),
                 ),
               ),
               children: [
QFlex(
                   key: const Key("e7b38e399c694b54"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       spacing: QSpacing(
                         paddingLeft: "auto",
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
                       key: const Key("ef4dfbc2f86545ab"),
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
                           key: const Key("255b361869df47ce"),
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
                               key: const Key("34833685eb0b489d"),
                               actions: QActions(
                                 onClick: () {
        context.read<StaffRequestDetailSceneBloc>().add(StaffRequestDetailSceneTrigger34833685eb0b489dOnClickEvent());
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
                                   key: const Key("0136c307c07b44eb"),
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
                             QWrapper(
                               child: Builder(
                                 builder: (context) {
                                   return QParagraph(
                               key: const Key("a3c9bdb4b36746af"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                         content: "Req #${context.watch<AppBloc>().state.selectedReqDataObject?.id}",
                                         layout: QLayout(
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
                           key: const Key("41f48b4300f34631"),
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
                             QWrapper(child: PillsButton(
                               key: const Key("41f48b4300f34631"),
                               pillsButton: context.watch<AppBloc>().state.selectedReqDataObject?.status?.toString(),
                             )),
                           ],
                         ),
                       ],
                     ),
QFlex(
                       key: const Key("18bf8c3e3c5e445e"),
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
                           key: const Key("6918556c89c94b5b"),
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
                                 borderWidthBottom: "1px",
                                 borderStyleBottom: "solid",
                               ),
                               spacing: QSpacing(
                                 paddingLeft: "auto",
                                 paddingRight: "auto",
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
                               key: const Key("8867e82b57fa46a2"),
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
                                   key: const Key("88121d13ac394cc8"),
                                         imageUrl: "https://kuick-image-cdn.redoq.host/abode/${context.watch<AppBloc>().state.selectedReqDataObject?.category_icon}.svg",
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
                               key: const Key("8cf97201758843ca"),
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
                                     key: const Key("709dfed515e74d64"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                         content: appState.selectedReqDataObject?.category?.toString() ?? "",
                                         layout: QLayout(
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
                                   key: const Key("33765e66a0754ae3"),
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
                                         width: "62%",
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
QFlex(
                           key: const Key("bed3ca13cb2c4136"),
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
                               key: const Key("c0031cd252fe41d1"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "iconBG",
                                     backgroundType: "solid",
                                     boxfit: "cover",
                                     imageRepeat: "noRepeat",
                                   ),
                                   decoration: QDecoration(
                                     borderRadiusTopLeft: "8px",
                                     borderRadiusTopRight: "8px",
                                     borderRadiusBottomLeft: "8px",
                                     borderRadiusBottomRight: "8px",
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
                                     width: "32px",
                                     height: "32px",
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
                                   key: const Key("de9bf189e1b748b2"),
                                   imageUrl: "https://kuick-image-cdn.redoq.host/abode/bed5.svg",
                                   fit: "contain",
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
                               key: const Key("4b0ccd861b214446"),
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
                                   key: const Key("defcbb4adbf6465c"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       spacing: QSpacing(
                                         paddingLeft: "auto",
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
                                         fontWeight: "500",
                                         color: "secondaryText",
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
                                 QBlocSelector<AppBloc, AppState, AppState>(
                                   selector: (state) => state,
                                   builder: (context, appState) => QParagraph(
                                     key: const Key("a0b66631bcbc4742"),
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
                                           width: "100%",
                                           height: "auto",
                                         ),
                                         textStyle: QTextStyle(
                                           fontSize: "h4",
                                           fontWeight: "600",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: appState.selectedReqDataObject?.label?.toString() ?? "",
                                         layout: QLayout(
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
                           key: const Key("725e2f63fd1c4924"),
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
                               key: const Key("ff0c3fd3ad2a4661"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "iconBG",
                                     backgroundType: "solid",
                                     boxfit: "cover",
                                     imageRepeat: "noRepeat",
                                   ),
                                   decoration: QDecoration(
                                     borderRadiusTopLeft: "8px",
                                     borderRadiusTopRight: "8px",
                                     borderRadiusBottomLeft: "8px",
                                     borderRadiusBottomRight: "8px",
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
                                     width: "32px",
                                     height: "32px",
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
                                   key: const Key("21682b8f71614a37"),
                                   imageUrl: "https://kuick-image-cdn.redoq.host/abode/user5.svg",
                                   fit: "contain",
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
                               key: const Key("4396cce33e2c471a"),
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
                                   key: const Key("d1e0280c382c4c9b"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       spacing: QSpacing(
                                         paddingLeft: "auto",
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
                                         fontWeight: "500",
                                         color: "secondaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.3px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Requested by",
                                       layout: QLayout(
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
                                     key: const Key("fdb9b5b0a99c405f"),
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
                                           fontSize: "h4",
                                           fontWeight: "600",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: appState.selectedReqDataObject?.requester?.toString() ?? "",
                                         layout: QLayout(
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
                           key: const Key("c26d98f4c92740a4"),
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
                               key: const Key("5febca3436d345b7"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "iconBG",
                                     backgroundType: "solid",
                                     boxfit: "cover",
                                     imageRepeat: "noRepeat",
                                   ),
                                   decoration: QDecoration(
                                     borderRadiusTopLeft: "8px",
                                     borderRadiusTopRight: "8px",
                                     borderRadiusBottomLeft: "8px",
                                     borderRadiusBottomRight: "8px",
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
                                     width: "32px",
                                     height: "32px",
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
                                   key: const Key("88cc15028e514f96"),
                                   imageUrl: "https://kuick-image-cdn.redoq.host/abode/clock5.svg",
                                   fit: "contain",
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
                               key: const Key("6aacd31dfbe44174"),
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
                                   key: const Key("d58e9f9b20554177"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       spacing: QSpacing(
                                         paddingLeft: "auto",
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
                                         fontWeight: "500",
                                         color: "secondaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.3px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Requested at",
                                       layout: QLayout(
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
                                     key: const Key("a5ea239064e34b7f"),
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
                                           fontSize: "h4",
                                           fontWeight: "600",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: (forMatDate(string_to_date(appState.selectedReqDataObject?.created_at), "dd-mm-yyyy HH:mm"))?.toString() ?? "",
                                         layout: QLayout(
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
                       ],
                     ),
                     if (qIsSet(context.watch<AppBloc>().state.selectedReqDataObject?.note)) ...[
QFlex(
                         key: const Key("dbf213671b0f41e1"),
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
                             key: const Key("af7b47d61fa849cf"),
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
                                 key: const Key("f4251704cb464b16"),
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
                                     key: const Key("79f302e734c54727"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                           fontWeight: "700",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Note",
                                         layout: QLayout(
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
                                       key: const Key("326f70badf7f4b70"),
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
                                           content: appState.selectedReqDataObject?.note?.toString() ?? "",
                                           layout: QLayout(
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
