import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/switch_room_scene/switch_room_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_room_list.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class SwitchRoomSceneDesktop extends StatelessWidget {

  const SwitchRoomSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<SwitchRoomSceneBloc>(
      create: (context) => SwitchRoomSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<SwitchRoomSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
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
           key: const Key("5d8d661674d34a9d"),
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
               key: const Key("2f6cf1111e1647c5"),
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
                   key: const Key("8b87b491fd2144dd"),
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
                       key: const Key("d919a9e1ca694d67"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "secondaryColor",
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
                   key: const Key("e6b395a27a9b4a94"),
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
                       key: const Key("96a0121d44644691"),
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
                           content: "Switch room",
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
                       key: const Key("ae34d557d9b440b1"),
                       actions: QActions(
                         onClick: () {
        context.read<SwitchRoomSceneBloc>().add(SwitchRoomSceneTriggerae34d557d9b440b1OnClickEvent());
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
                             borderColorLeft: "border2",
                             borderColorRight: "border2",
                             borderColorTop: "border2",
                             borderColorBottom: "border2",
                             borderWidthLeft: "1px",
                             borderWidthRight: "1px",
                             borderWidthTop: "1px",
                             borderWidthBottom: "1px",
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
                           key: const Key("a79f48c962d248c4"),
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
                 QBlocSelector<AppBloc, AppState, List<AppRoomList>>(
                   selector: (state) => state.roomList,
                   builder: (context, value) {
                     return QRepeater(
                   key: const Key("f35945b5fa1b460d"),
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
                             height: "50vh",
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
                       repeaterId: "f35945b5fa1b460d",
                       itemCount: value.length,
                       itemBuilder: (context, index) {
                         final item = value[index];
                         final itemf35945b5fa1b460d = item;
                         final indexf35945b5fa1b460d = index;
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
                               key: const Key("9674343ad9ec48cd"),
                               actions: QActions(
                                 onClick: () {
        context.read<SwitchRoomSceneBloc>().add(SwitchRoomSceneTrigger9674343ad9ec48cdOnClickEvent(item: itemf35945b5fa1b460d));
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
                                   key: const Key("d4774ee98ddf4beb"),
                                   pseudoState: QPseudoState(
                                     normal: QPseudoStateStyle(
                                       background: QBackground(
                                         bgColor: "#00072436",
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
                                         borderRadiusTopLeft: "16px",
                                         borderRadiusTopRight: "16px",
                                         borderRadiusBottomLeft: "16px",
                                         borderRadiusBottomRight: "16px",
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
                                         borderRadiusTopLeft: "16px",
                                         borderRadiusTopRight: "16px",
                                         borderRadiusBottomLeft: "16px",
                                         borderRadiusBottomRight: "16px",
                                       ),
                                     ),
                                   ),
                                   children: [
QFlex(
                                       key: const Key("5bdd7ded0e944c7d"),
                                       pseudoState: QPseudoState(
                                         normal: QPseudoStateStyle(
                                           background: QBackground(
                                             bgColor: "iconBG",
                                             backgroundType: "solid",
                                             boxfit: "cover",
                                             imageRepeat: "noRepeat",
                                           ),
                                           decoration: QDecoration(
                                             borderRadiusTopLeft: "14px",
                                             borderRadiusTopRight: "14px",
                                             borderRadiusBottomLeft: "14px",
                                             borderRadiusBottomRight: "14px",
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
                                             width: "52px",
                                             height: "52px",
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
                                           key: const Key("01f1904cf21b49c3"),
                                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/bed-room.svg",
                                           fit: "contain",
                                           aspectRatio: "26:26",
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
                                                 width: "26px",
                                                 height: "26px",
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
                                       key: const Key("5af86eff8d50447a"),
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
                                         QWrapper(
                                           child: Builder(
                                             builder: (context) {
                                               return QParagraph(
                                           key: const Key("53d801115abc4457"),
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
                                                       fontWeight: "700",
                                                       color: "primaryText",
                                                       fontFamily: "DM Sans",
                                                       height: "1.3px",
                                                       textAlign: "left",
                                                       backgroundType: "solid",
                                                     ),
                                                     content: "Room ${itemf35945b5fa1b460d?.code}",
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
QParagraph(
                                           key: const Key("84a26278ca364a48"),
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
                                               content: itemf35945b5fa1b460d?.name?.toString() ?? "",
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
                         );
                       },
                     );
                   },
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
