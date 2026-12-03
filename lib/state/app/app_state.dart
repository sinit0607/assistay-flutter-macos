part of 'app_bloc.dart';



class AppState extends Equatable {
        final String emptyValue;
        final String baseUrl;
        final String selectedService;
        final List<AppRoomList> roomList;
        final String token;
        final AppSelectedRoom selectedRoom;
        final AppLoginData loginData;
        final List<AppMyRequestList> myRequestList;
        final List<AppCategoryList> categoryList;
        final AppSelectedCategory selectedCategory;
        final AppCreatedRequestData createdRequestData;
        final AppToast toast;
        final List<AppStaffListData> staffListData;
        final String navbarActiveBtn;
        final String reqDetailsClickedId;
        final AppReqDetailsData reqDetailsData;
        final String logoutBtn;
        final AppEmptyObject emptyObject;
        final List<AppStaffHomeReqList> staffHomeReqList;
        final String selectedReqData;
        final AppSelectedReqDataObject selectedReqDataObject;
        final List<AppUserList> userList;
        final List<AppStaffAcceptedReqList> staffAcceptedReqList;
        final List<AppStaffCompletedList> staffCompletedList;
        final String cancelRequest;
        final String cancelBtn;
        final AppSelectedRoomForEdit selectedRoomForEdit;
        final AppSelectedServiceForEdit selectedServiceForEdit;
        final AppSelectedUserForEdit selectedUserForEdit;
        final String saveBtnProps;
        final String imageBucketFile;
        final AppFileUploadRes fileUploadRes;
        final AppUsersReqDetailsData usersReqDetailsData;
        final List<AppNoticationData> noticationData;
        final String deviceToken;
        final String deviceType;
        final String emptyString;
        final AppSummary summary;
        final List<AppAllRequestData> allRequestData;
        final AppReqCountSammary reqCountSammary;
        final List<AppReqDetailsAttachments> reqDetailsAttachments;
        final List<AppReqDetailsAttachmentsMetadatas> reqDetailsAttachmentsMetadatas;
        final List<AppFileUploadResData> fileUploadResData;
        final AppAttachedmentDataObject attachedmentDataObject;
        final AppReqSentPageReqDetails reqSentPageReqDetails;
        final String newReqId;
        final String audioId;
        final String playPauseStatus;
        final AppSelectedStaffForEdit selectedStaffForEdit;
        final String updateBtnProps;

    const AppState({
        required this.emptyValue,
        required this.baseUrl,
        required this.selectedService,
        required this.roomList,
        required this.token,
        required this.selectedRoom,
        required this.loginData,
        required this.myRequestList,
        required this.categoryList,
        required this.selectedCategory,
        required this.createdRequestData,
        required this.toast,
        required this.staffListData,
        required this.navbarActiveBtn,
        required this.reqDetailsClickedId,
        required this.reqDetailsData,
        required this.logoutBtn,
        required this.emptyObject,
        required this.staffHomeReqList,
        required this.selectedReqData,
        required this.selectedReqDataObject,
        required this.userList,
        required this.staffAcceptedReqList,
        required this.staffCompletedList,
        required this.cancelRequest,
        required this.cancelBtn,
        required this.selectedRoomForEdit,
        required this.selectedServiceForEdit,
        required this.selectedUserForEdit,
        required this.saveBtnProps,
        required this.imageBucketFile,
        required this.fileUploadRes,
        required this.usersReqDetailsData,
        required this.noticationData,
        required this.deviceToken,
        required this.deviceType,
        required this.emptyString,
        required this.summary,
        required this.allRequestData,
        required this.reqCountSammary,
        required this.reqDetailsAttachments,
        required this.reqDetailsAttachmentsMetadatas,
        required this.fileUploadResData,
        required this.attachedmentDataObject,
        required this.reqSentPageReqDetails,
        required this.newReqId,
        required this.audioId,
        required this.playPauseStatus,
        required this.selectedStaffForEdit,
        required this.updateBtnProps,
    });

