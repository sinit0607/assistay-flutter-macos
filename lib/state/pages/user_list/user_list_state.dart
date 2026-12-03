part of 'user_list_bloc.dart';

    enum Scene {
        userListScene,
    }


class UserListState extends Equatable {
        final Scene currentScene;
        final String selectedRoleActive;
        final List<UserListUsersRoleTab> usersRoleTab;
        final String selectedTabRole;
        final int allTab;
        final int adminTab;
        final int userTab;

    const UserListState({
        required this.currentScene,
        required this.selectedRoleActive,
        required this.usersRoleTab,
        required this.selectedTabRole,
        required this.allTab,
        required this.adminTab,
        required this.userTab,
    });

    factory UserListState.initial() => UserListState(
        currentScene: Scene.userListScene,
        selectedRoleActive: '',
        usersRoleTab: const [UserListUsersRoleTab(name: 'All', value: 'all', is_selected: false, Current_Index: UserListUsersRoleTabCurrentIndex.empty), UserListUsersRoleTab(name: 'Admin', value: 'admin', is_selected: false, Current_Index: UserListUsersRoleTabCurrentIndex.empty), UserListUsersRoleTab(name: 'User', value: 'user', is_selected: false, Current_Index: UserListUsersRoleTabCurrentIndex.empty), UserListUsersRoleTab(name: 'Staff', value: 'staff', is_selected: false, Current_Index: UserListUsersRoleTabCurrentIndex.empty)],
        selectedTabRole: '',
        allTab: 0,
        adminTab: 0,
        userTab: 0,
    );

    UserListState copyWith({
        Scene? currentScene,
        String? selectedRoleActive,
        List<UserListUsersRoleTab>? usersRoleTab,
        String? selectedTabRole,
        int? allTab,
        int? adminTab,
        int? userTab,
    }) {
    return UserListState(
        currentScene: currentScene ?? this.currentScene,
        selectedRoleActive: selectedRoleActive ?? this.selectedRoleActive,
        usersRoleTab: usersRoleTab ?? this.usersRoleTab,
        selectedTabRole: selectedTabRole ?? this.selectedTabRole,
        allTab: allTab ?? this.allTab,
        adminTab: adminTab ?? this.adminTab,
        userTab: userTab ?? this.userTab,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    selectedRoleActive,
    usersRoleTab,
    selectedTabRole,
    allTab,
    adminTab,
    userTab,
];
}
