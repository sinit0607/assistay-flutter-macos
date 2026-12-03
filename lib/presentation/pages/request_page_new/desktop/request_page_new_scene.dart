import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_page_new_scene/request_page_new_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/outline_button/outline_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_req_details_attachments_metadatas.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload_photo/proof_upload_photo.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload/proof_upload.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/image_display/image_display.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/video_show/video_show.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/audio_play/audio_play.dart';
import 'package:kuick_studio_export_flutter/presentation/components/toast/toast.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload_record/proof_upload_record.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/image_display/image_display_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/video_show/video_show_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/audio_play/audio_play_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class RequestPageNewSceneDesktop extends StatelessWidget {

  const RequestPageNewSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestPageNewSceneBloc>(
      create: (context) => RequestPageNewSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<RequestPageNewSceneBloc>().effects,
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
default: break;
}
break;
case UiEffectKind.bottomSheet:
switch (effect.componentId) {
case '01A1B052C55474539E3EBD4408B0B4D7': QBottomSheet.show(context, ProofUploadPhoto()); break;
case '01A1AF7371687C22B27BBEA423CCF2CD': QBottomSheet.show(context, ProofUpload()); break;
case '01A1B067E3C67F2A931A1902E70C7EEF': QBottomSheet.show(context, ProofUploadRecord()); break;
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
           key: const Key("86f331a77888415b"),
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
               key: const Key("f405b0decf004c33"),
               actions: QActions(
                 onLoad: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTriggerf405b0decf004c33OnLoadEvent());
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
                     paddingTop: "60px",
                     paddingBottom: "20px",
                     marginLeft: "auto",
                     marginRight: "auto",
                     marginTop: "auto",
                     marginBottom: "auto",
                   ),
                   dimension: QDimension(
                     width: "100%",
                     height: "86vh",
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
QFlex(
                   key: const Key("004ccd315e8c48df"),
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
                       key: const Key("2ddcf79ae8224aca"),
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
QFlex(
                           key: const Key("7447d0e56b334f28"),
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
                               key: const Key("1075ade4012044ed"),
                               actions: QActions(
                                 onClick: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTrigger1075ade4012044edOnClickEvent());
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
                                   key: const Key("d57921b93c0c4b64"),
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
                               key: const Key("e8efe1e3c3184ad6"),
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
                                         content: "Req #${context.watch<AppBloc>().state.usersReqDetailsData?.id}",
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
                           key: const Key("c4f2a3461bad4ee2"),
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
                               key: const Key("c4f2a3461bad4ee2"),
                               pillsButton: context.watch<AppBloc>().state.usersReqDetailsData?.status?.toString(),
                             )),
                           ],
                         ),
                       ],
                     ),
