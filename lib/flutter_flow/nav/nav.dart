import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? AuthPageWidget() : FirstpageCopyWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? AuthPageWidget()
              : FirstpageCopyWidget(),
        ),
        FFRoute(
          name: FirstpageWidget.routeName,
          path: FirstpageWidget.routePath,
          builder: (context, params) => FirstpageWidget(),
        ),
        FFRoute(
          name: AuthPageWidget.routeName,
          path: AuthPageWidget.routePath,
          builder: (context, params) => AuthPageWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: CreateAccountWidget.routeName,
          path: CreateAccountWidget.routePath,
          builder: (context, params) => CreateAccountWidget(),
        ),
        FFRoute(
          name: CreateAccHobbyistWidget.routeName,
          path: CreateAccHobbyistWidget.routePath,
          builder: (context, params) => CreateAccHobbyistWidget(),
        ),
        FFRoute(
          name: CreateAccVendorWidget.routeName,
          path: CreateAccVendorWidget.routePath,
          builder: (context, params) => CreateAccVendorWidget(),
        ),
        FFRoute(
          name: ResetPassWidget.routeName,
          path: ResetPassWidget.routePath,
          builder: (context, params) => ResetPassWidget(),
        ),
        FFRoute(
          name: VendorHomePageWidget.routeName,
          path: VendorHomePageWidget.routePath,
          builder: (context, params) => VendorHomePageWidget(),
        ),
        FFRoute(
          name: AboutUsWidget.routeName,
          path: AboutUsWidget.routePath,
          builder: (context, params) => AboutUsWidget(),
        ),
        FFRoute(
          name: FaqWidget.routeName,
          path: FaqWidget.routePath,
          builder: (context, params) => FaqWidget(),
        ),
        FFRoute(
          name: SearchPageWidget.routeName,
          path: SearchPageWidget.routePath,
          builder: (context, params) => SearchPageWidget(
            searchTerm: params.getParam(
              'searchTerm',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: FirstpageCopyWidget.routeName,
          path: FirstpageCopyWidget.routePath,
          builder: (context, params) => FirstpageCopyWidget(),
        ),
        FFRoute(
          name: NotificationWidget.routeName,
          path: NotificationWidget.routePath,
          builder: (context, params) => NotificationWidget(
            userRef: params.getParam(
              'userRef',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: HobbyistHomePageWidget.routeName,
          path: HobbyistHomePageWidget.routePath,
          builder: (context, params) => HobbyistHomePageWidget(),
        ),
        FFRoute(
          name: ExploreWorkshopsPageWidget.routeName,
          path: ExploreWorkshopsPageWidget.routePath,
          builder: (context, params) => ExploreWorkshopsPageWidget(
            isRecommendationList: params.getParam(
              'isRecommendationList',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: CommunitiesCategoryWidget.routeName,
          path: CommunitiesCategoryWidget.routePath,
          builder: (context, params) => CommunitiesCategoryWidget(
            tabIndex: params.getParam(
              'tabIndex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: HobbyistBookingsPageWidget.routeName,
          path: HobbyistBookingsPageWidget.routePath,
          builder: (context, params) => HobbyistBookingsPageWidget(
            tabIndex: params.getParam(
              'tabIndex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: WorkshopDetailsPageWidget.routeName,
          path: WorkshopDetailsPageWidget.routePath,
          builder: (context, params) => WorkshopDetailsPageWidget(
            workshopRef: params.getParam(
              'workshopRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Workshop'],
            ),
          ),
        ),
        FFRoute(
          name: HobbyistProfilePageWidget.routeName,
          path: HobbyistProfilePageWidget.routePath,
          builder: (context, params) => HobbyistProfilePageWidget(),
        ),
        FFRoute(
          name: HobbyistEditProfileWidget.routeName,
          path: HobbyistEditProfileWidget.routePath,
          builder: (context, params) => HobbyistEditProfileWidget(),
        ),
        FFRoute(
          name: WorkshopBookingPageWidget.routeName,
          path: WorkshopBookingPageWidget.routePath,
          builder: (context, params) => WorkshopBookingPageWidget(
            workshopRef: params.getParam(
              'workshopRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Workshop'],
            ),
            sessionRef: params.getParam(
              'sessionRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Sessions'],
            ),
          ),
        ),
        FFRoute(
          name: TakeTestPageWidget.routeName,
          path: TakeTestPageWidget.routePath,
          builder: (context, params) => TakeTestPageWidget(
            name: params.getParam(
              'name',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: TypeDescriptionPageWidget.routeName,
          path: TypeDescriptionPageWidget.routePath,
          builder: (context, params) => TypeDescriptionPageWidget(
            personalityType: params.getParam(
              'personalityType',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: CreatingCommunityRequestWidget.routeName,
          path: CreatingCommunityRequestWidget.routePath,
          builder: (context, params) => CreatingCommunityRequestWidget(),
        ),
        FFRoute(
          name: TestWebPageWidget.routeName,
          path: TestWebPageWidget.routePath,
          builder: (context, params) => TestWebPageWidget(
            testURL: params.getParam(
              'testURL',
              ParamType.String,
            ),
            testID: params.getParam(
              'testID',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AddReviewPageWidget.routeName,
          path: AddReviewPageWidget.routePath,
          builder: (context, params) => AddReviewPageWidget(
            workshopRef: params.getParam(
              'workshopRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Workshop'],
            ),
            sessionRef: params.getParam(
              'sessionRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Sessions'],
            ),
          ),
        ),
        FFRoute(
          name: AddNewWorkshopWidget.routeName,
          path: AddNewWorkshopWidget.routePath,
          builder: (context, params) => AddNewWorkshopWidget(),
        ),
        FFRoute(
          name: PostMessageWidget.routeName,
          path: PostMessageWidget.routePath,
          builder: (context, params) => PostMessageWidget(
            communityref: params.getParam(
              'communityref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Community'],
            ),
            hobbyistref: params.getParam(
              'hobbyistref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Hobbyist'],
            ),
          ),
        ),
        FFRoute(
          name: VendorProfilePageWidget.routeName,
          path: VendorProfilePageWidget.routePath,
          builder: (context, params) => VendorProfilePageWidget(),
        ),
        FFRoute(
          name: VendorEditProfileWidget.routeName,
          path: VendorEditProfileWidget.routePath,
          builder: (context, params) => VendorEditProfileWidget(),
        ),
        FFRoute(
          name: VendorEditLicenseWidget.routeName,
          path: VendorEditLicenseWidget.routePath,
          builder: (context, params) => VendorEditLicenseWidget(),
        ),
        FFRoute(
          name: VendorLicenseInfoWidget.routeName,
          path: VendorLicenseInfoWidget.routePath,
          builder: (context, params) => VendorLicenseInfoWidget(
            name: params.getParam(
              'name',
              ParamType.String,
            ),
            pass: params.getParam(
              'pass',
              ParamType.String,
            ),
            email: params.getParam(
              'email',
              ParamType.String,
            ),
            location: params.getParam(
              'location',
              ParamType.String,
            ),
            phonenumber: params.getParam(
              'phonenumber',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AdminHomePageWidget.routeName,
          path: AdminHomePageWidget.routePath,
          builder: (context, params) => AdminHomePageWidget(),
        ),
        FFRoute(
          name: VendorAccPageWidget.routeName,
          path: VendorAccPageWidget.routePath,
          builder: (context, params) => VendorAccPageWidget(),
        ),
        FFRoute(
          name: CommunityReqPageWidget.routeName,
          path: CommunityReqPageWidget.routePath,
          builder: (context, params) => CommunityReqPageWidget(),
        ),
        FFRoute(
          name: HandleReqPageWidget.routeName,
          path: HandleReqPageWidget.routePath,
          builder: (context, params) => HandleReqPageWidget(),
        ),
        FFRoute(
          name: SupportRequestWidget.routeName,
          path: SupportRequestWidget.routePath,
          builder: (context, params) => SupportRequestWidget(),
        ),
        FFRoute(
          name: EditWorkshopDetailsWidget.routeName,
          path: EditWorkshopDetailsWidget.routePath,
          builder: (context, params) => EditWorkshopDetailsWidget(
            workshopRef: params.getParam(
              'workshopRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Workshop'],
            ),
          ),
        ),
        FFRoute(
          name: CommunityReqDetailsWidget.routeName,
          path: CommunityReqDetailsWidget.routePath,
          builder: (context, params) => CommunityReqDetailsWidget(
            requestRef: params.getParam(
              'requestRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Request'],
            ),
          ),
        ),
        FFRoute(
          name: HandleReqDetailsWidget.routeName,
          path: HandleReqDetailsWidget.routePath,
          builder: (context, params) => HandleReqDetailsWidget(
            requestRef: params.getParam(
              'requestRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Request'],
            ),
          ),
        ),
        FFRoute(
          name: WorkshopDetailsWidget.routeName,
          path: WorkshopDetailsWidget.routePath,
          builder: (context, params) => WorkshopDetailsWidget(
            workshopRef: params.getParam(
              'workshopRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Workshop'],
            ),
          ),
        ),
        FFRoute(
          name: SupportPageWidget.routeName,
          path: SupportPageWidget.routePath,
          builder: (context, params) => SupportPageWidget(
            userRef: params.getParam(
              'userRef',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: CommunityDetailsWidget.routeName,
          path: CommunityDetailsWidget.routePath,
          builder: (context, params) => CommunityDetailsWidget(
            hobbyistref: params.getParam(
              'hobbyistref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Hobbyist'],
            ),
            categoryref: params.getParam(
              'categoryref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['categories'],
            ),
          ),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/firstpageCopy';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 30.0,
                    height: 30.0,
                    child: SpinKitFoldingCube(
                      color: Color(0x6293B2A0),
                      size: 30.0,
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
