import 'package:flutter/material.dart';
import 'package:app_router/app_router.dart';
import 'package:qlib/qlib.dart';
import 'package:kuick_studio_export_flutter/seo/seo_meta.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/log_in/log_in.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/home_main/home_main.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/new_request/new_request.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/request_sent/request_sent.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/request_details/request_details.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/admin_settings/admin_settings.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/staff_list/staff_list.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/edit_staff/edit_staff.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/staff_login/staff_login.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/staff_home/staff_home.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/staff_request_pending/staff_request_pending.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/staff_request_accept/staff_request_accept.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/staff_cancelled_and_status_update/staff_cancelled_and_status_update.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/sched/sched.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/condition_builder/condition_builder.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/servives_list/servives_list.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/room_list/room_list.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/edit_room/edit_room.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/edit_service/edit_service.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/notifications/notifications.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/user_list/user_list.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/edit_user/edit_user.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/all_request_page/all_request_page.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/add_staff/add_staff.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/add_user/add_user.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/add_service/add_service.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/add_room/add_room.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/test2/test2.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/splash/splash.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/request_page_new/request_page_new.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/tan_new_demo/tan_new_demo.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/all_request_new/all_request_new.dart';
import 'package:kuick_studio_export_flutter/presentation/pages/shimmer_test/shimmer_test.dart';
import 'package:kuick_studio_export_flutter/presentation/layouts/base_layout/base_layout.dart';
import 'package:kuick_studio_export_flutter/presentation/layouts/nav_bar/nav_bar.dart';

import 'package:kuick_studio_export_flutter/core/routes/route_args.dart';

/// Initializes the application's routing abstraction layer.
///
/// Pages are grouped under their linked layout (cms_page_Skeleton) as shell
/// routes: each layout is an [AppLayoutRoute] (go_router ShellRoute) that stays
/// mounted while its child pages swap, so shared chrome (header/footer) is not
/// rebuilt on every in-layout navigation. Pages with no layout link fall back to
/// the BaseLayout shell.
void initializeAppRouter() {
  GoRouterAdapter.init(
    initialLocation: '/log-in',
    observers: [qFormRouteObserver, qSeoRouteObserver, qScreenshotRouteObserver, qWakeLockRouteObserver],
    routes: [
      AppLayoutRoute(
        builder: (context, state, child) => BaseLayout(body: child),
        routes: [
          AppRoute(
            path: '/log-in',
            name: 'log-in',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const LogIn();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/new-request',
            name: 'new-request',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const NewRequest();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/request-sent',
            name: 'request-sent',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const RequestSent();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/request-details',
            name: 'request-details',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const RequestDetails();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/staff-list',
            name: 'staff-list',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const StaffList();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/edit-staff',
            name: 'edit-staff',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const EditStaff();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/staff-login',
            name: 'staff-login',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const StaffLogin();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/staff-home',
            name: 'staff-home',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const StaffHome();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/staff-request-pending',
            name: 'staff-request-pending',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const StaffRequestPending();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/staff-request-accept',
            name: 'staff-request-accept',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const StaffRequestAccept();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/staff-cancelled-and-status-update',
            name: 'staff-cancelled-and-status-update',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const StaffCancelledAndStatusUpdate();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/sched',
            name: 'sched',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const Sched();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/conditionbuilder',
            name: 'conditionbuilder',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const ConditionBuilder();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/servives-list',
            name: 'servives-list',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const ServivesList();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/room-list',
            name: 'room-list',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const RoomList();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/edit-room',
            name: 'edit-room',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const EditRoom();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/edit-service',
            name: 'edit-service',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const EditService();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/notifications',
            name: 'notifications',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const Notifications();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/user-list',
            name: 'user-list',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const UserList();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/edit-user',
            name: 'edit-user',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const EditUser();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/all-request-page',
            name: 'all-request-page',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const AllRequestPage();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/add-staff',
            name: 'add-staff',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const AddStaff();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/add-user',
            name: 'add-user',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const AddUser();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/add-service',
            name: 'add-service',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const AddService();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/add-room',
            name: 'add-room',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const AddRoom();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/test2',
            name: 'test2',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const Test2();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/splash',
            name: 'splash',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const Splash();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/request-page-new',
            name: 'request-page-new',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const RequestPageNew();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/tan-new-demo',
            name: 'tan-new-demo',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const TanNewDemo();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/all-request-new',
            name: 'all-request-new',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const AllRequestNew();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/shimmer-test',
            name: 'shimmer-test',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const ShimmerTest();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
        ],
      ),
      AppLayoutRoute(
        builder: (context, state, child) => NavBar(body: child),
        routes: [
          AppRoute(
            path: '/home-main',
            name: 'home-main',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const HomeMain();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
          AppRoute(
            path: '/admin-settings',
            name: 'admin-settings',
            builder: (context, state) {
              final bool allowBack = (state.data is Map) ? (state.data as Map)['allowBackNavigation'] as bool? ?? true : true;
              Widget page = const AdminSettings();
  
              if (!allowBack) {
                page = PopScope(canPop: false, child: page);
              }

              return page;
            },
          ),
        ],
      ),
    ],
  );
}
