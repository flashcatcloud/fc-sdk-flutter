// Unless explicitly stated otherwise all files in this repository are licensed under the Apache License Version 2.0.
// This product includes software developed at Datadog (https://www.datadoghq.com/).
// Copyright 2025-Present Datadog, Inc.

import 'dart:ffi' as ffi;

import 'package:ffi/ffi.dart';

import '../../datadog_internal.dart';

// Only resolve symbols exported by the Objective-C runtime. The app's linker
// can strip unreferenced C entry points when archiving a release.
typedef _Pointer = ffi.Pointer<ffi.Void>;

@ffi.Native<_Pointer Function(ffi.Pointer<Utf8>)>(symbol: 'objc_getClass')
external _Pointer _getClass(ffi.Pointer<Utf8> name);

@ffi.Native<_Pointer Function(ffi.Pointer<Utf8>)>(symbol: 'sel_registerName')
external _Pointer _registerSelector(ffi.Pointer<Utf8> name);

// All messages below take no arguments and return a pointer.
@ffi.Native<_Pointer Function(_Pointer, _Pointer)>(symbol: 'objc_msgSend')
external _Pointer _send(_Pointer receiver, _Pointer selector);

_Pointer _selector(String name) =>
    using((arena) => _registerSelector(name.toNativeUtf8(allocator: arena)));

class IosPlatformBridge {
  static final _bridge = using((arena) =>
      _getClass('FlashcatFlutterContextBridge'.toNativeUtf8(allocator: arena)));
  static final _current = _selector('current');
  static final _sessionId = _selector('sessionId');
  static final _accountId = _selector('accountId');
  static final _userId = _selector('userId');
  static final _utf8String = _selector('UTF8String');

  static DatadogContext? getContext() {
    if (_bridge == ffi.nullptr) return null;
    final snapshot = _send(_bridge, _current);
    if (snapshot == ffi.nullptr) return null;

    final sessionId = _readString(snapshot, _sessionId);
    final accountId = _readString(snapshot, _accountId);
    final userId = _readString(snapshot, _userId);
    if (sessionId == null && accountId == null && userId == null) return null;

    return DatadogContext(
      sessionId: sessionId,
      accountId: accountId,
      userId: userId,
    );
  }

  static String? _readString(_Pointer snapshot, _Pointer selector) {
    final value = _send(snapshot, selector);
    if (value == ffi.nullptr) return null;
    // Copy the borrowed UTF-8 bytes synchronously before the pool drains.
    final bytes = _send(value, _utf8String);
    return bytes == ffi.nullptr ? null : bytes.cast<Utf8>().toDartString();
  }
}
