import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/all_requests_scene/all_requests_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_my_request_list.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/request_detail_bs/request_detail_bs.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class AllRequestsSceneDesktop extends StatelessWidget {

  const AllRequestsSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<AllRequestsSceneBloc>(
      create: (context) => AllRequestsSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<AllRequestsSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.dialog:
switch (effect.componentId) {
case '01A190D418AF7470B7D7FD249C844A35': QDialog.show(context, RequestDetailBS(), alignment: Alignment.bottomCenter); break;
default: break;
}
break;
case UiEffectKind.dismissModal: QDialog.dismiss(context); break;
default: break;
}
},
child: Material(
            color: Colors.transparent,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                QContainer(
       key: const Key("MainCanvasID"),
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
             overflowType: "visible",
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
           key: const Key("3f44e3a0bc8e4c9b"),
           pseudoState: QPseudoState(
             normal: QPseudoStateStyle(
               background: QBackground(
                 bgColor: "#00FEE4E4",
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
               key: const Key("1db176275faa41f3"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "tertiaryColor",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                   decoration: QDecoration(
                     borderRadiusTopLeft: "24px",
                     borderRadiusTopRight: "24px",
                   ),
                   spacing: QSpacing(
                     paddingLeft: "24px",
                     paddingRight: "24px",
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
                     positionType: "absolute",
                     positionAlignment: "bottom",
                     bottom: "0px",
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
                   key: const Key("7f0c57c06c194ece"),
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
                       key: const Key("f027bbeac0394701"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#FFD9D3C6",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderRadiusTopLeft: "3px",
                             borderRadiusTopRight: "3px",
                             borderRadiusBottomLeft: "3px",
                             borderRadiusBottomRight: "3px",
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
                             height: "5px",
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
                       ],
                     ),
                   ],
                 ),
QFlex(
                   key: const Key("d19d6b98c0e24a4f"),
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
QParagraph(
                       key: const Key("c7fa3e406c7f4f35"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           spacing: QSpacing(
                             paddingLeft: "auto",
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
                             fontWeight: "700",
                             color: "primaryText",
                             fontFamily: "DM Sans",
                             height: "1.3px",
                             textAlign: "left",
                             backgroundType: "solid",
                           ),
                           content: "All requests",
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
                       key: const Key("1a1ec5c35ba141cd"),
                       actions: QActions(
                         onClick: () {
        context.read<AllRequestsSceneBloc>().add(AllRequestsSceneTrigger1a1ec5c35ba141cdOnClickEvent());
      },
                       ),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#00ECE9E1",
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
                           key: const Key("3ee02116bf694f70"),
                           imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/close.svg",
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
                   ],
                 ),
QContainer(
                   key: const Key("c1a9f83f71824551"),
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
                     QTabBar(
                       widgetId: "200b9d3d58ba4206",
                       key: const Key("200b9d3d58ba4206"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           spacing: QSpacing(
                             paddingLeft: "auto",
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
                           qTabBarStyle: QTabBarStyle(
                             tabHeaderSize: "42px",
                             indicatorType: "Capsule",
                             indicatorColor: "#FF072436",
                             indicatorRadius: "100px",
                             isScrollable: "true",
                           ),
                         ),
                       ),
                       headerStyle: QPseudoStateStyle(
                         spacing: QSpacing(
                           paddingLeft: "auto",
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
                           height: "42px",
                           overflowType: "scroll",
                           scrollType: "overflow-x",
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
                       childrenBuilder: (currentTab200b9d3d58ba4206) {
                         return [
                           QTab(
                             headerChildren: [
QTabHeader(
                                 key: const Key("6e8695188cf745b5"),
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
                                       width: "auto",
                                       height: "100%",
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
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
QParagraph(
                                     key: const Key("3bf827a2bd7c4170"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                           color: "${((currentTab200b9d3d58ba4206).toString() == (0).toString()) ? '#FFFFFF' : '#1F2A24'}",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Pending 6",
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
                                 key: const Key("9cf3a36799614070"),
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
                                   QBlocSelector<AppBloc, AppState, List<AppMyRequestList>>(
                                     selector: (state) => state.myRequestList,
                                     builder: (context, value) {
                                       return QRepeater(
                                     key: const Key("d74e65236f7346c1"),
                                         pseudoState: QPseudoState(
                                           normal: QPseudoStateStyle(
                                             spacing: QSpacing(
                                               paddingLeft: "auto",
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
                                         repeaterId: "d74e65236f7346c1",
                                         itemCount: value.length,
                                         itemBuilder: (context, index) {
                                           final item = value[index];
                                           final itemd74e65236f7346c1 = item;
                                           final indexd74e65236f7346c1 = index;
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
                                                 key: const Key("ff306d2c5bce4cf8"),
                                                 actions: QActions(
                                                   onClick: () {
        context.read<AllRequestsSceneBloc>().add(AllRequestsSceneTriggerff306d2c5bce4cf8OnClickEvent(item: itemd74e65236f7346c1));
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
                                                     key: const Key("46c50ff5221a45ad"),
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
                                                     ),
                                                     children: [
QFlex(
                                                         key: const Key("d34c191fb0c241a0"),
                                                         pseudoState: QPseudoState(
                                                           normal: QPseudoStateStyle(
                                                             background: QBackground(
                                                               bgColor: "#FFECE8DD",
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
                                                           QImage(
                                                             key: const Key("acaff61202aa4447"),
                                                             imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/tshirt-crew-outline.svg",
                                                             fit: "contain",
                                                             color: "#FF8C6B36",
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
                                                                   minWidth: "auto",
                                                                   minHeight: "auto",
                                                                 ),
                                                                 textStyle: QTextStyle(
                                                                   color: "#FF8C6B36",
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
                                                         key: const Key("93e9b13d278547a7"),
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
                                                               width: "50%",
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
                                                             key: const Key("5289ad7533a942cf"),
                                                             pseudoState: QPseudoState(
                                                               normal: QPseudoStateStyle(
                                                                 spacing: QSpacing(
                                                                   paddingLeft: "auto",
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
                                                                 content: itemd74e65236f7346c1?.label?.toString() ?? "",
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
                                                             key: const Key("88b288a7efab4a3a"),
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
                                                                 content: "Cancelled by Kabir · 11:2…",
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
                                                         key: const Key("c26042e5f8994939"),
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
                                                             key: const Key("c26042e5f8994939"),
                                                             pillsButton: itemd74e65236f7346c1?.status?.toString(),
                                                           )),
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
                             ],
                           ),
                           QTab(
                             headerChildren: [
QTabHeader(
                                 key: const Key("75c3cf07a5a943cb"),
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
                                       width: "auto",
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
                                     key: const Key("02ea05f4366444d9"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                           color: "${((currentTab200b9d3d58ba4206).toString() == (1).toString()) ? '#FFFFFF' : '#1F2A24'}",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Accepted ",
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
                                 key: const Key("10eb4c24d43049cf"),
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
                                   QRepeater(
                                     key: const Key("b490d9e6d9ff47d9"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                     repeaterId: "b490d9e6d9ff47d9",
                                     itemCount: const [].length,
                                     itemBuilder: (context, index) {
                                       final item = const [][index];
                                       final itemb490d9e6d9ff47d9 = item;
                                       final indexb490d9e6d9ff47d9 = index;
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
                                             key: const Key("78a74153e8ab4ff2"),
                                             actions: QActions(
                                               onClick: () {
        context.read<AllRequestsSceneBloc>().add(AllRequestsSceneTrigger78a74153e8ab4ff2OnClickEvent());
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
                                                 key: const Key("f5e2c3402ac44c37"),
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
                                                 ),
                                                 children: [
QFlex(
                                                     key: const Key("b8e97e341bce4512"),
                                                     pseudoState: QPseudoState(
                                                       normal: QPseudoStateStyle(
                                                         background: QBackground(
                                                           bgColor: "#FFECE8DD",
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
                                                       QImage(
                                                         key: const Key("8876d95f56e14744"),
                                                         imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/tshirt-crew-outline.svg",
                                                         fit: "contain",
                                                         color: "#FF8C6B36",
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
                                                               minWidth: "auto",
                                                               minHeight: "auto",
                                                             ),
                                                             textStyle: QTextStyle(
                                                               color: "#FF8C6B36",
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
                                                     key: const Key("c73d09580f204ec5"),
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
                                                           width: "50%",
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
                                                         key: const Key("78a48ba4037e4914"),
                                                         pseudoState: QPseudoState(
                                                           normal: QPseudoStateStyle(
                                                             spacing: QSpacing(
                                                               paddingLeft: "auto",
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
                                                             content: "Laundry · Room 205",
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
                                                         key: const Key("8623014b102e423b"),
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
                                                             content: "Cancelled by Kabir · 11:2…",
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
                                                     key: const Key("1c6ac530e3d64666"),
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
                                                       QWrapper(child: const PillsButton(key: Key("1c6ac530e3d64666"))),
                                                     ],
                                                   ),
                                                 ],
                                               ),
                                             ],
                                           ),
                                         ],
                                       );
                                     },
                                   ),
                                 ],
                               ),
                             ],
                           ),
                           QTab(
                             headerChildren: [
QTabHeader(
                                 key: const Key("aa253bb398c6463e"),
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
                                       width: "auto",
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
                                     key: const Key("f4abc9bdf7874aca"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                           color: "${((currentTab200b9d3d58ba4206).toString() == (2).toString()) ? '#FFFFFF' : '#1F2A24'}",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Completed",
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
                                 key: const Key("a8838aba0a834aae"),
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
                                   QRepeater(
                                     key: const Key("15ffda27753345e0"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                     repeaterId: "15ffda27753345e0",
                                     itemCount: const [].length,
                                     itemBuilder: (context, index) {
                                       final item = const [][index];
                                       final item15ffda27753345e0 = item;
                                       final index15ffda27753345e0 = index;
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
                                             key: const Key("bf228e229958472c"),
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 spacing: QSpacing(
                                                   paddingLeft: "auto",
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
                                                 key: const Key("82e4db0c9210432f"),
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
                                                 ),
                                                 children: [
QFlex(
                                                     key: const Key("c617427fa89849a1"),
                                                     pseudoState: QPseudoState(
                                                       normal: QPseudoStateStyle(
                                                         background: QBackground(
                                                           bgColor: "#FFECE8DD",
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
                                                       QImage(
                                                         key: const Key("93181612d8ca480c"),
                                                         imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/tshirt-crew-outline.svg",
                                                         fit: "contain",
                                                         color: "#FF8C6B36",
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
                                                               minWidth: "auto",
                                                               minHeight: "auto",
                                                             ),
                                                             textStyle: QTextStyle(
                                                               color: "#FF8C6B36",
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
                                                     key: const Key("f66d3b7bbd0a4b5d"),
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
                                                           width: "50%",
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
                                                         key: const Key("18be846c21f34b36"),
                                                         pseudoState: QPseudoState(
                                                           normal: QPseudoStateStyle(
                                                             spacing: QSpacing(
                                                               paddingLeft: "auto",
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
                                                             content: "Laundry · Room 205",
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
                                                         key: const Key("c333c40cddef4136"),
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
                                                             content: "Cancelled by Kabir · 11:2…",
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
                                                     key: const Key("ec3d6e7baabe42d6"),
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
                                                       QWrapper(child: const PillsButton(key: Key("ec3d6e7baabe42d6"))),
                                                     ],
                                                   ),
                                                 ],
                                               ),
                                             ],
                                           ),
                                         ],
                                       );
                                     },
                                   ),
                                 ],
                               ),
                             ],
                           ),
                           QTab(
                             headerChildren: [
QTabHeader(
                                 key: const Key("e0a154ed03404ff9"),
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
                                       width: "auto",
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
                                     key: const Key("b477c4582a49494b"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                           color: "${((currentTab200b9d3d58ba4206).toString() == (4).toString()) ? '#FFFFFF' : '#1F2A24'}",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "Cancelled ",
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
                                 key: const Key("5a1553f1137949d8"),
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
                                   QRepeater(
                                     key: const Key("50a614b63c2646e4"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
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
                                     repeaterId: "50a614b63c2646e4",
                                     itemCount: const [].length,
                                     itemBuilder: (context, index) {
                                       final item = const [][index];
                                       final item50a614b63c2646e4 = item;
                                       final index50a614b63c2646e4 = index;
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
                                             key: const Key("945fa2f47f184505"),
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 spacing: QSpacing(
                                                   paddingLeft: "auto",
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
                                                 key: const Key("2c95bcfbc5414c7d"),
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
                                                 ),
                                                 children: [
QFlex(
                                                     key: const Key("84c11748032a47e2"),
                                                     pseudoState: QPseudoState(
                                                       normal: QPseudoStateStyle(
                                                         background: QBackground(
                                                           bgColor: "#FFECE8DD",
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
                                                       QImage(
                                                         key: const Key("86cb9e79930a4eb2"),
                                                         imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/tshirt-crew-outline.svg",
                                                         fit: "contain",
                                                         color: "#FF8C6B36",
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
                                                               minWidth: "auto",
                                                               minHeight: "auto",
                                                             ),
                                                             textStyle: QTextStyle(
                                                               color: "#FF8C6B36",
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
                                                     key: const Key("5296b61a77694a63"),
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
                                                           width: "50%",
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
                                                         key: const Key("c79df71b73f943cc"),
                                                         pseudoState: QPseudoState(
                                                           normal: QPseudoStateStyle(
                                                             spacing: QSpacing(
                                                               paddingLeft: "auto",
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
                                                             content: "Laundry · Room 205",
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
                                                         key: const Key("6315166ef4de4627"),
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
                                                             content: "Cancelled by Kabir · 11:2…",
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
                                                     key: const Key("2a5df829567f4fba"),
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
                                                       QWrapper(child: const PillsButton(key: Key("2a5df829567f4fba"))),
                                                     ],
                                                   ),
                                                 ],
                                               ),
                                             ],
                                           ),
                                         ],
                                       );
                                     },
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
              ],
            )
          ),
);
        }
      ),
    );
  }
}
