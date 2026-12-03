import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/tan_new_demo_scene/tan_new_demo_scene_bloc.dart';

import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class TanNewDemoSceneDesktop extends StatelessWidget {

  const TanNewDemoSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<TanNewDemoSceneBloc>(
      create: (context) => TanNewDemoSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return Material(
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
           key: const Key("af373943614e4a55"),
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
             QBlocSelector<TanNewDemoSceneBloc, TanNewDemoSceneState, List<String>>(
               selector: (state) => state.list1,
               builder: (context, tabValue) {
                 return QTabBar(
                   widgetId: "21b3417397374285",
               key: const Key("21b3417397374285"),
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
                     spacing: QSpacing(
                       paddingLeft: "auto",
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
                       height: "100px",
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
                   childrenBuilder: (currentTab21b3417397374285) {
                     return List<QTab>.generate((tabValue ?? const []).length, (index21b3417397374285) {
                       final item21b3417397374285 = (tabValue ?? const [])[index21b3417397374285];
                       return
                       QTab(
                         headerChildren: [
QTabHeader(
                             key: const Key("9f6d99b40ea243e7"),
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
                                   width: "30%",
                                   height: "100%",
                                 ),
                                 textStyle: QTextStyle(
                                 ),
                                 layout: QLayout(
                                   displayType: "block",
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
                                 key: const Key("c8084b18b60e4c4b"),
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
                                       fontSize: "32px",
                                       fontWeight: "400",
                                       color: "#000000",
                                       fontFamily: "Arial",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: item21b3417397374285?.toString() ?? "",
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
                             key: const Key("df25b5679cb546ba"),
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
                                   minHeight: "300px",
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
                               QWrapper(
                                 child: Builder(
                                   builder: (context) {
                                     return QText(
                                 key: const Key("73d00d75f0a349cc"),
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
                                             fontSize: "32px",
                                             fontWeight: "400",
                                             color: "#000000",
                                             fontFamily: "Arial",
                                             textAlign: "left",
                                             backgroundType: "solid",
                                           ),
                                           content: "${((currentTab21b3417397374285).toString() == (0).toString()) ? 'abcbhhc' : 'mpt zerp'}",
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
                               QWrapper(
                                 child: Builder(
                                   builder: (context) {
                                     return QImage(
                                 key: const Key("ed8386c587eb4573"),
                                       imageUrl: "${((currentTab21b3417397374285).toString() == (0).toString()) ? 'https://cdn.pixabay.com/photo/2026/10/27/13/08/13-08-12-3_1280.jpg' : 'https://pixabay.com/images/download/x-10430189_1920.jpg'}",
                                       fit: "contain",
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
                                             minHeight: "340px",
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
                         ],
                       );
                     });
                   },
                 );
               },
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
