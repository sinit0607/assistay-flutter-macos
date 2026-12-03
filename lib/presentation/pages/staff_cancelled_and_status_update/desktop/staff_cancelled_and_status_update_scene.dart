import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_cancelled_and_status_update_scene/staff_cancelled_and_status_update_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/components/updates/updates.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class StaffCancelledAndStatusUpdateSceneDesktop extends StatelessWidget {

  const StaffCancelledAndStatusUpdateSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffCancelledAndStatusUpdateSceneBloc>(
      create: (context) => StaffCancelledAndStatusUpdateSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return Material(
            color: Colors.transparent,
            child: QContainer(
       key: const Key("e347d6a4436a458a"),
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
             minHeight: "400px",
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
           key: const Key("7cfad79ab2f044ea"),
           actions: QActions(
             onLoad: () {
        context.read<StaffCancelledAndStatusUpdateSceneBloc>().add(StaffCancelledAndStatusUpdateSceneTrigger7cfad79ab2f044eaOnLoadEvent());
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
               key: const Key("5a84c6bd331b435d"),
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
                   key: const Key("04f305e3710f4d03"),
                   actions: QActions(
                     onClick: () {
        context.read<StaffCancelledAndStatusUpdateSceneBloc>().add(StaffCancelledAndStatusUpdateSceneTrigger04f305e3710f4d03OnClickEvent());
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
                       key: const Key("0b65f089bce04838"),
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
                   key: const Key("6d3ba86bce6a4559"),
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
                       content: "Updates",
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
               key: const Key("baf3d3da5fae4f26"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   spacing: QSpacing(
                     paddingLeft: "auto",
                     paddingRight: "auto",
                     paddingTop: "auto",
                     paddingBottom: "auto",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "26px",
                     marginBottom: "auto",
                   ),
                   dimension: QDimension(
                     width: "auto",
                     height: "auto",
                   ),
                   textStyle: QTextStyle(
                     fontSize: "h6",
                     fontWeight: "700",
                     color: "secondaryText",
                     fontFamily: "DM Sans",
                     letterSpacing: "1px",
                     height: "1.3px",
                     textAlign: "left",
                     backgroundType: "solid",
                   ),
                   content: "TODAY",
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
               key: const Key("c0aaedacb1ea4c09"),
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
                     marginTop: "14px",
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
                 QRepeater(
                   key: const Key("02b18e6b21b34682"),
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
                   repeaterId: "02b18e6b21b34682",
                   itemCount: const [].length,
                   itemBuilder: (context, index) {
                     final item = const [][index];
                     final item02b18e6b21b34682 = item;
                     final index02b18e6b21b34682 = index;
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
                           key: const Key("d35a1eb1d5324296"),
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
                             QContainer(
                               key: const Key("9a9d5b1cded64ffa"),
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
                                 QWrapper(child: const Updates(key: Key("9a9d5b1cded64ffa"))),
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
QParagraph(
               key: const Key("673c554110a64aef"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   spacing: QSpacing(
                     paddingLeft: "auto",
                     paddingRight: "auto",
                     paddingTop: "auto",
                     paddingBottom: "auto",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "28px",
                     marginBottom: "auto",
                   ),
                   dimension: QDimension(
                     width: "auto",
                     height: "auto",
                   ),
                   textStyle: QTextStyle(
                     fontSize: "h6",
                     fontWeight: "700",
                     color: "secondaryText",
                     fontFamily: "DM Sans",
                     letterSpacing: "1px",
                     height: "1.3px",
                     textAlign: "left",
                     backgroundType: "solid",
                   ),
                   content: "YESTERDAY",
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
               key: const Key("5549c14836f94bb5"),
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
                     marginTop: "14px",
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
                 QRepeater(
                   key: const Key("3f5a1c78f173407d"),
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
                   repeaterId: "3f5a1c78f173407d",
                   itemCount: const [].length,
                   itemBuilder: (context, index) {
                     final item = const [][index];
                     final item3f5a1c78f173407d = item;
                     final index3f5a1c78f173407d = index;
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
                           key: const Key("7303953bbdbf4006"),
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
                             QContainer(
                               key: const Key("2fea1e222bc04cc7"),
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
                                 QWrapper(child: const Updates(key: Key("2fea1e222bc04cc7"))),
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
       ],
     )
          );
        }
      ),
    );
  }
}
