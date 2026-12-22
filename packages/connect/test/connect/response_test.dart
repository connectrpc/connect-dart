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

import 'package:connectrpc/connect.dart';
import 'package:connectrpc/protobuf.dart';
import 'package:connectrpc/src/connect/response.dart';
import 'package:test/test.dart';

void main() {
  group('validate a JSON response', () {
    void validate(StreamType streamType, String contentType) {
      HttpResponse(
        200,
        Headers()..add('content-type', contentType),
        Stream.empty(),
        Headers(),
      ).validate(streamType, const JsonCodec(), []);
    }

    group('accepts content type', () {
      for (final (streamType, contentType) in [
        (StreamType.unary, 'application/json'),
        (StreamType.unary, 'application/json; charset=utf-8'),
        (StreamType.unary, 'application/json; charset=UTF-8'),
        (StreamType.unary, 'application/json; charset="utf-8"'),
        (StreamType.unary, 'application/json; charset=utf-8; foo=bar'),
        (StreamType.unary, 'application/json; foo=bar'),
        (StreamType.unary, 'application/json; foo=bar; charset=utf-8'),
        (StreamType.server, 'application/connect+json; charset=utf-8'),
      ]) {
        test(contentType, () {
          validate(streamType, contentType);
        });
      }
    });

    group('rejects content type', () {
      for (final (streamType, contentType) in [
        (StreamType.unary, 'application/json; charset=iso-8859-1'),
        (StreamType.unary, 'application/json; CHARSET=iso-8859-1'),
        (StreamType.unary, 'application/json; foo=bar; charset=iso-8859-1'),
        (StreamType.server, 'application/connect+json; charset=iso-8859-1'),
      ]) {
        test(contentType, () {
          expect(
            () => validate(streamType, contentType),
            throwsA(
              isA<ConnectException>().having(
                (e) => e.code,
                'code',
                Code.internal,
              ),
            ),
          );
        });
      }
    });
  });

  group('validate a proto response', () {
    void validate(StreamType streamType, String contentType) {
      HttpResponse(
        200,
        Headers()..add('content-type', contentType),
        Stream.empty(),
        Headers(),
      ).validate(streamType, const ProtoCodec(), []);
    }

    group('ignores the parameters of content type', () {
      for (final (streamType, contentType) in [
        (StreamType.unary, 'application/proto; charset=iso-8859-1'),
        (StreamType.unary, 'application/proto; foo=bar'),
        (StreamType.server, 'application/connect+proto; charset=iso-8859-1'),
      ]) {
        test(contentType, () {
          validate(streamType, contentType);
        });
      }
    });
  });
}
