import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/delete_admin_settings_scene/delete_admin_settings_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/delete_admin_settings/delete_admin_settings_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/logout_button/logout_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/cancel_outline_button/cancel_outline_button.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class DeleteAdminSettingsSceneDesktop extends StatelessWidget {

  const DeleteAdminSettingsSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<DeleteAdminSettingsSceneBloc>(
      create: (context) => DeleteAdminSettingsSceneBloc(pageBloc: context.read<DeleteAdminSettingsBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<DeleteAdminSettingsBloc>.value(
      value: context.read<DeleteAdminSettingsSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<DeleteAdminSettingsSceneBloc>().effects,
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
           key: const Key("6adc1328addf4bf2"),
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
               key: const Key("f3c5e83618d94046"),
               pseudoState: QPseudoState(
                 normal: QPseudoStateStyle(
                   background: QBackground(
                     bgColor: "tertiaryColor",
                     backgroundType: "solid",
                     boxfit: "cover",
                     imageRepeat: "noRepeat",
                   ),
                   decoration: QDecoration(
                     borderColorLeft: "#808291",
                     borderColorRight: "#808291",
                     borderColorTop: "#808291",
                     borderColorBottom: "#808291",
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
                       mainAxisAlignment: "center",
                       crossAxisAlignment: "center",
                       columnGap: "20px",
                       rowGap: "20px",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       hSpace: "20px",
                       vSpace: "20px",
                     ),
                   ),
                 ),
               ),
               children: [
QContainer(
                   key: const Key("d113efc2a82b4b4e"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
                       background: QBackground(
                         bgColor: "#FFFFEDEF",
                         backgroundType: "solid",
                         boxfit: "cover",
                         imageRepeat: "noRepeat",
                       ),
                       decoration: QDecoration(
                         borderColorLeft: "#FFFF0A38",
                         borderColorRight: "#FFFF0A38",
                         borderColorTop: "#FFFF0A38",
                         borderColorBottom: "#FFFF0A38",
                         borderRadiusTopLeft: "500px",
                         borderRadiusTopRight: "500px",
                         borderRadiusBottomLeft: "500px",
                         borderRadiusBottomRight: "500px",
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
                         width: "56px",
                         height: "56px",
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
                       key: const Key("73a7a8a9f7f7495b"),
                       imageUrl: "https://kuick-image-cdn.redoq.host/abode/delete-red.svg",
                       fit: "contain",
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
                             minHeight: "auto",
                           ),
                           textStyle: QTextStyle(
                           ),
                           content: "Add Widgets Vertically",
                           fit: "contain",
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
                   key: const Key("12427e359228449d"),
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
                           mainAxisAlignment: "center",
                           crossAxisAlignment: "center",
                           columnGap: "5px",
                           rowGap: "5px",
                           flexChildGrow: "0",
                           flexChildShrink: "1",
                           flexChildOrder: "0",
                         ),
                         grid: GridProp(
                           hSpace: "5px",
                           vSpace: "5px",
                         ),
                       ),
                     ),
                   ),
                   children: [
QText(
                       key: const Key("c41ff24c911a48fa"),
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
                             fontSize: "18px",
                             fontWeight: "700",
                             color: "primaryText",
                             fontFamily: "DM Sans",
                             textAlign: "center",
                             backgroundType: "solid",
                           ),
                           content: "Delete?",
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
                       key: const Key("c32d3829e4d64d61"),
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
                             fontSize: "14px",
                             fontWeight: "400",
                             color: "#FF6B7280",
                             fontFamily: "DM Sans",
                             textAlign: "center",
                             backgroundType: "solid",
                           ),
                           content: "Are you sure you want to delete this? This action cannot be undone.",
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
                   key: const Key("122de339bf984253"),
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
                       key: const Key("6504101290fb40ed"),
                       actions: QActions(
                         onClick: () {
        context.read<DeleteAdminSettingsSceneBloc>().add(DeleteAdminSettingsSceneTrigger6504101290fb40edOnClickEvent());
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
                         QWrapper(child: LogoutButton(
                           key: const Key("6504101290fb40ed"),
                           logoutButton: context.watch<DeleteAdminSettingsBloc>().state.actionName?.toString(),
                         )),
                       ],
                     ),
                     QContainer(
                       key: const Key("a9f4a6d2f12148f0"),
                       actions: QActions(
                         onClick: () {
        context.read<DeleteAdminSettingsSceneBloc>().add(DeleteAdminSettingsSceneTriggera9f4a6d2f12148f0OnClickEvent());
      },
                       ),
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
                         QWrapper(child: const CancelOutlineButton(key: Key("a9f4a6d2f12148f0"))),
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
),
    );
        }
      ),
    );
  }
}