    factory AppState.initial() => AppState(
        emptyValue: '',
        baseUrl: 'https://api-558-55.kuickstudio.apigen.redoq.host',
        selectedService: '',
        roomList: const [],
        token: '',
        selectedRoom: AppSelectedRoom(code: null, name: null, id: null),
        loginData: AppLoginData(user: AppLoginDataUser.empty, token: null),
        myRequestList: const [],
        categoryList: const [],
        selectedCategory: AppSelectedCategory(name: null, icon: null, id: null),
        createdRequestData: AppCreatedRequestData(),
        toast: AppToast(msg: '', status: ''),
        staffListData: const [],
        navbarActiveBtn: 'home',
        reqDetailsClickedId: '',
        reqDetailsData: AppReqDetailsData(),
        logoutBtn: 'Log out',
        emptyObject: AppEmptyObject(),
        staffHomeReqList: const [AppStaffHomeReqList(id: 121, status: 'pending', note: null, room_id: 1, room: 'Master Bedroom', category_id: 1, category: 'Kitchen', category_icon: 'restaurant', label: 'Kitchen · Master Bedroom', accepted_by: null, accepted_by_name: null, created_at: '2026-10-31 21:33:23', accepted_at: null, completed_at: null, cancelled_at: null, requester_id: 1, requester: 'Owner (Admin)', requester_phone: '+91 90000 00001')],
        selectedReqData: '',
        selectedReqDataObject: AppSelectedReqDataObject(created_at: null, label: null, category: null, requester: null, status: null, category_icon: null, id: null, accepted_at: null, note: null),
        userList: const [],
        staffAcceptedReqList: const [AppStaffAcceptedReqList(id: 151, status: 'pending', note: null, room_id: 1, room: 'Master Bedroom', category_id: 1, category: 'Kitchen', category_icon: 'restaurant', label: 'Kitchen · Master Bedroom', accepted_by: null, accepted_by_name: null, created_at: '2026-11-02 06:51:30', accepted_at: null, completed_at: null, cancelled_at: null, requester_id: 1, requester: 'Owner (Admin)', requester_phone: '+91 90000 00001')],
        staffCompletedList: const [AppStaffCompletedList(id: 152, status: 'accepted', note: null, room_id: 1, room: 'Master Bedroom', category_id: 1, category: 'Kitchen', category_icon: 'restaurant', label: 'Kitchen · Master Bedroom', accepted_by: 11, accepted_by_name: 'Ravi (Chef)', created_at: '2026-11-02 06:53:54', accepted_at: '2026-11-02 07:23:56', completed_at: null, cancelled_at: null, requester_id: 1, requester: 'Owner (Admin)', requester_phone: '+91 90000 0001')],
        cancelRequest: 'Cancel Request',
        cancelBtn: 'Cancel',
        selectedRoomForEdit: AppSelectedRoomForEdit(id: null),
        selectedServiceForEdit: AppSelectedServiceForEdit(id: null),
        selectedUserForEdit: AppSelectedUserForEdit(username: null, display_name: null, role: null, is_active: null, id: null),
        saveBtnProps: 'Save',
        imageBucketFile: '',
        fileUploadRes: AppFileUploadRes(data: AppFileUploadResDataPayload.empty, link: AppFileUploadResLink.empty),
        usersReqDetailsData: AppUsersReqDetailsData(created_at: null, category: null, accepted_by_name: null, status: null, note: null, room_id: null, room: null, requester: null, accepted_at: null, id: null, category_icon: null, label: null, accepted_by: null),
        noticationData: const [],
        deviceToken: '',
        deviceType: 'web',
        emptyString: '',
        summary: AppSummary(newValue: 4, accepted: 7, done_today: 1),
        allRequestData: const [],
        reqCountSammary: AppReqCountSammary(all: 1, pending: 1, accepted: 1, completed: 1, cancelled: 1),
        reqDetailsAttachments: const [],
        reqDetailsAttachmentsMetadatas: const [],
        fileUploadResData: const [],
        attachedmentDataObject: AppAttachedmentDataObject(kind: 'image', name: 'camera-1794582003439.jpg', url: 'http://api-558-55.kuickstudio.apigen.redoq.host/files/6774c7b5a2707b26c805ba6ee4ec11d1?exp=1794582299&sig=55417998.s7eYYmtb8vMiale05pR7mKSALf9MQLK9j51jpw9VmUA', link: null),
        reqSentPageReqDetails: AppReqSentPageReqDetails(category: null, room: null, id: null, note: null),
        newReqId: '',
        audioId: '',
        playPauseStatus: 'play',
        selectedStaffForEdit: AppSelectedStaffForEdit(display_name: null, categories: const [], username: null, phone: null, is_active: null, id: null, category_id: null, name: null),
        updateBtnProps: 'Update',
    );

