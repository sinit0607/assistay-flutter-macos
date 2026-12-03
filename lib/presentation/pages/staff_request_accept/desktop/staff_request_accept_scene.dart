import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_accept_scene/staff_request_accept_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_accept/staff_request_accept_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_file_upload_res_data.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload_record/proof_upload_record.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload_photo/proof_upload_photo.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/image_display/image_display.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/video_show/video_show.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/audio_play/audio_play.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload/proof_upload.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/logout/logout.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/image_display/image_display_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/video_show/video_show_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/audio_play/audio_play_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class StaffRequestAcceptSceneDesktop extends StatelessWidget {

  const StaffRequestAcceptSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffRequestAcceptSceneBloc>(
      create: (context) => StaffRequestAcceptSceneBloc(pageBloc: context.read<StaffRequestAcceptBloc>()),
      child: Builder(
        builder: (context) {
          
          return BlocProvider<StaffRequestAcceptBloc>.value(
      value: context.read<StaffRequestAcceptSceneBloc>().pageBloc,
      child: QEffectListener(
effects: context.read<StaffRequestAcceptSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.toast:
switch (effect.componentId) {
case '01A187BA0501768FB4F22B7010E83351': QToast.show(context, Toast(), duration: const Duration(milliseconds: 3000), stacking: 'stack', maxVisible: 3, type: qToastTypeFromName('success')); break;
default: break;
}
break;
case UiEffectKind.dialog:
switch (effect.componentId) {
case '01A1D54583B17D33AB28B5AA5E8253C2':
QDialog.show(context, BlocProvider<ImageDisplayBloc>.value(
value: ImageDisplayBloc()
..add(ImageDisplayLinkEvent((effect.payload['link'] as String?) ?? ''))
..add(ImageDisplayImageFileNameEvent((effect.payload['imageFileName'] as String?) ?? '')),
child: ImageDisplay(),
));
break;
case '01A1D5500E81715B96FB44D24CC3E296':
QDialog.show(context, BlocProvider<VideoShowBloc>.value(
value: VideoShowBloc()
..add(VideoShowUrlEvent((effect.payload['url'] as String?) ?? ''))
..add(VideoShowVideoFileNameEvent((effect.payload['videoFileName'] as String?) ?? '')),
child: VideoShow(),
));
break;
case '01A1D55499907044AD097FF7CC740251':
QDialog.show(context, BlocProvider<AudioPlayBloc>.value(
value: AudioPlayBloc()
..add(AudioPlayUrlEvent((effect.payload['url'] as String?) ?? ''))
..add(AudioPlayAudioFileNameEvent((effect.payload['audioFileName'] as String?) ?? '')),
child: AudioPlay(),
));
break;
case '01A18C3D6B7A79F5AD3122B58F2A8974': QDialog.show(context, Logout()); break;
default: break;
}
break;
case UiEffectKind.bottomSheet:
switch (effect.componentId) {
case '01A1B067E3C67F2A931A1902E70C7EEF': QBottomSheet.show(context, ProofUploadRecord()); break;
case '01A1B052C55474539E3EBD4408B0B4D7': QBottomSheet.show(context, ProofUploadPhoto()); break;
case '01A1AF7371687C22B27BBEA423CCF2CD': QBottomSheet.show(context, ProofUpload()); break;
default: break;
}
break;
default: break;
}
},
child: Material(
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
           key: const Key("2678c449fcef448d"),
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
               key: const Key("66572b4fe2a54bac"),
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
                     paddingTop: "60px",
                     paddingBottom: "20px",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "auto",
                     marginBottom: "auto",
                   ),
                   dimension: QDimension(
                     width: "100%",
                     height: "92vh",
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
                       crossAxisAlignment: "center",
                       columnGap: "30px",
                       rowGap: "30px",
                       flexChildGrow: "0",
                       flexChildShrink: "1",
                       flexChildOrder: "0",
                     ),
                     grid: GridProp(
                       hSpace: "30px",
                       vSpace: "30px",
                     ),
                   ),
                 ),
               ),
               children: [
QFlex(
                   key: const Key("b9ec863ab42a4404"),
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
                       key: const Key("12021698c1a542fc"),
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
                           position: QPosition(
                             positionType: "fixed",
                             positionAlignment: "topLeft",
                             top: "0px",
                             left: "0px",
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
                           key: const Key("6d176c4fe5a9497d"),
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
                               key: const Key("f959dceac3e4401e"),
                               actions: QActions(
                                 onClick: () {
        context.read<StaffRequestAcceptSceneBloc>().add(StaffRequestAcceptSceneTriggerf959dceac3e4401eOnClickEvent());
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
                                     borderColorLeft: "border2",
                                     borderColorRight: "border2",
                                     borderColorTop: "border2",
                                     borderColorBottom: "border2",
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
                                   key: const Key("9534d8b3c6c949e0"),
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
                             QWrapper(
                               child: Builder(
                                 builder: (context) {
                                   return QParagraph(
                               key: const Key("477a040e24ef4583"),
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
                                         content: "Req #${context.watch<AppBloc>().state.selectedReqDataObject?.id}",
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
                         QContainer(
                           key: const Key("e03e5ab5cbf74787"),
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
                               key: const Key("e03e5ab5cbf74787"),
                               pillsButton: context.watch<AppBloc>().state.selectedReqDataObject?.status?.toString(),
                             )),
                           ],
                         ),
                       ],
                     ),
QFlex(
                       key: const Key("794f97f0acc94ed8"),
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
                             marginTop: "26px",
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
                           key: const Key("bb48321971dc42c6"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "#00000000",
                                 backgroundType: "solid",
                                 boxfit: "cover",
                                 imageRepeat: "noRepeat",
                               ),
                               decoration: QDecoration(
                                 borderColorBottom: "borderColor",
                                 borderWidthBottom: "1px",
                                 borderStyleBottom: "solid",
                               ),
                               spacing: QSpacing(
                                 paddingLeft: "auto",
                                 paddingRight: "auto",
                                 paddingTop: "4px",
                                 paddingBottom: "18px",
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
                               key: const Key("b206e1bf9b0b42ad"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "iconBG",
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
                                     width: "44px",
                                     height: "44px",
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
                                 QWrapper(
                                   child: Builder(
                                     builder: (context) {
                                       return QImage(
                                   key: const Key("16f1e8967fc44d87"),
                                         imageUrl: "https://kuick-image-cdn.redoq.host/abode/${context.watch<AppBloc>().state.selectedReqDataObject?.category_icon}.svg",
                                         fit: "contain",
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
                                       );
                                     },
                                   ),
                                 ),
                               ],
                             ),
QFlex(
                               key: const Key("7452b12365a14787"),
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
                                 QBlocSelector<AppBloc, AppState, AppState>(
                                   selector: (state) => state,
                                   builder: (context, appState) => QParagraph(
                                     key: const Key("91832db041874eaf"),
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
                                           fontWeight: "700",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: appState.selectedReqDataObject?.category?.toString() ?? "",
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
                                   builder: (context, appState) => QParagraph(
                                     key: const Key("34f0d479f56846c2"),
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
                                           width: "62%",
                                           height: "auto",
                                         ),
                                         textStyle: QTextStyle(
                                           fontSize: "h5",
                                           fontWeight: "400",
                                           color: "secondaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: appState.selectedReqDataObject?.label?.toString() ?? "",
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
                           ],
                         ),
QFlex(
                           key: const Key("0306e0a3770d4259"),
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
                           ),
                           children: [
QFlex(
                               key: const Key("34d8051c58b848d2"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "iconBG",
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
                                     width: "32px",
                                     height: "32px",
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
                                   key: const Key("60df9d1221fb425e"),
                                   imageUrl: "https://kuick-image-cdn.redoq.host/abode/bed5.svg",
                                   fit: "contain",
                                   aspectRatio: "16:16",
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
                                         width: "16px",
                                         height: "16px",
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
                               key: const Key("fed67d3abeb4458d"),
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
                                       mainAxisAlignment: "center",
                                       crossAxisAlignment: "start",
                                       flexWrapTitle: "Left To Right",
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
                                   key: const Key("892a2a92a7364545"),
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
                                         fontWeight: "500",
                                         color: "secondaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.3px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Room",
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
                                 QWrapper(
                                   child: Builder(
                                     builder: (context) {
                                       return QParagraph(
                                   key: const Key("9b04cf9c68c04b54"),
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
                                               width: "60%",
                                               height: "auto",
                                             ),
                                             textStyle: QTextStyle(
                                               fontSize: "h4",
                                               fontWeight: "600",
                                               color: "primaryText",
                                               fontFamily: "DM Sans",
                                               height: "1.3px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Room ${context.watch<AppBloc>().state.selectedReqDataObject?.id}",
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
QFlex(
                           key: const Key("6336bf35da7841d6"),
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
                           ),
                           children: [
QFlex(
                               key: const Key("bff972b370e94620"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "iconBG",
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
                                     width: "32px",
                                     height: "32px",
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
                                   key: const Key("f60c4395c6f846d6"),
                                   imageUrl: "https://kuick-image-cdn.redoq.host/abode/admin.svg",
                                   fit: "contain",
                                   aspectRatio: "16:16",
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
                                         width: "16px",
                                         height: "16px",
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
                               key: const Key("736c70d968bd47a1"),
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
QParagraph(
                                   key: const Key("3482ca3182524fb3"),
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
                                         fontWeight: "500",
                                         color: "secondaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.3px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Requested by",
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
                                 QBlocSelector<AppBloc, AppState, AppState>(
                                   selector: (state) => state,
                                   builder: (context, appState) => QParagraph(
                                     key: const Key("ce8abfc5c8cf4605"),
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
                                           fontSize: "h4",
                                           fontWeight: "600",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: appState.selectedReqDataObject?.requester?.toString() ?? "",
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
                           ],
                         ),
QFlex(
                           key: const Key("0b33749e819948d3"),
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
                                 paddingTop: "12px",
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
                               key: const Key("0681d4f529fc45c3"),
                               pseudoState: QPseudoState(
                                 normal: QPseudoStateStyle(
                                   background: QBackground(
                                     bgColor: "iconBG",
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
                                     width: "32px",
                                     height: "32px",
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
                                   key: const Key("96b1faec29e04d7e"),
                                   imageUrl: "https://kuick-image-cdn.redoq.host/abode/clock5.svg",
                                   fit: "contain",
                                   aspectRatio: "16:16",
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
                                         width: "16px",
                                         height: "16px",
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
                               key: const Key("4961686171ff4476"),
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
QParagraph(
                                   key: const Key("360cc044c6c64fef"),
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
                                         fontWeight: "500",
                                         color: "secondaryText",
                                         fontFamily: "DM Sans",
                                         height: "1.3px",
                                         textAlign: "left",
                                         backgroundType: "solid",
                                       ),
                                       content: "Requested at",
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
                                 QBlocSelector<AppBloc, AppState, AppState>(
                                   selector: (state) => state,
                                   builder: (context, appState) => QParagraph(
                                     key: const Key("2d337cf0e8b04329"),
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
                                           fontSize: "h4",
                                           fontWeight: "600",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           height: "1.3px",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: (forMatDate(string_to_date(appState.selectedReqDataObject?.created_at), "dd-mm-yyyy HH:mm"))?.toString() ?? "",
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
                           ],
                         ),
                       ],
                     ),
QFlex(
                       key: const Key("4692c38272024b17"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "iconBG",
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
                             paddingLeft: "18px",
                             paddingRight: "18px",
                             paddingTop: "16px",
                             paddingBottom: "16px",
                             marginLeft: "auto",
                             marginRight: "auto",
                             marginTop: "16px",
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
                               rowGap: "12px",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                             grid: GridProp(
                               vSpace: "12px",
                             ),
                           ),
                         ),
                       ),
                       children: [
                         QImage(
                           key: const Key("533c0c77bc064945"),
                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/check-circle3.svg",
                           fit: "contain",
                           aspectRatio: "16:16",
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
                                 width: "16px",
                                 height: "16px",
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QParagraph(
                           key: const Key("e2a2d2ce449f4341"),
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
                                       fontWeight: "500",
                                       color: "primaryText",
                                       fontFamily: "DM Sans",
                                       height: "1.3px",
                                       textAlign: "left",
                                       backgroundType: "solid",
                                     ),
                                     content: "You accepted this request at ${forMatDate(string_to_date(context.watch<AppBloc>().state.selectedReqDataObject?.accepted_at), "HH:mm")}",
                                     layout: QLayout(
                                       displayType: "block",
                                       visibility: true,
                                       flex: FlexProp(
                                         direction: "vertical",
                                         flexChildSizingType: "grow",
                                         flexChildGrow: "1",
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
QFlex(
                   key: const Key("8f7c59f7851443eb"),
                   pseudoState: QPseudoState(
                     normal: QPseudoStateStyle(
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
                         marginBottom: "20px",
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
                     ),
                   ),
                   children: [
QParagraph(
                       key: const Key("7055241d73464538"),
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
                             fontWeight: "500",
                             color: "primaryText",
                             fontFamily: "DM Sans",
                             height: "1.3px",
                             textAlign: "left",
                             backgroundType: "solid",
                           ),
                           content: "Completion Proof (optional)",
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
                       key: const Key("f07c9eb936e4444a"),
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
                           key: const Key("27a9141ea0df4482"),
                           actions: QActions(
                             onClick: () {
        context.read<StaffRequestAcceptSceneBloc>().add(StaffRequestAcceptSceneTrigger27a9141ea0df4482OnClickEvent());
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
                                 borderColorLeft: "borderColor",
                                 borderColorRight: "borderColor",
                                 borderColorTop: "borderColor",
                                 borderColorBottom: "borderColor",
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
                                 width: "32%",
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
                               key: const Key("ffd1fd2b44f8448b"),
                               imageUrl: "https://kuick-image-cdn.redoq.host/abode/camera1.svg",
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
                               key: const Key("870e5a1cdfa3499a"),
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
                                     fontWeight: "500",
                                     color: "primaryText",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "Photo",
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
                           key: const Key("89c3ddaa8c4446eb"),
                           actions: QActions(
                             onClick: () {
        context.read<StaffRequestAcceptSceneBloc>().add(StaffRequestAcceptSceneTrigger89c3ddaa8c4446ebOnClickEvent());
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
                                 borderColorLeft: "borderColor",
                                 borderColorRight: "borderColor",
                                 borderColorTop: "borderColor",
                                 borderColorBottom: "borderColor",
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
                                 width: "32%",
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
                               key: const Key("3aca59a3d0cd4cf5"),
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
                               key: const Key("86c4019a7118493a"),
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
                                     fontWeight: "500",
                                     color: "primaryText",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "Video",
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
                           key: const Key("1f6b90cc248f4664"),
                           actions: QActions(
                             onClick: () {
        context.read<StaffRequestAcceptSceneBloc>().add(StaffRequestAcceptSceneTrigger1f6b90cc248f4664OnClickEvent());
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
                                 borderColorLeft: "borderColor",
                                 borderColorRight: "borderColor",
                                 borderColorTop: "borderColor",
                                 borderColorBottom: "borderColor",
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
                                 width: "32%",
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
                               key: const Key("63e85a6445bc4634"),
                               imageUrl: "https://kuick-image-cdn.redoq.host/abode/microphone1.png",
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
                               key: const Key("d9acd61ca5184d69"),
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
                                     fontWeight: "500",
                                     color: "primaryText",
                                     fontFamily: "DM Sans",
                                     textAlign: "left",
                                     backgroundType: "solid",
                                   ),
                                   content: "Voice note",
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
QParagraph(
                       key: const Key("2f53817ba33c4b3b"),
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
                             fontWeight: "500",
                             color: "secondaryText",
                             fontFamily: "DM Sans",
                             height: "1.3px",
                             textAlign: "left",
                             backgroundType: "solid",
                           ),
                           content: "Attach proof of completion for guest confirmation.",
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
                     if (qIsSet(context.watch<AppBloc>().state.fileUploadRes)) ...[
QContainer(
                         key: const Key("1516ba7260234aaa"),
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
                           QBlocSelector<AppBloc, AppState, List<AppFileUploadResData>>(
                             selector: (state) => state.fileUploadResData,
                             builder: (context, value) {
                               return QRepeater(
                             key: const Key("5457ae1d81b848a7"),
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
                                         columnGap: "12px",
                                         rowGap: "12px",
                                         flexChildGrow: "0",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                       grid: GridProp(
                                         hSpace: "12px",
                                         vSpace: "12px",
                                       ),
                                     ),
                                   ),
                                 ),
                                 repeaterId: "5457ae1d81b848a7",
                                 itemCount: value.length,
                                 itemBuilder: (context, index) {
                                   final item = value[index];
                                   final item5457ae1d81b848a7 = item;
                                   final index5457ae1d81b848a7 = index;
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
                                         key: const Key("72c8546297d34442"),
                                         actions: QActions(
                                           onClick: () {
        context.read<StaffRequestAcceptSceneBloc>().add(StaffRequestAcceptSceneTrigger72c8546297d34442OnClickEvent(item: item5457ae1d81b848a7, itemIndex: index5457ae1d81b848a7));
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
                                             key: const Key("3ed1808faa88484a"),
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 background: QBackground(
                                                   bgColor: "#00F2E4DC",
                                                   backgroundType: "solid",
                                                   boxfit: "cover",
                                                   imageRepeat: "noRepeat",
                                                 ),
                                                 decoration: QDecoration(
                                                   borderColorLeft: "primaryText",
                                                   borderColorRight: "primaryText",
                                                   borderColorTop: "primaryText",
                                                   borderColorBottom: "primaryText",
                                                   borderWidthLeft: "0.5px",
                                                   borderWidthRight: "0.5px",
                                                   borderWidthTop: "0.5px",
                                                   borderWidthBottom: "0.5px",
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
                                                 key: const Key("a5bbbe505fd54c1a"),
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
                                                       positionType: "static",
                                                       positionAlignment: "topLeft",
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
                                                   QWrapper(
                                                     child: Builder(
                                                       builder: (context) {
                                                         return QImage(
                                                     key: const Key("f3c89e9c704b4162"),
                                                           imageUrl: "${((item5457ae1d81b848a7?.kind).toString() == ('image').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/picture1.svg' : ((item5457ae1d81b848a7?.kind).toString() == ('video').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/film.png' : ((item5457ae1d81b848a7?.kind).toString() == ('https://kuick-image-cdn.redoq.host/abode/microphone1.png').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/microphone1.png' : ''}",
                                                           fit: "contain",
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
                                                         );
                                                       },
                                                     ),
                                                   ),
QParagraph(
                                                     key: const Key("348f7173a83648ee"),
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
                                                           fontWeight: "500",
                                                           color: "primaryText",
                                                           fontFamily: "DM Sans",
                                                           textAlign: "left",
                                                           backgroundType: "solid",
                                                         ),
                                                         content: item5457ae1d81b848a7?.name?.toString() ?? "",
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
                     ] else ...[
QContainer(
                         key: const Key("9837a56209974119"),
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
QFlex(
                             key: const Key("2947fc693476495a"),
                             pseudoState: QPseudoState(
                               normal: QPseudoStateStyle(
                                 background: QBackground(
                                   bgColor: "#00F2E4DC",
                                   backgroundType: "solid",
                                   boxfit: "cover",
                                   imageRepeat: "noRepeat",
                                 ),
                                 decoration: QDecoration(
                                   borderColorLeft: "primaryText",
                                   borderColorRight: "primaryText",
                                   borderColorTop: "primaryText",
                                   borderColorBottom: "primaryText",
                                   borderWidthLeft: "0.5px",
                                   borderWidthRight: "0.5px",
                                   borderWidthTop: "0.5px",
                                   borderWidthBottom: "0.5px",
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
                                 key: const Key("4fb557a7053f4a3b"),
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
                                       positionType: "static",
                                       positionAlignment: "topLeft",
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
QParagraph(
                                     key: const Key("c842954e17d24fe3"),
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
                                           fontWeight: "500",
                                           color: "primaryText",
                                           fontFamily: "DM Sans",
                                           textAlign: "left",
                                           backgroundType: "solid",
                                         ),
                                         content: "No attachment",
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
                   ],
                 ),
               ],
             ),
QFlex(
               key: const Key("8aafcaa21ca84ed4"),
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
                     positionType: "fixed",
                     positionAlignment: "bottomLeft",
                     bottom: "20px",
                     left: "0px",
                   ),
                   textStyle: QTextStyle(
                   ),
                   content: "Add Widgets",
                   layout: QLayout(
                     displayType: "block",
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
                   key: const Key("404a63cd77c34eb8"),
                   actions: QActions(
                     onClick: () {
        context.read<StaffRequestAcceptSceneBloc>().add(StaffRequestAcceptSceneTrigger404a63cd77c34eb8OnClickEvent());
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
                         width: "100%",
                         height: "auto",
                         minHeight: "auto",
                       ),
                       position: QPosition(
                         positionType: "static",
                         positionAlignment: "bottom",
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
                     QWrapper(child: PrimaryButton(
                       key: const Key("404a63cd77c34eb8"),
                       primaryButtonName: context.watch<StaffRequestAcceptBloc>().state.markAsCompletedBtn?.toString(),
                     )),
                   ],
                 ),
               ],
             ),
           ],
         ),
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
