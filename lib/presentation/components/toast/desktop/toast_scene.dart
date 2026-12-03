import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/components/toast_scene/toast_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class ToastSceneDesktop extends StatelessWidget {

  const ToastSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ToastSceneBloc>(
      create: (context) => ToastSceneBloc(),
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
           key: const Key("df045d7ed2bc4b5e"),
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
                 height: "auto",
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
                   direction: "Horizontal",
                   mainAxisAlignment: "center",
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
               key: const Key("0aee57c967c74052"),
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
                     width: "100%",
                     height: "auto",
                   ),
                   position: QPosition(
                     positionType: "static",
                     positionAlignment: "topLeft",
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
                   key: const Key("661c5e97418e4fde"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "${((context.watch<AppBloc>().state.toast?.status).toString() == ('success').toString()) ? '#E2FFEE' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('error').toString()) ? '#FFE8E8' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('warning').toString()) ? '#FFF5EA' : ''}",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderColorLeft: "${((context.watch<AppBloc>().state.toast?.status).toString() == ('success').toString()) ? '#69FAA5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('error').toString()) ? '#FFC5C5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('warning').toString()) ? '#FFD8A9' : ''}",
                         borderColorRight: "${((context.watch<AppBloc>().state.toast?.status).toString() == ('success').toString()) ? '#69FAA5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('error').toString()) ? '#FFC5C5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('warning').toString()) ? '#FFD8A9' : ''}",
                         borderColorTop: "${((context.watch<AppBloc>().state.toast?.status).toString() == ('success').toString()) ? '#69FAA5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('error').toString()) ? '#FFC5C5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('warning').toString()) ? '#FFD8A9' : ''}",
                         borderColorBottom: "${((context.watch<AppBloc>().state.toast?.status).toString() == ('success').toString()) ? '#69FAA5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('error').toString()) ? '#FFC5C5' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('warning').toString()) ? '#FFD8A9' : ''}",
                         borderWidthLeft: "1px",
                         borderWidthRight: "1px",
                         borderWidthTop: "1px",
                         borderWidthBottom: "1px",
                         borderRadiusTopLeft: "8px",
                         borderRadiusTopRight: "8px",
                         borderRadiusBottomLeft: "8px",
                         borderRadiusBottomRight: "8px",
                       ),
                       spacing: QSpacing(
                         paddingLeft: "15px",
                         paddingRight: "15px",
                         paddingTop: "5px",
                         paddingBottom: "5px",
                         marginLeft: "auto",
                         marginRight: "auto",
                         marginTop: "auto",
                         marginBottom: "auto",
                       ),
                       dimension: QDimension(
                         width: "90%",
                         height: "auto",
                         minHeight: "50.00px",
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
                       key: const Key("0a235f10c4694cf5"),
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
QContainer(
                           key: const Key("034b7fee98fa4a6d"),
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
                                   direction: "Vertical",
                                   mainAxisAlignment: "start",
                                   crossAxisAlignment: "start",
                                   columnGap: "2px",
                                   rowGap: "2px",
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                                 grid: GridProp(
                                   hSpace: "2px",
                                   vSpace: "2px",
                                 ),
                               ),
                             ),
                           ),
                           children: [
                             QBlocSelector<AppBloc, AppState, AppState>(
                               selector: (state) => state,
                               builder: (context, appState) => QText(
                                 key: const Key("cb296d650c8e474b"),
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
                                       color: "#FF000000",
                                       fontFamily: "DM Sans",
                                       height: "1px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: (ucWords(appState.toast?.status))?.toString() ?? "",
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
                             QBlocSelector<AppBloc, AppState, AppState>(
                               selector: (state) => state,
                               builder: (context, appState) => QText(
                                 key: const Key("0c61e3856d9d4055"),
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
                                       fontSize: "12px",
                                       fontWeight: "500",
                                       color: "#FF707070",
                                       fontFamily: "DM Sans",
                                       height: "1.1px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: appState.toast?.msg?.toString() ?? "",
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QImage(
                           key: const Key("a213140a35dd4489"),
                                 imageUrl: "${((context.watch<AppBloc>().state.toast?.status).toString() == ('success').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/success.svg' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('error').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/error.svg' : ((context.watch<AppBloc>().state.toast?.status).toString() == ('warning').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/warning.svg' : ''}",
                                 fit: "cover",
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
                                     fit: "cover",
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