    AppState copyWith({
        String? emptyValue,
        String? baseUrl,
        String? selectedService,
        List<AppRoomList>? roomList,
        String? token,
        AppSelectedRoom? selectedRoom,
        AppLoginData? loginData,
        List<AppMyRequestList>? myRequestList,
        List<AppCategoryList>? categoryList,
        AppSelectedCategory? selectedCategory,
        AppCreatedRequestData? createdRequestData,
        AppToast? toast,
        List<AppStaffListData>? staffListData,
        String? navbarActiveBtn,
        String? reqDetailsClickedId,
        AppReqDetailsData? reqDetailsData,
        String? logoutBtn,
        AppEmptyObject? emptyObject,
        List<AppStaffHomeReqList>? staffHomeReqList,
        String? selectedReqData,
        AppSelectedReqDataObject? selectedReqDataObject,
        List<AppUserList>? userList,
        List<AppStaffAcceptedReqList>? staffAcceptedReqList,
        List<AppStaffCompletedList>? staffCompletedList,
        String? cancelRequest,
        String? cancelBtn,
        AppSelectedRoomForEdit? selectedRoomForEdit,
        AppSelectedServiceForEdit? selectedServiceForEdit,
        AppSelectedUserForEdit? selectedUserForEdit,
        String? saveBtnProps,
        String? imageBucketFile,
        AppFileUploadRes? fileUploadRes,
        AppUsersReqDetailsData? usersReqDetailsData,
        List<AppNoticationData>? noticationData,
        String? deviceToken,
        String? deviceType,
        String? emptyString,
        AppSummary? summary,
        List<AppAllRequestData>? allRequestData,
        AppReqCountSammary? reqCountSammary,
        List<AppReqDetailsAttachments>? reqDetailsAttachments,
        List<AppReqDetailsAttachmentsMetadatas>? reqDetailsAttachmentsMetadatas,
        List<AppFileUploadResData>? fileUploadResData,
        AppAttachedmentDataObject? attachedmentDataObject,
        AppReqSentPageReqDetails? reqSentPageReqDetails,
        String? newReqId,
        String? audioId,
        String? playPauseStatus,
        AppSelectedStaffForEdit? selectedStaffForEdit,
        String? updateBtnProps,
    }) {
    return AppState(
        emptyValue: emptyValue ?? this.emptyValue,
        baseUrl: baseUrl ?? this.baseUrl,
        selectedService: selectedService ?? this.selectedService,
        roomList: roomList ?? this.roomList,
        token: token ?? this.token,
        selectedRoom: selectedRoom ?? this.selectedRoom,
        loginData: loginData ?? this.loginData,
        myRequestList: myRequestList ?? this.myRequestList,
        categoryList: categoryList ?? this.categoryList,
        selectedCategory: selectedCategory ?? this.selectedCategory,
        createdRequestData: createdRequestData ?? this.createdRequestData,
        toast: toast ?? this.toast,
        staffListData: staffListData ?? this.staffListData,
        navbarActiveBtn: navbarActiveBtn ?? this.navbarActiveBtn,
        reqDetailsClickedId: reqDetailsClickedId ?? this.reqDetailsClickedId,
        reqDetailsData: reqDetailsData ?? this.reqDetailsData,
        logoutBtn: logoutBtn ?? this.logoutBtn,
        emptyObject: emptyObject ?? this.emptyObject,
        staffHomeReqList: staffHomeReqList ?? this.staffHomeReqList,
        selectedReqData: selectedReqData ?? this.selectedReqData,
        selectedReqDataObject: selectedReqDataObject ?? this.selectedReqDataObject,
        userList: userList ?? this.userList,
        staffAcceptedReqList: staffAcceptedReqList ?? this.staffAcceptedReqList,
        staffCompletedList: staffCompletedList ?? this.staffCompletedList,
        cancelRequest: cancelRequest ?? this.cancelRequest,
        cancelBtn: cancelBtn ?? this.cancelBtn,
        selectedRoomForEdit: selectedRoomForEdit ?? this.selectedRoomForEdit,
        selectedServiceForEdit: selectedServiceForEdit ?? this.selectedServiceForEdit,
        selectedUserForEdit: selectedUserForEdit ?? this.selectedUserForEdit,
        saveBtnProps: saveBtnProps ?? this.saveBtnProps,
        imageBucketFile: imageBucketFile ?? this.imageBucketFile,
        fileUploadRes: fileUploadRes ?? this.fileUploadRes,
        usersReqDetailsData: usersReqDetailsData ?? this.usersReqDetailsData,
        noticationData: noticationData ?? this.noticationData,
        deviceToken: deviceToken ?? this.deviceToken,
        deviceType: deviceType ?? this.deviceType,
        emptyString: emptyString ?? this.emptyString,
        summary: summary ?? this.summary,
        allRequestData: allRequestData ?? this.allRequestData,
        reqCountSammary: reqCountSammary ?? this.reqCountSammary,
        reqDetailsAttachments: reqDetailsAttachments ?? this.reqDetailsAttachments,
        reqDetailsAttachmentsMetadatas: reqDetailsAttachmentsMetadatas ?? this.reqDetailsAttachmentsMetadatas,
        fileUploadResData: fileUploadResData ?? this.fileUploadResData,
        attachedmentDataObject: attachedmentDataObject ?? this.attachedmentDataObject,
        reqSentPageReqDetails: reqSentPageReqDetails ?? this.reqSentPageReqDetails,
        newReqId: newReqId ?? this.newReqId,
        audioId: audioId ?? this.audioId,
        playPauseStatus: playPauseStatus ?? this.playPauseStatus,
        selectedStaffForEdit: selectedStaffForEdit ?? this.selectedStaffForEdit,
        updateBtnProps: updateBtnProps ?? this.updateBtnProps,
    );
    }

@override
List<Object?> get props => [
    emptyValue,
    baseUrl,
    selectedService,
    roomList,
    token,
    selectedRoom,
    loginData,
    myRequestList,
    categoryList,
    selectedCategory,
    createdRequestData,
    toast,
    staffListData,
    navbarActiveBtn,
    reqDetailsClickedId,
    reqDetailsData,
    logoutBtn,
    emptyObject,
    staffHomeReqList,
    selectedReqData,
    selectedReqDataObject,
    userList,
    staffAcceptedReqList,
    staffCompletedList,
    cancelRequest,
    cancelBtn,
    selectedRoomForEdit,
    selectedServiceForEdit,
    selectedUserForEdit,
    saveBtnProps,
    imageBucketFile,
    fileUploadRes,
    usersReqDetailsData,
    noticationData,
    deviceToken,
    deviceType,
    emptyString,
    summary,
    allRequestData,
    reqCountSammary,
    reqDetailsAttachments,
    reqDetailsAttachmentsMetadatas,
    fileUploadResData,
    attachedmentDataObject,
    reqSentPageReqDetails,
    newReqId,
    audioId,
    playPauseStatus,
    selectedStaffForEdit,
    updateBtnProps,
];
    Map<String, dynamic> toMap() {
    return {
            'token': _stateValueToJson(token),
            'loginData': _stateValueToJson(loginData),
            'categoryList': _stateValueToJson(categoryList),
            'reqDetailsClickedId': _stateValueToJson(reqDetailsClickedId),
    };
    }

