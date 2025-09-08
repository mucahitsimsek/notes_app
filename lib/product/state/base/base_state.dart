import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/product/utils/mixins/flow_mixin.dart';

///BaseState is a base class for state
abstract class BaseState<T extends StatefulWidget> extends State<T>
    with FlowMixin {
  // ///ProductNetworkManager
  // ProductNetworkManager get networkManager => ProductStateItems.networkManage

  // ///ProductViewModel
  // ProductViewModel get productViewModel => ProductStateItems.productViewModel

  FutureOr<bool> pop<R extends Object?>([R? result]) {
    return AutoRouter.of(context).maybePop<R>(result);
  }

  FutureOr<R?> push<R extends Object?>(
    PageRouteInfo<dynamic> route, {
    void Function(NavigationFailure)? onFailure,
  }) {
    return AutoRouter.of(context).push<R>(route, onFailure: onFailure)
        as FutureOr<R?>;
  }

  FutureOr<R?> pushAndPopUntil<R extends Object?>(
    PageRouteInfo<dynamic> route, {
    required bool Function(Route<dynamic>) predicate,
    void Function(NavigationFailure)? onFailure,
  }) {
    return AutoRouter.of(context).pushAndPopUntil<R>(
          route,
          predicate: predicate,
          onFailure: onFailure,
        )
        as FutureOr<R?>;
  }

  FutureOr<R?> replace<R extends Object?>(
    PageRouteInfo<dynamic> route, {
    void Function(NavigationFailure)? onFailure,
  }) {
    return AutoRouter.of(context).replace<R>(route, onFailure: onFailure)
        as FutureOr<R?>;
  }

  FutureOr<void> pushAll(
    List<PageRouteInfo<dynamic>> routes, {
    void Function(NavigationFailure)? onFailure,
  }) {
    return AutoRouter.of(context).pushAll(routes, onFailure: onFailure)
        as FutureOr<void>;
  }

  FutureOr<R?> replaceAll<R extends Object?>(
    List<PageRouteInfo<dynamic>> routes, {
    void Function(NavigationFailure)? onFailure,
  }) {
    return AutoRouter.of(context).replaceAll(routes, onFailure: onFailure)
        as FutureOr<R?>;
  }
}
