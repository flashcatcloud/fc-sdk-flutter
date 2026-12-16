// Unless explicitly stated otherwise all files in this repository are licensed under the Apache License Version 2.0.
// This product includes software developed at Datadog (https://www.datadoghq.com/).
// Copyright 2025-Present Datadog, Inc.

import 'package:jni/jni.dart';

import '../../datadog_internal.dart';
import 'datadog_android_bridge.dart' as bridge;

class AndroidDatadogFlutterPlugin {
  static final JString _javaRumKey = JString.fromString('rum');
  static final JString _javaSessionId = JString.fromString('session_id');

  static DatadogContext? getContext() {
    // Keep each JNI receiver alive until all calls finish. Older jnigen
    // bindings pass raw pointers and a temporary receiver can be finalized
    // during the call. The arena also releases the references on early exits.
    return using((arena) {
      final companion = bridge.DatadogSdkPlugin.Companion..releasedBy(arena);
      final context = companion.getCoreContext()?..releasedBy(arena);
      if (context == null) return null;

      final features = context.getFeaturesContext()..releasedBy(arena);
      final rum = features[_javaRumKey]?..releasedBy(arena);
      final sessionId = rum?[_javaSessionId]?..releasedBy(arena);
      final account = context.getAccountInfo()?..releasedBy(arena);
      final accountId = account?.getId()?..releasedBy(arena);
      final user = context.getUserInfo()..releasedBy(arena);
      final userId = user.getId()?..releasedBy(arena);

      return DatadogContext(
        sessionId: sessionId?.toString(),
        accountId: accountId?.toDartString(),
        userId: userId?.toDartString(),
      );
    });
  }
}