    static AppState fromMap(Map<String, dynamic> map) {
    return AppState(
            emptyValue: '',
            baseUrl: 'https://api-558-55.kuickstudio.apigen.redoq.host',
            selectedService: '',
            roomList: const [],
            token: _stateValueToString(map['token']) ?? '',
            selectedRoom: AppSelectedRoom(code: null, name: null, id: null),
            loginData: _stateModelFromJson<AppLoginData>(map['loginData'], AppLoginData.fromJson) ?? AppLoginData(user: AppLoginDataUser.empty, token: null),
            myRequestList: const [],
            categoryList: map['categoryList'] != null ? AppCategoryList.listFromJsonValue(map['categoryList']) : const [],
            selectedCategory: AppSelectedCategory(name: null, icon: null, id: null),
            createdRequestData: AppCreatedRequestData(),
            toast: AppToast(msg: '', status: ''),
            staffListData: const [],
            navbarActiveBtn: 'home',
            reqDetailsClickedId: _stateValueToString(map['reqDetailsClickedId']) ?? '',
            reqDetailsData: AppReqDetailsData(),
            logoutBtn: 'Log out',
            emptyObject: AppEmptyObject(),
            staffHomeReqList: const [AppStaffHomeReqList(id: 121, status: 'pending', note: null, room_id: 1, room: 'Master Bedroom', category_id: 1, category: 'Kitchen', category_icon: 'restaurant', label: 'Kitchen · Master Bedroom', accepted_by: null, accepted_by_name: null, created_at: '2026-10-31 21:33:23', accepted_at: null, completed_at: null, cancelled_at: null, requester_id: 1, requester: 'Owner (Admin)', requester_phone: '+91 90000 00001')],
            selectedReqData: '',
            selectedReqDataObject: AppSelectedReqDataObject(created_at: null, label: null, category: null, requester: null, status: null, category_icon: null, id: null, accepted_at: null, note: null),
            userList: const [],
            staffAcceptedReqList: const [AppStaffAcceptedReqList(id: 151, status: 'pending', note: null, room_id: 1, room: 'Master Bedroom', category_id: 1, category: 'Kitchen', category_icon: 'restaurant', label: 'Kitchen · Master Bedroom', accepted_by: null, accepted_by_name: null, created_at: '2026-11-02 06:51:30', accepted_at: null, completed_at: null, cancelled_at: null, requester_id: 1, requester: 'Owner (Admin)', requester_phone: '+91 90000 00001')],
            staffCompletedList: const [AppStaffCompletedList(id: 152, status: 'accepted', note: null, room_id: 1, room: 'Master Bedroom', category_id: 1, category: 'Kitchen', category_icon: 'restaurant', label: 'Kitchen · Master Bedroom', accepted_by: 11, accepted_by_name: 'Ravi (Chef)', created_at: '2026-11-02 06:53:54', accepted_at: '2026-11-02 07:23:56', completed_at: null, cancelled_at: null, requester_id: 1, requester: 'Owner (Admin)', requester_phone: '+91 90000 0001')],
            cancelRequest: 'Cancel Request',
            cancelBtn: 'Cancel',
            selectedRoomForEdit: AppSelectedRoomForEdit(id: null),
            selectedServiceForEdit: AppSelectedServiceForEdit(id: null),
            selectedUserForEdit: AppSelectedUserForEdit(username: null, display_name: null, role: null, is_active: null, id: null),
            saveBtnProps: 'Save',
            imageBucketFile: '',
            fileUploadRes: AppFileUploadRes(data: AppFileUploadResDataPayload.empty, link: AppFileUploadResLink.empty),
            usersReqDetailsData: AppUsersReqDetailsData(created_at: null, category: null, accepted_by_name: null, status: null, note: null, room_id: null, room: null, requester: null, accepted_at: null, id: null, category_icon: null, label: null, accepted_by: null),
            noticationData: const [],
            deviceToken: '',
            deviceType: 'web',
            emptyString: '',
            summary: AppSummary(newValue: 4, accepted: 7, done_today: 1),
            allRequestData: const [],
            reqCountSammary: AppReqCountSammary(all: 1, pending: 1, accepted: 1, completed: 1, cancelled: 1),
            reqDetailsAttachments: const [],
            reqDetailsAttachmentsMetadatas: const [],
            fileUploadResData: const [],
            attachedmentDataObject: AppAttachedmentDataObject(kind: 'image', name: 'camera-1794582003439.jpg', url: 'http://api-558-55.kuickstudio.apigen.redoq.host/files/6774c7b5a2707b26c805ba6ee4ec11d1?exp=1794582299&sig=55417998.s7eYYmtb8vMiale05pR7mKSALf9MQLK9j51jpw9VmUA', link: null),
            reqSentPageReqDetails: AppReqSentPageReqDetails(category: null, room: null, id: null, note: null),
            newReqId: '',
            audioId: '',
            playPauseStatus: 'play',
            selectedStaffForEdit: AppSelectedStaffForEdit(display_name: null, categories: const [], username: null, phone: null, is_active: null, id: null, category_id: null, name: null),
            updateBtnProps: 'Update',
    );
    }

