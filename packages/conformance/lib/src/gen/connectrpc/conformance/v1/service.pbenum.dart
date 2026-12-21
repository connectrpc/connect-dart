// Copyright 2024-2025 The Connect Authors
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

// This is a generated file - do not edit.
//
// Generated from connectrpc/conformance/v1/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// The frame type of a WebSocket message.
class WebSocketMessageType extends $pb.ProtobufEnum {
  static const WebSocketMessageType WEB_SOCKET_MESSAGE_TYPE_UNSPECIFIED =
      WebSocketMessageType._(
          0, _omitEnumNames ? '' : 'WEB_SOCKET_MESSAGE_TYPE_UNSPECIFIED');
  static const WebSocketMessageType WEB_SOCKET_MESSAGE_TYPE_TEXT =
      WebSocketMessageType._(
          1, _omitEnumNames ? '' : 'WEB_SOCKET_MESSAGE_TYPE_TEXT');
  static const WebSocketMessageType WEB_SOCKET_MESSAGE_TYPE_BINARY =
      WebSocketMessageType._(
          2, _omitEnumNames ? '' : 'WEB_SOCKET_MESSAGE_TYPE_BINARY');

  static const $core.List<WebSocketMessageType> values = <WebSocketMessageType>[
    WEB_SOCKET_MESSAGE_TYPE_UNSPECIFIED,
    WEB_SOCKET_MESSAGE_TYPE_TEXT,
    WEB_SOCKET_MESSAGE_TYPE_BINARY,
  ];

  static final $core.List<WebSocketMessageType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static WebSocketMessageType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WebSocketMessageType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
