import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/components/no_notification_scene/no_notification_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class NoNotificationSceneDesktop extends StatelessWidget {

  const NoNotificationSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<NoNotificationSceneBloc>(
      create: (context) => NoNotificationSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return Material(
            color: Colors.transparent,
            child: QContainer(
       key: const Key("MainCanvasID"),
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
           key: const Key("53fa58a4cc8a452c"),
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
               key: const Key("9ff8e49205534295"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#00C9A281",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                   spacing: QSpacing(
                     paddingLeft: "40px",
                     paddingRight: "40px",
                     paddingTop: "40px",
                     paddingBottom: "40px",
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
                   key: const Key("219bd1b2be50411a"),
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
                         marginTop: "auto",
                         marginBottom: "auto",
                       ),
                       dimension: QDimension(
                         width: "320px",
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
                       key: const Key("8ed35a6386894390"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#1A8923E4",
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
                           key: const Key("c004bd58af034bf2"),
                           imageUrl: "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTQuNDU1NDkgMTMuODhMMy44ODM5MyAxMy4zOTQ0SDMuODgzOTNMNC40NTU0OSAxMy44OFpNNS4zMzQ3NiAxMS44Mzg1TDQuNTg5NTMgMTEuNzU0MUw1LjMzNDc2IDExLjgzODVaTTE4LjY2NTIgMTEuODM4NUwxOS40MTA1IDExLjc1NDFMMTguNjY1MiAxMS44Mzg1Wk0xOS41NDQ1IDEzLjg4TDIwLjExNjEgMTMuMzk0NEwxOS41NDQ1IDEzLjg4Wk0xOC4zMjA0IDguNzk0MDNMMTcuNTc1MSA4Ljg3ODQ2VjguODc4NDZMMTguMzIwNCA4Ljc5NDAzWk01LjY3OTY0IDguNzk0MDNMNi40MjQ4NyA4Ljg3ODQ2TDUuNjc5NjQgOC43OTQwM1pNMTUuNzAyMyAxOS4yNjMyQzE1Ljg0NzcgMTguODc1MyAxNS42NTExIDE4LjQ0MzEgMTUuMjYzMiAxOC4yOTc3QzE0Ljg3NTMgMTguMTUyMyAxNC40NDMxIDE4LjM0ODkgMTQuMjk3NyAxOC43MzY4TDE1LjcwMjMgMTkuMjYzMlpNOS43MDIzIDE4LjczNjhDOS41NTY5NCAxOC4zNDg5IDkuMTI0NjcgMTguMTUyMyA4LjczNjggMTguMjk3N0M4LjM0ODkzIDE4LjQ0MzEgOC4xNTIzNCAxOC44NzUzIDguMjk3NyAxOS4yNjMyTDkuNzAyMyAxOC43MzY4Wk0xOC4xNjk5IDE2LjI1SDUuODMwMTRWMTcuNzVIMTguMTY5OVYxNi4yNVpNMTcuNTc1MSA4Ljg3ODQ2TDE3LjkyIDExLjkyMjlMMTkuNDEwNSAxMS43NTQxTDE5LjA2NTYgOC43MDk2MUwxNy41NzUxIDguODc4NDZaTTYuMDc5OTkgMTEuOTIyOUw2LjQyNDg3IDguODc4NDZMNC45MzQ0IDguNzA5NjFMNC41ODk1MyAxMS43NTQxTDYuMDc5OTkgMTEuOTIyOVpNNS4wMjcwNiAxNC4zNjU3QzUuNjExNzMgMTMuNjc3NSA1Ljk3Nzc1IDEyLjgyNTUgNi4wNzk5OSAxMS45MjI5TDQuNTg5NTMgMTEuNzU0MUM0LjUyMDM4IDEyLjM2NDUgNC4yNzMyIDEyLjkzNjMgMy44ODM5MyAxMy4zOTQ0TDUuMDI3MDYgMTQuMzY1N1pNMTcuOTIgMTEuOTIyOUMxOC4wMjIzIDEyLjgyNTUgMTguMzg4MyAxMy42Nzc1IDE4Ljk3MjkgMTQuMzY1N0wyMC4xMTYxIDEzLjM5NDRDMTkuNzI2OCAxMi45MzYzIDE5LjQ3OTYgMTIuMzY0NSAxOS40MTA1IDExLjc1NDFMMTcuOTIgMTEuOTIyOVpNNS44MzAxNCAxNi4yNUM0Ljk0MzM1IDE2LjI1IDQuMzc5MjYgMTUuMTI4MSA1LjAyNzA2IDE0LjM2NTdMMy44ODM5MyAxMy4zOTQ0QzIuNDY0OTEgMTUuMDY0NyAzLjU3ODI4IDE3Ljc1IDUuODMwMTQgMTcuNzVWMTYuMjVaTTE4LjE2OTkgMTcuNzVDMjAuNDIxNyAxNy43NSAyMS41MzUxIDE1LjA2NDcgMjAuMTE2MSAxMy4zOTQ0TDE4Ljk3MjkgMTQuMzY1N0MxOS42MjA3IDE1LjEyODEgMTkuMDU2NyAxNi4yNSAxOC4xNjk5IDE2LjI1VjE3Ljc1Wk0xOS4wNjU2IDguNzA5NjFDMTguNjUwNCA1LjA0NDczIDE1LjYyNzkgMi4yNSAxMiAyLjI1VjMuNzVDMTQuODMwMiAzLjc1IDE3LjI0MTkgNS45MzY5OCAxNy41NzUxIDguODc4NDZMMTkuMDY1NiA4LjcwOTYxWk02LjQyNDg3IDguODc4NDZDNi43NTgwOCA1LjkzNjk4IDkuMTY5NzcgMy43NSAxMiAzLjc1VjIuMjVDOC4zNzIxMiAyLjI1IDUuMzQ5NTYgNS4wNDQ3MyA0LjkzNDQgOC43MDk2MUw2LjQyNDg3IDguODc4NDZaTTE0LjI5NzcgMTguNzM2OEMxMy45NzUgMTkuNTk3OSAxMy4wODQ2IDIwLjI1IDEyIDIwLjI1VjIxLjc1QzEzLjY4NTUgMjEuNzUgMTUuMTUxNiAyMC43MzI1IDE1LjcwMjMgMTkuMjYzMkwxNC4yOTc3IDE4LjczNjhaTTEyIDIwLjI1QzEwLjkxNTQgMjAuMjUgMTAuMDI1IDE5LjU5NzkgOS43MDIzIDE4LjczNjhMOC4yOTc3IDE5LjI2MzJDOC44NDgzNSAyMC43MzI1IDEwLjMxNDUgMjEuNzUgMTIgMjEuNzVWMjAuMjVaIiBmaWxsPSIjMjgzMDNGIi8+Cjwvc3ZnPgo=",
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
                       key: const Key("97af59e21d0e4a0f"),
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
                       key: const Key("05821823de054377"),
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
                           content: "No New Notifications",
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
                       key: const Key("8d9db51fda6449e2"),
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
                             fontSize: "h5",
                             fontWeight: "400",
                             color: "secondaryText",
                             fontFamily: "DM Sans",
                             height: "1.45px",
                             textAlign: "center",
                             backgroundType: "solid",
                           ),
                           content: "You don\'t have any notifications right now. Check back later\nfor updates.",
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
     )
          );
        }
      ),
    );
  }
}
