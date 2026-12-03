import 'package:flutter/material.dart' hide Icons, FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/request_detail_bs_scene/request_detail_bs_scene_bloc.dart';
import 'package:kuick_studio_export_flutter/state/app/app_bloc.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/primary_button/primary_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/outline_button/outline_button.dart';
import 'package:kuick_studio_export_flutter/presentation/elements/pills_button/pills_button.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_file_upload_res_data.dart';
import 'package:kuick_studio_export_flutter/state/app/models/app_req_details_attachments_metadatas.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload/proof_upload.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/image_display/image_display.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/video_show/video_show.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/audio_play/audio_play.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload_photo/proof_upload_photo.dart';
import 'package:kuick_studio_export_flutter/presentation/modals/proof_upload_record/proof_upload_record.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/image_display/image_display_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/video_show/video_show_bloc.dart';
import 'package:kuick_studio_export_flutter/state/modals/audio_play/audio_play_bloc.dart';
import 'package:qlib/qlib.dart';
import 'package:app_router/app_router.dart';
import 'package:app_di/app_di.dart';

class RequestDetailBSSceneDesktop extends StatelessWidget {

  const RequestDetailBSSceneDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<RequestDetailBSSceneBloc>(
      create: (context) => RequestDetailBSSceneBloc(),
      child: Builder(
        builder: (context) {
          
          return QEffectListener(
effects: context.read<RequestDetailBSSceneBloc>().effects,
onEffect: (context, effect) {
switch (effect.kind) {
case UiEffectKind.dialog:
switch (effect.componentId) {
case '01A1AF7371687C22B27BBEA423CCF2CD': QDialog.show(context, ProofUpload(), alignment: Alignment.bottomCenter); break;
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
case '01A1B067E3C67F2A931A1902E70C7EEF': QDialog.show(context, ProofUploadRecord(), alignment: Alignment.bottomCenter); break;
default: break;
}
break;
case UiEffectKind.bottomSheet:
switch (effect.componentId) {
case '01A1B052C55474539E3EBD4408B0B4D7': QBottomSheet.show(context, ProofUploadPhoto()); break;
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
           key: const Key("727166d18876460e"),
           actions: QActions(
             onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTrigger727166d18876460eOnClickEvent());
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
               key: const Key("5d77a24c64dd45fa"),
               actions: QActions(
                 onLoad: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTrigger5d77a24c64dd45faOnLoadEvent());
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
                     height: "78vh",
                     minHeight: "auto",
                     overflowType: "visible",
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
                   key: const Key("933782e93a5e4a2d"),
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
                       key: const Key("f74515b571b04302"),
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
                   key: const Key("a5ec116db5564e8f"),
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
                         paddingBottom: "10px",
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
QFlex(
                       key: const Key("d7c9bb7968c7418e"),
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QParagraph(
                           key: const Key("fb666afec2da4a4e"),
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
                         QContainer(
                           key: const Key("346cc894516449cd"),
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
                               key: const Key("346cc894516449cd"),
                               pillsButton: context.watch<AppBloc>().state.usersReqDetailsData?.status?.toString(),
                             )),
                           ],
                         ),
                       ],
                     ),
QFlex(
                       key: const Key("16f33649edf9498c"),
                       actions: QActions(
                         onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTrigger16f33649edf9498cOnClickEvent());
      },
                       ),
                       pseudoState: QPseudoState(
                         normal: QPseudoStateStyle(
                           background: QBackground(
                             bgColor: "#00ECE9E1",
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
                             borderRadiusTopLeft: "24px",
                             borderRadiusTopRight: "24px",
                             borderRadiusBottomLeft: "24px",
                             borderRadiusBottomRight: "24px",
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
                           key: const Key("0e719d45f431447f"),
                           imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/close.svg",
                           fit: "contain",
                           color: "#FF000000",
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
                                 color: "#FF000000",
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
                   key: const Key("1d41e12e3ae04f3e"),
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
                         paddingTop: "10px",
                         paddingBottom: "100px",
                         marginLeft: "auto",
                         marginRight: "auto",
                         marginTop: "auto",
                         marginBottom: "auto",
                       ),
                       dimension: QDimension(
                         width: "100%",
                         height: "60vh",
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
                       key: const Key("12a34f11f9c34540"),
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
                               direction: "Vertical",
                               mainAxisAlignment: "start",
                               crossAxisAlignment: "start",
                               columnGap: "12px",
                               flexChildGrow: "0",
                               flexChildShrink: "1",
                               flexChildOrder: "0",
                             ),
                             grid: GridProp(
                               hSpace: "12px",
                             ),
                           ),
                         ),
                       ),
                       children: [
QFlex(
                           key: const Key("20ab9c44315f42eb"),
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
                               key: const Key("297941475f114607"),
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
                                   key: const Key("63015ae8ea8c422a"),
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
                               key: const Key("76e7baf134d446f5"),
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
                                     key: const Key("6ed0f5e491d34376"),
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
                                           fontWeight: "600",
                                           color: "#FF292F2B",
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
                                 QBlocSelector<AppBloc, AppState, AppState>(
                                   selector: (state) => state,
                                   builder: (context, appState) => QParagraph(
                                     key: const Key("f1193bfe0e6f4e67"),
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
                                         content: appState.usersReqDetailsData == null ? null : qTry(() => (appState.usersReqDetailsData as dynamic)?.label)?.toString() ?? "",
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
                           key: const Key("ef4f07c8f4144a1a"),
                           pseudoState: QPseudoState(
                             normal: QPseudoStateStyle(
                               background: QBackground(
                                 bgColor: "borderColor",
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
                                 height: "1px",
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
QParagraph(
                           key: const Key("2ca4bb273de34409"),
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
                                 fontSize: "15px",
                                 fontWeight: "400",
                                 color: "#FF292F2B",
                                 fontFamily: "DM Sans",
                                 height: "1.45px",
                                 textAlign: "left",
                                 backgroundType: "solid",
                               ),
                               content: "“Fresh towels, please — 2 bath, 2 hand.”",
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
                           key: const Key("e940f85cfe3040ca"),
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
                                   rowGap: "6px",
                                   flexChildGrow: "0",
                                   flexChildShrink: "1",
                                   flexChildOrder: "0",
                                 ),
                                 grid: GridProp(
                                   vSpace: "6px",
                                 ),
                               ),
                             ),
                           ),
                           children: [
                             QImage(
                               key: const Key("2bb4c82bd4704f09"),
                               imageUrl: "https://cdn.jsdelivr.net/npm/@mdi/svg/svg/clock-outline.svg",
                               fit: "contain",
                               color: "#FF777A73",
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
                                     minWidth: "16px",
                                     minHeight: "16px",
                                   ),
                                   textStyle: QTextStyle(
                                     color: "#FF777A73",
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
                             QWrapper(
                               child: Builder(
                                 builder: (context) {
                                   return QParagraph(
                               key: const Key("dfe05a2866524475"),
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
                                         content: "Requested at ${forMatDate(context.watch<AppBloc>().state.usersReqDetailsData?.created_at, "dd-mm-yyyy hh:mm")}",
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
QParagraph(
                       key: const Key("5eab7393cf23401c"),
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
QFlex(
                       key: const Key("3e3cd97193544850"),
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
                           key: const Key("830807b4dc764392"),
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
                                 width: "30%",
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
                               key: const Key("a710dda4e846499a"),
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
                                   key: const Key("dfc7c776c5f94f66"),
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
                                       key: const Key("24f0dd9341454948"),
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
                               key: const Key("79b946a234c64ed5"),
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
                                   key: const Key("4b0587a737364501"),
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
QFlex(
                           key: const Key("26c35b672d6c48bc"),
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
                                 width: "30%",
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
                               key: const Key("8b738e3a18324d3d"),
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
                                 if (((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) || ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString())) ...[
QFlex(
                                     key: const Key("d7b5ff07dfc24733"),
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
                                         key: const Key("e533eca5110e471f"),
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
                                     key: const Key("5ade8ece8bab49af"),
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
                                         key: const Key("fb4f5bac772f40c2"),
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
                               key: const Key("2252a5733e27433b"),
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
                                   key: const Key("6c9bcab28a06443b"),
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
                                         color: "${((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? '#000000' : ((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('accepted').toString()) ? '#000000' : '#989898'}",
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
QFlex(
                           key: const Key("13310c426d1c476e"),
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
                                 width: "30%",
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
                                 key: const Key("e28de2af78da4eb4"),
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
                                     key: const Key("8064ab61c57c44c6"),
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
                                         key: const Key("a265f1966cd54d28"),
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
                                 key: const Key("685609ff10c84510"),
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
                                     key: const Key("993706b558064914"),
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
                                         key: const Key("a34f854c36c341cd"),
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
                               key: const Key("d4df21a6c2de4630"),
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
                                   key: const Key("7b4aed3237604880"),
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
                                         color: "${((context.watch<AppBloc>().state.usersReqDetailsData?.status).toString() == ('completed').toString()) ? '#000000' : '#989898'}",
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
QParagraph(
                       key: const Key("27cae40b618444f7"),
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
                       key: const Key("c69465ff45124a62"),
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
                           key: const Key("5fad736067284123"),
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
                               key: const Key("578ba74b9c604370"),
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
                                         content: "${toUpperCase(subString(context.watch<AppBloc>().state.usersReqDetailsData?.accepted_by_name, 0, 1))}${toUpperCase(subString(last(split(replaceFirst(replaceFirst(context.watch<AppBloc>().state.usersReqDetailsData?.accepted_by_name, " ", "("), " ", ")"), " ")), 0, 1))}",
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
                           key: const Key("f9942d8a715f454a"),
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
                                 key: const Key("99ea0e353b1b4052"),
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
                                     content: appState.usersReqDetailsData == null ? null : qTry(() => (appState.usersReqDetailsData as dynamic)?.accepted_by_name)?.toString() ?? "",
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
                             QWrapper(
                               child: Builder(
                                 builder: (context) {
                                   return QParagraph(
                               key: const Key("5d0e3b5fefdb4627"),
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
                                         content: "${context.watch<AppBloc>().state.usersReqDetailsData?.category} Staff",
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
                       key: const Key("488495260bb8437b"),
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QParagraph(
                           key: const Key("0c13113c9a7d40db"),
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
                                     content: "${((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'Your Request Attachments (optional)' : 'Your Completion Proof'}",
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
                           key: const Key("d490d50bddf04d19"),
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
                               key: const Key("9b1531a883f6452f"),
                               actions: QActions(
                                 onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTrigger9b1531a883f6452fOnClickEvent());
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
                                   key: const Key("f0f740d698c845e7"),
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
                                   key: const Key("3ed7dfcc57bd4dc9"),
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
                               key: const Key("200e4bdeb0ce416e"),
                               actions: QActions(
                                 onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTrigger200e4bdeb0ce416eOnClickEvent());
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
                                   key: const Key("5283d830c70d467f"),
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
                                   key: const Key("a356f2b231d54b83"),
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
                               key: const Key("ea0066bda070428e"),
                               actions: QActions(
                                 onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTriggerea0066bda070428eOnClickEvent());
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
                                   key: const Key("b3aff443f5d945f8"),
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
                                   key: const Key("dc955293ea3f4fee"),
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
                           key: const Key("0dcf0b0d07234fef"),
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
                               content: "Files you uploaded with your request.",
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
                             key: const Key("94705cf5974144d3"),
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
                                 key: const Key("1688609c20c34cb2"),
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
                                     repeaterId: "1688609c20c34cb2",
                                     itemCount: value.length,
                                     itemBuilder: (context, index) {
                                       final item = value[index];
                                       final item1688609c20c34cb2 = item;
                                       final index1688609c20c34cb2 = index;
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
                                             key: const Key("abd88420028d4fe5"),
                                             actions: QActions(
                                               onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTriggerabd88420028d4fe5OnClickEvent(item: item1688609c20c34cb2, itemIndex: index1688609c20c34cb2));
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
                                                 key: const Key("24ca56cafb404b6e"),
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
                                                     key: const Key("252684aceceb4ff0"),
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
                                                         key: const Key("ab79aff6768e47df"),
                                                               imageUrl: "${((item1688609c20c34cb2?.kind).toString() == ('image').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/picture1.svg' : ((item1688609c20c34cb2?.kind).toString() == ('video').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/film.png' : ((item1688609c20c34cb2?.kind).toString() == ('audio').toString()) ? 'https://kuick-image-cdn.redoq.host/abode/microphone1.png' : ''}",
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
                                                         key: const Key("28c6ea1304b74ec3"),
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
                                                             content: item1688609c20c34cb2?.name?.toString() ?? "",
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
                             key: const Key("31d73398c8e44bf2"),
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
                                 key: const Key("8b266f8d033f4099"),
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
                                     key: const Key("3f7e7e524ad24607"),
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
                                         key: const Key("67598242161a4e0f"),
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
QFlex(
                       key: const Key("58a18522844f4d62"),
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
                         QWrapper(
                           child: Builder(
                             builder: (context) {
                               return QParagraph(
                           key: const Key("c12f7609180042f0"),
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
                                     content: "${((context.watch<AppBloc>().state.loginData?.user?.role).toString() == ('user').toString()) ? 'Staff Completion Proof' : 'Guest Attachments'}",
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
                           key: const Key("828ce6b11a744c26"),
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
                                     content: "Photos or videos uploaded by ${context.watch<AppBloc>().state.loginData?.user?.role} after completing the service.",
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
                         if (qIsSet(context.watch<AppBloc>().state.reqDetailsAttachmentsMetadatas)) ...[
QContainer(
                             key: const Key("ebf3dfb2bc134f10"),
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
                                   minHeight: "100.00px",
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
                                 key: const Key("f928227df0d745e0"),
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
                                     repeaterId: "f928227df0d745e0",
                                     itemCount: value.length,
                                     itemBuilder: (context, index) {
                                       final item = value[index];
                                       final itemf928227df0d745e0 = item;
                                       final indexf928227df0d745e0 = index;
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
                                             key: const Key("556f03e474944c7c"),
                                             actions: QActions(
                                               onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTrigger556f03e474944c7cOnClickEvent(item: itemf928227df0d745e0, itemIndex: indexf928227df0d745e0));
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
                                                 key: const Key("fe3980beab3e4818"),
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
                                                     key: const Key("59d168629f944a79"),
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
                                                       if ((itemf928227df0d745e0?.kind).toString() == ('image').toString()) ...[
QImage(
                                                           key: const Key("4012f29b65474969"),
                                                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/picture1.svg",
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
                                                         ),
                                                       ] else if ((itemf928227df0d745e0?.kind).toString() == ('video').toString()) ...[
QImage(
                                                           key: const Key("cf6b6d0026484956"),
                                                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/film.png",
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
                                                         ),
                                                       ] else ...[
QImage(
                                                           key: const Key("13ddaf3f264f4a92"),
                                                           imageUrl: "https://kuick-image-cdn.redoq.host/abode/microphone1.png",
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
                                                         ),
                                                       ],
QParagraph(
                                                         key: const Key("dfc81986697944d3"),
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
                                                               width: "68%",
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
                                                             content: itemf928227df0d745e0?.name?.toString() ?? "",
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
                             key: const Key("cadbfac1bab84e51"),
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
                                 key: const Key("52409b565bb44899"),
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
                                     key: const Key("248729953aca4dd8"),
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
                                         key: const Key("274b2b9ecd634598"),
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
QFlex(
                       key: const Key("c5c2c4630c714938"),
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
                           key: const Key("56aabdb618ad471b"),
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
                             QWrapper(child: const PrimaryButton(key: Key("56aabdb618ad471b"))),
                           ],
                         ),
                         QContainer(
                           key: const Key("634ceed85a554481"),
                           actions: QActions(
                             onClick: () {
        context.read<RequestDetailBSSceneBloc>().add(RequestDetailBSSceneTrigger634ceed85a554481OnClickEvent());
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
                             QWrapper(child: OutlineButton(
                               key: const Key("634ceed85a554481"),
                               cancelRequest: context.watch<AppBloc>().state.cancelBtn?.toString(),
                             )),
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
