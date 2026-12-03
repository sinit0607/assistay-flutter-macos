part of 'all_request_page_bloc.dart';

    enum Scene {
        allRequestPageScene,
    }


class AllRequestPageState extends Equatable {
        final Scene currentScene;
        final List<AllRequestPageReqDataList> reqDataList;
        final List<AllRequestPagePendingReqList> pendingReqList;
        final List<AllRequestPageCompletedReqList> completedReqList;
        final List<AllRequestPageCancelledReqListData> cancelledReqListData;
        final String selectedTab;
        final String allReqListLoading;

    const AllRequestPageState({
        required this.currentScene,
        required this.reqDataList,
        required this.pendingReqList,
        required this.completedReqList,
        required this.cancelledReqListData,
        required this.selectedTab,
        required this.allReqListLoading,
    });

    factory AllRequestPageState.initial() => AllRequestPageState(
        currentScene: Scene.allRequestPageScene,
        reqDataList: const [],
        pendingReqList: const [],
        completedReqList: const [],
        cancelledReqListData: const [],
        selectedTab: '',
        allReqListLoading: 'false',
    );

    AllRequestPageState copyWith({
        Scene? currentScene,
        List<AllRequestPageReqDataList>? reqDataList,
        List<AllRequestPagePendingReqList>? pendingReqList,
        List<AllRequestPageCompletedReqList>? completedReqList,
        List<AllRequestPageCancelledReqListData>? cancelledReqListData,
        String? selectedTab,
        String? allReqListLoading,
    }) {
    return AllRequestPageState(
        currentScene: currentScene ?? this.currentScene,
        reqDataList: reqDataList ?? this.reqDataList,
        pendingReqList: pendingReqList ?? this.pendingReqList,
        completedReqList: completedReqList ?? this.completedReqList,
        cancelledReqListData: cancelledReqListData ?? this.cancelledReqListData,
        selectedTab: selectedTab ?? this.selectedTab,
        allReqListLoading: allReqListLoading ?? this.allReqListLoading,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    reqDataList,
    pendingReqList,
    completedReqList,
    cancelledReqListData,
    selectedTab,
    allReqListLoading,
];
    Map<String, dynamic> toMap() {
    return {
            'selectedTab': _stateValueToJson(selectedTab),
    };
    }

    static AllRequestPageState fromMap(Map<String, dynamic> map) {
    return AllRequestPageState(
        currentScene: Scene.allRequestPageScene,
            reqDataList: const [],
            pendingReqList: const [],
            completedReqList: const [],
            cancelledReqListData: const [],
            selectedTab: _stateValueToString(map['selectedTab']) ?? '',
            allReqListLoading: 'false',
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
