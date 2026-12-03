import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/test2_scene/test2_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class Test2SceneDesktop extends StatelessWidget {

  const Test2SceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<Test2SceneBloc>(
      create: (context) => Test2SceneBloc(),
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
           key: const Key("6044488d24014dc4"),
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
                 displayType: "flex",
                 visibility: true,
                 flex: FlexProp(
                   direction: "Vertical",
                   mainAxisAlignment: "center",
                   crossAxisAlignment: "center",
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
QButton(
               key: const Key("0285109a84094565"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#FF1874DA",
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
                     width: "90%",
                     height: "45px",
                   ),
                   textStyle: QTextStyle(
                     fontSize: "12px",
                     fontWeight: "400",
                     color: "#FFFFFFFF",
                     fontFamily: "Arial",
                     backgroundType: "solid",
                   ),
                   content: "Button Text",
                   cursor: "Click",
                   layout: QLayout(
                     displayType: "block",
                     visibility: true,
                     cursor: "Click",
                     flex: FlexProp(
                       direction: "vertical",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                   ),
                 ),
                 hover: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#FF0E3E73",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                 ),
               ),
             ),
             QContainer(
               key: const Key("6a993cbc26874ee4"),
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
                 QWrapper(child: const PrimaryButton(key: Key("6a993cbc26874ee4"))),
               ],
             ),
QFlex(
               key: const Key("05f6d07179f44e2b"),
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
                     minHeight: "100px",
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
                   key: const Key("9a9b19bb89d0461f"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "#FFDFD3E5",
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
                         width: "50px",
                         height: "1px",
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