    static Object? _stateValueToJson(Object? value) {
        if (value == null) return null;
        if (value is List) return value.map(_stateValueToJson).toList();
        if (value is Map) {
            return value.map((key, item) => MapEntry(key.toString(), _stateValueToJson(item)));
        }
        if (value is num || value is String || value is bool) return value;
        try {
            return (value as dynamic).toJson();
        } catch (_) {
            return value.toString();
        }
    }

    static T? _stateModelFromJson<T>(Object? value, T Function(Map<String, dynamic>) fromJson) {
        if (value is T) return value;
        if (value is Map<String, dynamic>) return fromJson(value);
        if (value is Map) return fromJson(Map<String, dynamic>.from(value));
        return null;
    }

    static String? _stateValueToString(Object? value) {
        if (value == null) return null;
        return value.toString();
    }

    static int? _stateValueToInt(Object? value) {
        if (value == null) return null;
        if (value is int) return value;
        if (value is double) return value.toInt();
        if (value is num) return value.toInt();
        return int.tryParse(value.toString());
    }

    static double? _stateValueToDouble(Object? value) {
        if (value == null) return null;
        if (value is double) return value;
        if (value is int) return value.toDouble();
        if (value is num) return value.toDouble();
        return double.tryParse(value.toString());
    }

    static num? _stateValueToNum(Object? value) {
        if (value == null) return null;
        if (value is num) return value;
        return num.tryParse(value.toString());
    }

    static bool? _stateValueToBool(Object? value) {
        if (value == null) return null;
        if (value is bool) return value;
        if (value is num) return value != 0;
        final lower = value.toString().toLowerCase().trim();
        if (lower == 'true' || lower == '1') return true;
        if (lower == 'false' || lower == '0') return false;
        return null;
    }
}
