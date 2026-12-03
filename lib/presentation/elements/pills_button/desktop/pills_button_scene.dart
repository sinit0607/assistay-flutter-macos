import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/pills_button_scene/pills_button_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/elements/pills_button/pills_button_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class PillsButtonSceneDesktop extends StatelessWidget {

  const PillsButtonSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<PillsButtonSceneBloc>(
      create: (context) => PillsButtonSceneBloc(),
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
           key: const Key("4a53e71e7634463b"),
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
               key: const Key("e7f53a8e9b59405e"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "${((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('pending').toString()) ? '#FFF4EC' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('accepted').toString()) ? '#E8F4FA' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('cancelled').toString()) ? '#FFEDEF' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('completed').toString()) ? '#E8FAEF' : ''}",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                   decoration: QDecoration(
                     borderRadiusTopLeft: "15px",
                     borderRadiusTopRight: "15px",
                     borderRadiusBottomLeft: "15px",
                     borderRadiusBottomRight: "15px",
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
                     width: "auto",
                     height: "24px",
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
                       columnGap: "4px",
                       rowGap: "4px",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       hSpace: "4px",
                       vSpace: "4px",
                     ),
                   ),
                 ),
               ),
               children: [
QFlex(
                   key: const Key("84ce323597834c56"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "${((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('accepted').toString()) ? '#006FC8' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('completed').toString()) ? '#00C855' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('cancelled').toString()) ? '#FF3F42' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('pending').toString()) ? '#FF8D00' : ''}",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderRadiusTopLeft: "4px",
                         borderRadiusTopRight: "4px",
                         borderRadiusBottomLeft: "4px",
                         borderRadiusBottomRight: "4px",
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
                         width: "6px",
                         height: "6px",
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
                 QWrapper(
                   child: Builder(
                     builder: (context) {
                       return QParagraph(
                   key: const Key("ecbb594baff34a57"),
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
                               fontWeight: "600",
                               color: "${((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('pending').toString()) ? '#FF8D00' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('completed').toString()) ? '#00C855' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('accepted').toString()) ? '#006FC8' : ((context.watch<PillsButtonBloc>().state.pillsButton).toString() == ('cancelled').toString()) ? '#FF3F42' : ''}",
                               fontFamily: "DM Sans",
                               height: "1.3px",
                               textAlign: "left",
                               backgroundType: "solid",
                             ),
                             content: "${(qIsSet(context.watch<PillsButtonBloc>().state.pillsButton)) ? ucWords(context.watch<PillsButtonBloc>().state.pillsButton) : 'Default'}",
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
       ],
     )
          );
        }
      ),
    );
  }
}