QFlex(
                       key: const Key("d499717581e34f50"),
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
                           key: const Key("9f4b23fd1cf247ed"),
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
                               key: const Key("b3c3309a1b7b4677"),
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
                                   key: const Key("ea1e9b095f7e4978"),
                                         imageUrl: "https://kuick-image-cdn.redoq.host/abode/${context.watch<AppBloc>().state.usersReqDetailsData?.category_icon}.svg",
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
                               key: const Key("d9e0bd437bf8498a"),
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
                                     key: const Key("6314139b078c4402"),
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
                                         content: appState.usersReqDetailsData == null ? null : qTry(() => (appState.usersReqDetailsData as dynamic)?.category)?.toString() ?? "",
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
                                 if (qIsSet(context.watch<AppBloc>().state.usersReqDetailsData?.note)) ...[
QWrapper(
                                     child: Builder(
                                       builder: (context) {
                                         return QParagraph(
                                     key: const Key("21addfb6d15a4250"),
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
                                                 width: "60%",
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
                                               content: "\"${context.watch<AppBloc>().state.usersReqDetailsData?.note}\"",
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
                               ],
                             ),
                           ],
                         ),
QFlex(
                           key: const Key("b41a050ab9ab4442"),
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
                               key: const Key("5044df7023fb4ab3"),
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
                                   key: const Key("f7b8d7f6fdf54576"),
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
                               key: const Key("dbd7557440cb4fcc"),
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
                                   key: const Key("6c06f17b63604d33"),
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
                                   key: const Key("2cbe452272be4523"),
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
                                               width: "100%",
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
                                             content: "Room ${context.watch<AppBloc>().state.usersReqDetailsData?.room_id} · ${context.watch<AppBloc>().state.usersReqDetailsData?.room}",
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
                         if (((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) || ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString())) ...[
QFlex(
                             key: const Key("bea3ed3e4bf04718"),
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
                                 key: const Key("55a889573a7845f5"),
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
                                     key: const Key("3eabca4a82094607"),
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
                                 key: const Key("2f48e0e00f854b47"),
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
                                     key: const Key("739ff7403f8846b1"),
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
                                               content: "${((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) ? 'Accepted by' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) ? 'Accepted by' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) ? 'Requested by' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('cancelled').toString()) ? 'Cancelled by' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('cancelled').toString()) ? 'Cancelled by' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? 'Completed by' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? 'Completed by' : ''}",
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
                                         return QParagraph(
                                     key: const Key("6395052e11894ddb"),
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
                                               content: "${((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) ? context.watch<AppBloc>().state.usersReqDetailsData?.requester : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? context.watch<AppBloc>().state.usersReqDetailsData?.accepted_by_name : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? context.watch<AppBloc>().state.usersReqDetailsData?.accepted_by_name : ''}",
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
QFlex(
                           key: const Key("f3a4c17fe4ef49fe"),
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
                               key: const Key("e3f31695a75e48e4"),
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
                                   key: const Key("efc79ffc1e2a4c36"),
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
                               key: const Key("c42503d00943467b"),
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
                                   key: const Key("2f6df15c93e84ce9"),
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
                                     key: const Key("548789bd4aba46f0"),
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
                                         content: (forMatDate(now(appState.usersReqDetailsData == null ? null : qTry(() => (appState.usersReqDetailsData as dynamic)?.created_at)), "dd-mm-yyyy hh:mm"))?.toString() ?? "",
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
                     if ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() != ('pending').toString()) ...[
QFlex(
                         key: const Key("0623bb7c596d43ad"),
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
                             key: const Key("35e3e01b60484e43"),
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
                             key: const Key("dd4d180fd5a248c2"),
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
                                       content: "Accepted this request at ${forMatDate(now(context.watch<AppBloc>().state.usersReqDetailsData?.accepted_at), "hh:mm")}",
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
                   ],
                 ),
QFlex(
                   key: const Key("7e8d01d51a814cae"),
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
                         overflowType: "visible",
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
QFlex(
                       key: const Key("8a9946227773477c"),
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
QParagraph(
                           key: const Key("e19b601ac502431d"),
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
                                 width: "auto",
                                 height: "auto",
                               ),
                               textStyle: QTextStyle(
                                 fontSize: "11px",
                                 fontWeight: "700",
                                 color: "secondaryText",
                                 fontFamily: "DM Sans",
                                 letterSpacing: "0.88px",
                                 height: "1.3px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "PROGRESS",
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
                         if ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() != ('cancelled').toString()) ...[
QFlex(
                             key: const Key("302e7c4f1fef46b2"),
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
                                 key: const Key("833d1cde3d6e4423"),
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
QFlex(
                                     key: const Key("649fec6a6ae448f0"),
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
                                             crossAxisAlignment: "center",
                                             columnGap: "4px",
                                             flexChildGrow: "0",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             hSpace: "4px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
QFlex(
                                         key: const Key("c426abff1a48408e"),
                                         pseudoState: QPseudoState(
                                           normal: QPseudoStateStyle(
                                             background: QBackground(
                                               bgColor: "primaryColor",
                                               backgroundType: "solid",
                                               boxfit: "cover",
                                               imageRepeat: "noRepeat",
                                             ),
                                             decoration: QDecoration(
                                               borderRadiusTopLeft: "999px",
                                               borderRadiusTopRight: "999px",
                                               borderRadiusBottomLeft: "999px",
                                               borderRadiusBottomRight: "999px",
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
                                               width: "24px",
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
                                             key: const Key("ff64ff67296e44c3"),
                                             imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/check.svg",
                                             fit: "contain",
                                             color: "#FFFFFFFF",
                                             aspectRatio: "14:14",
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
                                                   width: "14px",
                                                   height: "14px",
                                                   minWidth: "14px",
                                                   minHeight: "14px",
                                                 ),
                                                 textStyle: QTextStyle(
                                                   color: "#FFFFFFFF",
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
                                     key: const Key("1da5e006df5e4c03"),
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
                                             columnGap: "2px",
                                             flexChildSizingType: "grow",
                                             flexChildGrow: "1",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             hSpace: "2px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
QParagraph(
                                         key: const Key("5c1ff3175d074ce5"),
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
                                               fontSize: "10px",
                                               fontWeight: "500",
                                               color: "#FF292F2B",
                                               fontFamily: "DM Sans",
                                               height: "1.45px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Pending",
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
QContainer(
                                 key: const Key("86a34e9e04a4454f"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "#00DFD3E5",
                                       backgroundType: "solid",
                                       boxfit: "cover",
                                       imageRepeat: "noRepeat",
                                     ),
                                     decoration: QDecoration(
                                       borderColorTop: "${((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) || ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? '#8923E4' : '#E7D3FA'}",
                                       borderWidthTop: "1px",
                                       borderStyleTop: "dashed",
                                     ),
                                     spacing: QSpacing(
                                       paddingLeft: "auto",
                                       paddingRight: "auto",
                                       paddingTop: "auto",
                                       paddingBottom: "auto",
                                       marginLeft: "auto",
                                       marginRight: "auto",
                                       marginTop: "auto",
                                       marginBottom: "25px",
                                     ),
                                     dimension: QDimension(
                                       width: "80px",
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
QFlex(
                                 key: const Key("5aacde561d4c4f65"),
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
QFlex(
                                     key: const Key("d0489ba577294858"),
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
                                             crossAxisAlignment: "center",
                                             columnGap: "4px",
                                             flexChildGrow: "0",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             hSpace: "4px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
                                       if (((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) || ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString())) ...[
QFlex(
                                           key: const Key("210b2f30ab644632"),
                                           pseudoState: QPseudoState(
                                             normal: QPseudoStateStyle(
                                               background: QBackground(
                                                 bgColor: "primaryColor",
                                                 backgroundType: "solid",
                                                 boxfit: "cover",
                                                 imageRepeat: "noRepeat",
                                               ),
                                               decoration: QDecoration(
                                                 borderRadiusTopLeft: "999px",
                                                 borderRadiusTopRight: "999px",
                                                 borderRadiusBottomLeft: "999px",
                                                 borderRadiusBottomRight: "999px",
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
                                                 width: "24px",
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
                                               key: const Key("a26c7c1016cc4635"),
                                               imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/check.svg",
                                               fit: "contain",
                                               color: "#FFFFFFFF",
                                               aspectRatio: "14:14",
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
                                                     width: "14px",
                                                     height: "14px",
                                                     minWidth: "14px",
                                                     minHeight: "14px",
                                                   ),
                                                   textStyle: QTextStyle(
                                                     color: "#FFFFFFFF",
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
                                       ] else ...[
QFlex(
                                           key: const Key("117c85923620414e"),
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
QFlex(
                                               key: const Key("b4aa884b48fe4e0f"),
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
                                                     borderWidthLeft: "1.5px",
                                                     borderWidthRight: "1.5px",
                                                     borderWidthTop: "1.5px",
                                                     borderWidthBottom: "1.5px",
                                                     borderStyleLeft: "solid",
                                                     borderStyleRight: "solid",
                                                     borderStyleTop: "solid",
                                                     borderStyleBottom: "solid",
                                                     borderRadiusTopLeft: "999px",
                                                     borderRadiusTopRight: "999px",
                                                     borderRadiusBottomLeft: "999px",
                                                     borderRadiusBottomRight: "999px",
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
                                                     width: "24px",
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
                                       ],
                                     ],
                                   ),
QFlex(
                                     key: const Key("959f96f8383749ba"),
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
                                             columnGap: "2px",
                                             flexChildSizingType: "grow",
                                             flexChildGrow: "1",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             hSpace: "2px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
QParagraph(
                                         key: const Key("f5244143cdf2424b"),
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
                                               fontSize: "10px",
                                               fontWeight: "500",
                                               color: "${((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) || ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) ? '#292f2b' : '#989898'}",
                                               fontFamily: "DM Sans",
                                               height: "1.45px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Accepted",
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
QContainer(
                                 key: const Key("a8271ddbbc1941a7"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "#00DFD3E5",
                                       backgroundType: "solid",
                                       boxfit: "cover",
                                       imageRepeat: "noRepeat",
                                     ),
                                     decoration: QDecoration(
                                       borderColorTop: "${((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) || ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? '#8923E4' : '#E7D3FA'}",
                                       borderWidthTop: "1px",
                                       borderStyleTop: "dashed",
                                     ),
                                     spacing: QSpacing(
                                       paddingLeft: "auto",
                                       paddingRight: "auto",
                                       paddingTop: "auto",
                                       paddingBottom: "auto",
                                       marginLeft: "auto",
                                       marginRight: "auto",
                                       marginTop: "auto",
                                       marginBottom: "25px",
                                     ),
                                     dimension: QDimension(
                                       width: "80px",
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
QFlex(
                                 key: const Key("d0c6cbb97b4f4259"),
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
                                   if ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ...[
QFlex(
                                       key: const Key("235a54ae78554925"),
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
                                           key: const Key("fe00242289d44012"),
                                           pseudoState: QPseudoState(
                                             normal: QPseudoStateStyle(
                                               background: QBackground(
                                                 bgColor: "primaryColor",
                                                 backgroundType: "solid",
                                                 boxfit: "cover",
                                                 imageRepeat: "noRepeat",
                                               ),
                                               decoration: QDecoration(
                                                 borderRadiusTopLeft: "999px",
                                                 borderRadiusTopRight: "999px",
                                                 borderRadiusBottomLeft: "999px",
                                                 borderRadiusBottomRight: "999px",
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
                                                 width: "24px",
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
                                               key: const Key("d152b778ad0748ed"),
                                               imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/check.svg",
                                               fit: "contain",
                                               color: "#FFFFFFFF",
                                               aspectRatio: "14:14",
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
                                                     width: "14px",
                                                     height: "14px",
                                                     minWidth: "14px",
                                                     minHeight: "14px",
                                                   ),
                                                   textStyle: QTextStyle(
                                                     color: "#FFFFFFFF",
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
                                   ] else ...[
QFlex(
                                       key: const Key("215451d06ff04b88"),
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
QFlex(
                                           key: const Key("d4e89bbc39ba4a9f"),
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
                                                   crossAxisAlignment: "center",
                                                   columnGap: "4px",
                                                   flexChildGrow: "0",
                                                   flexChildShrink: "1",
                                                   flexChildOrder: "0",
                                                 ),
                                                 grid: GridProp(
                                                   hSpace: "4px",
                                                 ),
                                               ),
                                             ),
                                           ),
                                           children: [
QFlex(
                                               key: const Key("4ee1d44109d240f4"),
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
                                                     borderWidthLeft: "1.5px",
                                                     borderWidthRight: "1.5px",
                                                     borderWidthTop: "1.5px",
                                                     borderWidthBottom: "1.5px",
                                                     borderStyleLeft: "solid",
                                                     borderStyleRight: "solid",
                                                     borderStyleTop: "solid",
                                                     borderStyleBottom: "solid",
                                                     borderRadiusTopLeft: "999px",
                                                     borderRadiusTopRight: "999px",
                                                     borderRadiusBottomLeft: "999px",
                                                     borderRadiusBottomRight: "999px",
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
                                                     width: "24px",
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
                                       ],
                                     ),
                                   ],
QFlex(
                                     key: const Key("373409c1fd2843c7"),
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
                                             columnGap: "2px",
                                             flexChildSizingType: "grow",
                                             flexChildGrow: "1",
                                             flexChildShrink: "1",
                                             flexChildOrder: "0",
                                           ),
                                           grid: GridProp(
                                             hSpace: "2px",
                                           ),
                                         ),
                                       ),
                                     ),
                                     children: [
QParagraph(
                                         key: const Key("2b69b719c7cd4685"),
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
                                               fontSize: "10px",
                                               fontWeight: "500",
                                               color: "${((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? '#292f2b' : '#989898'}",
                                               fontFamily: "DM Sans",
                                               height: "1.45px",
                                               textAlign: "left",
                                               backgroundType: "solid",
                                             ),
                                             content: "Completed",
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
                         ] else ...[
QFlex(
                             key: const Key("c9b6d5e832854063"),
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
QFlex(
                                 key: const Key("17907135443f4246"),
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
                                     key: const Key("fe558fb3fc6d4eae"),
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
QFlex(
                                         key: const Key("3c3df43e4c2b403e"),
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
                                                 crossAxisAlignment: "center",
                                                 columnGap: "4px",
                                                 flexChildGrow: "0",
                                                 flexChildShrink: "1",
                                                 flexChildOrder: "0",
                                               ),
                                               grid: GridProp(
                                                 hSpace: "4px",
                                               ),
                                             ),
                                           ),
                                         ),
                                         children: [
QFlex(
                                             key: const Key("b8fa824bcbe043eb"),
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 background: QBackground(
                                                   bgColor: "primaryColor",
                                                   backgroundType: "solid",
                                                   boxfit: "cover",
                                                   imageRepeat: "noRepeat",
                                                 ),
                                                 decoration: QDecoration(
                                                   borderRadiusTopLeft: "999px",
                                                   borderRadiusTopRight: "999px",
                                                   borderRadiusBottomLeft: "999px",
                                                   borderRadiusBottomRight: "999px",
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
                                                   width: "24px",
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
                                                 key: const Key("f37c2bd2ef134197"),
                                                 imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/check.svg",
                                                 fit: "contain",
                                                 color: "#FFFFFFFF",
                                                 aspectRatio: "14:14",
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
                                                       width: "14px",
                                                       height: "14px",
                                                       minWidth: "14px",
                                                       minHeight: "14px",
                                                     ),
                                                     textStyle: QTextStyle(
                                                       color: "#FFFFFFFF",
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
                                         key: const Key("f972546a90a840cf"),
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
                                                 columnGap: "2px",
                                                 flexChildSizingType: "grow",
                                                 flexChildGrow: "1",
                                                 flexChildShrink: "1",
                                                 flexChildOrder: "0",
                                               ),
                                               grid: GridProp(
                                                 hSpace: "2px",
                                               ),
                                             ),
                                           ),
                                         ),
                                         children: [
QParagraph(
                                             key: const Key("b376886bc284401a"),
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
                                                   fontSize: "10px",
                                                   fontWeight: "500",
                                                   color: "#FF292F2B",
                                                   fontFamily: "DM Sans",
                                                   height: "1.45px",
                                                   textAlign: "left",
                                                   backgroundType: "solid",
                                                 ),
                                                 content: "Pending",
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
QContainer(
                                     key: const Key("5ee96c7f575847d7"),
                                     pseudoState: QPseudoState(
                                       normal: QPseudoStateStyle(
                                         background: QBackground(
                                           bgColor: "#00DFD3E5",
                                           backgroundType: "solid",
                                           boxfit: "cover",
                                           imageRepeat: "noRepeat",
                                         ),
                                         decoration: QDecoration(
                                           borderColorTop: "primaryColor",
                                           borderWidthTop: "1px",
                                           borderStyleTop: "dashed",
                                         ),
                                         spacing: QSpacing(
                                           paddingLeft: "auto",
                                           paddingRight: "auto",
                                           paddingTop: "auto",
                                           paddingBottom: "auto",
                                           marginLeft: "auto",
                                           marginRight: "auto",
                                           marginTop: "auto",
                                           marginBottom: "25px",
                                         ),
                                         dimension: QDimension(
                                           width: "200px",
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
QFlex(
                                     key: const Key("2990b1b87f124cc2"),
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
QFlex(
                                         key: const Key("d8cc5fa56ba24f2f"),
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
                                             key: const Key("2d3d6b1f3a544a8b"),
                                             pseudoState: QPseudoState(
                                               normal: QPseudoStateStyle(
                                                 background: QBackground(
                                                   bgColor: "#FFFF3F42",
                                                   backgroundType: "solid",
                                                   boxfit: "cover",
                                                   imageRepeat: "noRepeat",
                                                 ),
                                                 decoration: QDecoration(
                                                   borderRadiusTopLeft: "999px",
                                                   borderRadiusTopRight: "999px",
                                                   borderRadiusBottomLeft: "999px",
                                                   borderRadiusBottomRight: "999px",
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
                                                   width: "24px",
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
                                                 key: const Key("47602c59713845a8"),
                                                 imageUrl: "https://kuick-image-cdn.redoq.host/abode/cross-small-new.png",
                                                 fit: "contain",
                                                 color: "#FFFFFFFF",
                                                 aspectRatio: "14:14",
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
                                                       width: "14px",
                                                       height: "14px",
                                                       minWidth: "14px",
                                                       minHeight: "14px",
                                                     ),
                                                     textStyle: QTextStyle(
                                                       color: "#FFFFFFFF",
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
                                         key: const Key("554f7c9a071e4998"),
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
                                                 columnGap: "2px",
                                                 flexChildSizingType: "grow",
                                                 flexChildGrow: "1",
                                                 flexChildShrink: "1",
                                                 flexChildOrder: "0",
                                               ),
                                               grid: GridProp(
                                                 hSpace: "2px",
                                               ),
                                             ),
                                           ),
                                         ),
                                         children: [
QParagraph(
                                             key: const Key("2cf3c913d246448e"),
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
                                                   fontSize: "10px",
                                                   fontWeight: "500",
                                                   color: "#FF292F2B",
                                                   fontFamily: "DM Sans",
                                                   height: "1.45px",
                                                   textAlign: "left",
                                                   backgroundType: "solid",
                                                 ),
                                                 content: "Cancelled",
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
                       ],
                     ),
                     if (qIsSet(context.watch<AppBloc>().state.usersReqDetailsData?.accepted_by)) ...[
QFlex(
                         key: const Key("c0f4527f350b4f07"),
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
QParagraph(
                             key: const Key("1bae74246ff34f18"),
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
                                   width: "auto",
                                   height: "auto",
                                 ),
                                 textStyle: QTextStyle(
                                   fontSize: "11px",
                                   fontWeight: "700",
                                   color: "secondaryText",
                                   fontFamily: "DM Sans",
                                   letterSpacing: "0.88px",
                                   height: "1.3px",
                                   textAlign: "left",
                                   backgroundType: "solid",
                                 ),
                                 content: "ASSIGNED TO",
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
                             key: const Key("cff891a64466464f"),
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
QFlex(
                                 key: const Key("77e9a17d827d44e0"),
                                 pseudoState: QPseudoState(
                                   normal: QPseudoStateStyle(
                                     background: QBackground(
                                       bgColor: "iconBG",
                                       backgroundType: "solid",
                                       boxfit: "cover",
                                       imageRepeat: "noRepeat",
                                     ),
                                     decoration: QDecoration(
                                       borderRadiusTopLeft: "999px",
                                       borderRadiusTopRight: "999px",
                                       borderRadiusBottomLeft: "999px",
                                       borderRadiusBottomRight: "999px",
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
                                         return QParagraph(
                                     key: const Key("b2ea310c56da4700"),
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
                                                 fontSize: "15px",
                                                 fontWeight: "600",
                                                 color: "primaryText",
                                                 fontFamily: "DM Sans",
                                                 height: "1.3px",
                                                 textAlign: "center",
                                                 backgroundType: "solid",
                                               ),
                                               content: "${toUpperCase(subString(context.watch<AppBloc>().state.usersReqDetailsData?.accepted_by_name, 0, 1))}${((toUpperCase(subString(first(split(trim(replaceFirst(replaceFirst(context.watch<AppBloc>().state.loginData?.user?.name, " ", "("), " ", ")")), " ")), 0, 1))).toString() != (toUpperCase(subString(last(split(trim(replaceFirst(replaceFirst(context.watch<AppBloc>().state.loginData?.user?.name, " ", "("), " ", ")")), " ")), 0, 1))).toString()) ? toUpperCase(subString(last(split(trim(replaceFirst(replaceFirst(context.watch<AppBloc>().state.loginData?.user?.name, " ", "("), " ", ")")), " ")), 0, 1)) : ''}",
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
                                 key: const Key("109eceff056449e3"),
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
                                         columnGap: "2px",
                                         flexChildSizingType: "grow",
                                         flexChildGrow: "1",
                                         flexChildShrink: "1",
                                         flexChildOrder: "0",
                                       ),
                                       grid: GridProp(
                                         hSpace: "2px",
                                       ),
                                     ),
                                   ),
                                 ),
                                 children: [
                                   QBlocSelector<AppBloc, AppState, AppState>(
                                     selector: (state) => state,
                                     builder: (context, appState) => QParagraph(
                                       key: const Key("7add77f7ae9c4ebc"),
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
                                             fontSize: "15px",
                                             fontWeight: "600",
                                             color: "#FF292F2B",
                                             fontFamily: "DM Sans",
                                             height: "1.45px",
                                             textAlign: "left",
                                             backgroundType: "solid",
                                           ),
                                           content: (ucWords(appState.usersReqDetailsData == null ? null : qTry(() => (appState.usersReqDetailsData as dynamic)?.accepted_by_name)))?.toString() ?? "",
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
                                       key: const Key("a61bc4ff78e8497e"),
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
                                             fontWeight: "400",
                                             color: "secondaryText",
                                             fontFamily: "DM Sans",
                                             height: "1.4px",
                                             textAlign: "left",
                                             backgroundType: "solid",
                                           ),
                                           content: (ucWords(appState.usersReqDetailsData == null ? null : qTry(() => (appState.usersReqDetailsData as dynamic)?.category)))?.toString() ?? "",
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
                     ],
                     if (((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('pending').toString()) && ((context.watch<AppBloc>().state.loginData?.user?.role).toString() != ('staff').toString()) || ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) || ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) || ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() != ('pending').toString()) && ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString())) ...[
QFlex(
                         key: const Key("2383dbd6a611485e"),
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
QFlex(
                             key: const Key("ed146c693c4743bb"),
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
                               if (((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() != ('completed').toString()) && ((context.watch<AppBloc>().state.loginData?.user?.role).toString() != ('admin').toString())) ...[
QFlex(
                                   key: const Key("11b46d17b4da484e"),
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
                                       key: const Key("fa6e450b010f4dc2"),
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
                                             fontSize: "15px",
                                             fontWeight: "600",
                                             color: "primaryText",
                                             fontFamily: "DM Sans",
                                             height: "1.3px",
                                             textAlign: "left",
                                             backgroundType: "solid",
                                           ),
                                           content: "Your Attachments (optional)",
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
                                       key: const Key("fdd2cf0d4e7d4003"),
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
                                           key: const Key("3d1f71856f384c7d"),
                                           actions: QActions(
                                             onClick: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTrigger3d1f71856f384c7dOnClickEvent());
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
                                               key: const Key("744e7576cbdd4ff7"),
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
                                               key: const Key("5ba2ee9969484a14"),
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
                                           key: const Key("75fdab1af12b4c58"),
                                           actions: QActions(
                                             onClick: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTrigger75fdab1af12b4c58OnClickEvent());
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
                                               key: const Key("36aade46794a48fb"),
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
                                               key: const Key("91c458028c7b49e9"),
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
                                           key: const Key("f166cd716518406b"),
                                           actions: QActions(
                                             onClick: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTriggerf166cd716518406bOnClickEvent());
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
                                               key: const Key("2b244ad47266456e"),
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
                                               key: const Key("b31218e3a21c4482"),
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
                                   ],
                                 ),
                               ],
QFlex(
                                 key: const Key("42a26a53e39e4876"),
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
                                   QWrapper(
                                     child: Builder(
                                       builder: (context) {
                                         return QParagraph(
                                     key: const Key("dc13c666a33e4f83"),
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
                                                 fontSize: "15px",
                                                 fontWeight: "600",
                                                 color: "primaryText",
                                                 fontFamily: "DM Sans",
                                                 height: "1.3px",
                                                 textAlign: "left",
                                                 backgroundType: "solid",
                                               ),
                                               content: "${((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'Staff' : 'Your'} uploads",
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
                                     key: const Key("9db39087126a4807"),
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
                                         content: "Files related to this service request.",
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
                                   if (qIsSet(context.watch<AppBloc>().state.reqDetailsAttachmentsMetadatas)) ...[
QContainer(
                                       key: const Key("cf9cdd8f8ada4b05"),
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
                                         QBlocSelector<AppBloc, AppState, List<AppReqDetailsAttachmentsMetadatas>>(
                                           selector: (state) => state.reqDetailsAttachmentsMetadatas,
                                           builder: (context, value) {
                                             return QRepeater(
                                           key: const Key("954e863fea804034"),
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
                                               repeaterId: "954e863fea804034",
                                               itemCount: value.length,
                                               itemBuilder: (context, index) {
                                                 final item = value[index];
                                                 final item954e863fea804034 = item;
                                                 final index954e863fea804034 = index;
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
                                                       key: const Key("f8bb2bcd59304e3a"),
                                                       actions: QActions(
                                                         onClick: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTriggerf8bb2bcd59304e3aOnClickEvent(item: item954e863fea804034, itemIndex: index954e863fea804034));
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
                                                         if ((convertToInt(item954e863fea804034?.uploaded_by)).toString() == (convertToInt(context.watch<AppBloc>().state.loginData?.user?.uid)).toString()) ...[
QFlex(
                                                             key: const Key("99da791fe9524bbd"),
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
                                                                 key: const Key("3249c7a9186a4984"),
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
                                                                     key: const Key("36310c24697746d2"),
                                                                           imageUrl: "${((item954e863fea804034?.kind).toString() == ('image').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/picture1.svg' : ((item954e863fea804034?.kind).toString() == ('video').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/video12.svg' : ((item954e863fea804034?.kind).toString() == ('audio').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/microphone1.png' : ''}",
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
QFlex(
                                                                     key: const Key("c8aaa6ad5dbe4f67"),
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
                                                                           width: "90%",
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
                                                                             flexChildGrow: "0",
                                                                             flexChildShrink: "1",
                                                                             flexChildOrder: "0",
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                     children: [
QParagraph(
                                                                         key: const Key("2aa7253d66eb4ec8"),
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
                                                                               fontSize: "h5",
                                                                               fontWeight: "500",
                                                                               color: "primaryText",
                                                                               fontFamily: "DM Sans",
                                                                               textAlign: "left",
                                                                               backgroundType: "solid",
                                                                             ),
                                                                             content: item954e863fea804034?.name?.toString() ?? "",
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
                                                                         key: const Key("44c9d21e2503448b"),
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
                                                                                   content: "on : ${forMatDate(now(item954e863fea804034?.created_at), "dd-mm-yyyy hh:mm")}",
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
                                       key: const Key("98d2a518e78e45cb"),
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
                                           key: const Key("e17cfc2653084d79"),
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
                                               key: const Key("681862a2865f476f"),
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
                                                   key: const Key("25084f972c834eed"),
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
                             key: const Key("d9b83e71a6114775"),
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
                               QWrapper(
                                 child: Builder(
                                   builder: (context) {
                                     return QParagraph(
                                 key: const Key("23fbb41a5f2347c9"),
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
                                             fontSize: "15px",
                                             fontWeight: "600",
                                             color: "primaryText",
                                             fontFamily: "DM Sans",
                                             height: "1.3px",
                                             textAlign: "left",
                                             backgroundType: "solid",
                                           ),
                                           content: "${((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'Staff' : 'User'} uploads",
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
                                 key: const Key("5271054dab4f4d63"),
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
                                     content: "Files related to this service request.",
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
                               if (qIsSet(context.watch<AppBloc>().state.reqDetailsAttachmentsMetadatas)) ...[
QContainer(
                                   key: const Key("e3c09732709a4d0b"),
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
                                     QBlocSelector<AppBloc, AppState, List<AppReqDetailsAttachmentsMetadatas>>(
                                       selector: (state) => state.reqDetailsAttachmentsMetadatas,
                                       builder: (context, value) {
                                         return QRepeater(
                                       key: const Key("c1cfa63190bd425b"),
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
                                           repeaterId: "c1cfa63190bd425b",
                                           itemCount: value.length,
                                           itemBuilder: (context, index) {
                                             final item = value[index];
                                             final itemc1cfa63190bd425b = item;
                                             final indexc1cfa63190bd425b = index;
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
                                                   key: const Key("a78a7923a1574859"),
                                                   actions: QActions(
                                                     onClick: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTriggera78a7923a1574859OnClickEvent(item: item, itemIndex: index));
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
                                                     if ((convertToInt(itemc1cfa63190bd425b?.uploaded_by)).toString() != (convertToInt(context.watch<AppBloc>().state.loginData?.user?.uid)).toString()) ...[
QFlex(
                                                         key: const Key("e523038a456149c9"),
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
                                                             key: const Key("6bb7531ccdb6435f"),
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
                                                                 key: const Key("91a47ebbc7b94260"),
                                                                       imageUrl: "${((itemc1cfa63190bd425b?.kind).toString() == ('image').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/picture1.svg' : ((itemc1cfa63190bd425b?.kind).toString() == ('video').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/video12.svg' : ((itemc1cfa63190bd425b?.kind).toString() == ('audio').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/microphone1.png' : ''}",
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
QFlex(
                                                                 key: const Key("278b84a78fb14cf0"),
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
                                                                       width: "90%",
                                                                       height: "auto",
                                                                     ),
                                                                     position: QPosition(
                                                                       positionType: "static",
                                                                       positionAlignment: "topLeft",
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
QParagraph(
                                                                     key: const Key("e756c0a6f0524143"),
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
                                                                           fontSize: "h5",
                                                                           fontWeight: "500",
                                                                           color: "primaryText",
                                                                           fontFamily: "DM Sans",
                                                                           textAlign: "left",
                                                                           backgroundType: "solid",
                                                                         ),
                                                                         content: itemc1cfa63190bd425b?.name?.toString() ?? "",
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
                                                                     key: const Key("24c7bd51c9944fed"),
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
                                                                               content: "on : ${forMatDate(now(itemc1cfa63190bd425b?.created_at), "dd-mm-yyyy hh:mm")}",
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
                                   key: const Key("3ab286acc9544292"),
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
                                       key: const Key("e2ef638f99d54a14"),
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
                                           key: const Key("c3f0c7bdd75c496e"),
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
                                               key: const Key("576d445e780d4ead"),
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
                     ],
QFlex(
                       key: const Key("12599cf479f14364"),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "tertiaryColor",
                             backgroundType: "solid",
                             boxfit: "cover",
                             imageRepeat: "noRepeat",
                           ),
                           spacing: QSpacing(
                             paddingLeft: "auto",
                             paddingRight: "auto",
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
                             minHeight: "100px",
                           ),
                           position: QPosition(
                             positionType: "fixed",
                             positionAlignment: "bottomLeft",
                             bottom: "0px",
                             left: "0px",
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
                           key: const Key("e7bf312a3d8f490f"),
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
                             QWrapper(child: const OutlineButton(key: Key("e7bf312a3d8f490f"))),
                           ],
                         ),
                       ],
                     ),
                   ],
                 ),
               ],
             ),
QFlex(
               key: const Key("b5158dbaee0143a1"),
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
                   key: const Key("d8375e38c0d54201"),
                   actions: QActions(
                     onClick: () {
        context.read<RequestPageNewSceneBloc>().add(RequestPageNewSceneTriggerd8375e38c0d54201OnClickEvent());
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
                       key: const Key("d8375e38c0d54201"),
                       primaryButtonName: "${((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('admin').toString()) ? 'Home' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('pending').toString()) ? 'Accept Request' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) ? 'Complete Request' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('pending').toString()) ? 'Cancel Request' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? 'Home' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) ? 'Complete Request' : ((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('staff').toString()) && ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? 'Home' : ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('cancelled').toString()) ? 'Home' : ''}",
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
);
        }
      ),
    );
  }
}
