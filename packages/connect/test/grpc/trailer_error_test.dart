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
import 'package:connectrpc/src/grpc/trailer_error.dart';
import 'package:test/test.dart';

void main() {
  group('findError', () {
    ConnectException? findError(String grpcMessage) {
      final trailer =
          Headers()
            ..add('grpc-status', '16')
            ..add('grpc-message', grpcMessage);
      return trailer.findError(StatusParser());
    }

    test('percent-decodes grpc-message', () {
      final err = findError('100%25');
      expect(err?.code, equals(Code.unauthenticated));
      expect(err?.message, equals('100%'));
    });

    group('keeps grpc-message as is if it is not valid percent-encoding:', () {
      for (final grpcMessage in [
        '%zz',
        'quota 100% used',
        '%ff',
        'caf\u00e9',
      ]) {
        test(grpcMessage, () {
          final err = findError(grpcMessage);
          expect(err?.code, equals(Code.unauthenticated));
          expect(err?.message, equals(grpcMessage));
        });
      }
    });
  });
}
