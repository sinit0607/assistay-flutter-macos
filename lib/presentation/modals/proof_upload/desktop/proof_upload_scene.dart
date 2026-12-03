import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/proof_upload_scene/proof_upload_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class ProofUploadSceneDesktop extends StatelessWidget {

  const ProofUploadSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ProofUploadSceneBloc>(
      create: (context) => ProofUploadSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<ProofUploadSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.toast:
switch (effect.componentId) {
case '01A187BA0501768FB4F22B7010E83351': QToast.show(context, Toast(), duration: const Duration(milliseconds: 3000), stacking: 'stack', maxVisible: 3, type: qToastTypeFromName('success')); break;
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
           key: const Key("e13dfd72ac0d4733"),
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
               key: const Key("42f5de242e234363"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "#FFFFFFFF",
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
                     height: "30vh",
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
                   key: const Key("8c84e43646234643"),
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
                       key: const Key("eebe0de368014a8f"),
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
                   key: const Key("e0dd6bc1847b42e2"),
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
                       key: const Key("009b59ebde784f82"),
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
                           content: "Choose an options",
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
                       key: const Key("4e158a95454a4cbb"),
                       actions: QActions(
                         onClick: () {
        context.read<ProofUploadSceneBloc>().add(ProofUploadSceneTrigger4e158a95454a4cbbOnClickEvent());
      },
                       ),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "tertiaryColor",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           decoration: QDecoration(
                             borderColorLeft: "#E8E3D9",
                             borderColorRight: "#E8E3D9",
                             borderColorTop: "#E8E3D9",
                             borderColorBottom: "#E8E3D9",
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
                           key: const Key("ca36f74df0e44dc5"),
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
QFlex(
                   key: const Key("3dfc9d388b6342c1"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       decoration: QDecoration(
                         borderColorLeft: "#E8E3D9",
                         borderColorRight: "#E8E3D9",
                         borderColorTop: "#E8E3D9",
                         borderColorBottom: "#E8E3D9",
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
                         marginTop: "20px",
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
                       animation: [
                         QAnimationWidget(
                           animationType: "none",
                           duration: "1",
                           durationUnit: "s",
                           delay: "1000",
                           delayUnit: "ms",
                           iterationCount: "1",
                           direction: "normal",
                           fillMode: "linear",
                           isReversed: false,
                           minValue: "0",
                           maxValue: "1",
                           curve: "linear",
                         ),
                       ],
                     ),
                   ),
                   children: [
QFlex(
                       key: const Key("2262ca7efbbb49bd"),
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
                               direction: "Horizontal",
                               mainAxisAlignment: "spaceBetween",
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
                           key: const Key("b141a0a258024094"),
                           actions: QActions(
                             onClick: () {
        context.read<ProofUploadSceneBloc>().add(ProofUploadSceneTriggerb141a0a258024094OnClickEvent());
      },
                           ),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "iconBG",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
                                 borderColorLeft: "#E8E3D9",
                                 borderColorRight: "#E8E3D9",
                                 borderColorTop: "#E8E3D9",
                                 borderColorBottom: "#E8E3D9",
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
                                 width: "48%",
                                 height: "100px",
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
                             QImage(
                               key: const Key("502030a9b22d4869"),
                               imageUrl: "https://kuick-image-cdn.redoq.host/abode/film.png",
                               fit: "contain",
                               aspectRatio: "30:30",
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
                                     width: "30px",
                                     height: "30px",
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
QText(
                               key: const Key("baeff12109f04532"),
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
                                   content: "Gallery",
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
                           key: const Key("74496fd4f4354245"),
                           actions: QActions(
                             onClick: () {
        context.read<ProofUploadSceneBloc>().add(ProofUploadSceneTrigger74496fd4f4354245OnClickEvent());
      },
                           ),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "iconBG",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
                                 borderColorLeft: "#E8E3D9",
                                 borderColorRight: "#E8E3D9",
                                 borderColorTop: "#E8E3D9",
                                 borderColorBottom: "#E8E3D9",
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
                                 width: "48%",
                                 height: "100px",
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
                             QImage(
                               key: const Key("95bdb5fed6a24d73"),
                               imageUrl: "https://kuick-image-cdn.redoq.host/abode/video12.svg",
                               fit: "contain",
                               aspectRatio: "30:30",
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
                                     width: "30px",
                                     height: "30px",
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
QText(
                               key: const Key("9158f8d985384280"),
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
                                   content: "Camera",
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
