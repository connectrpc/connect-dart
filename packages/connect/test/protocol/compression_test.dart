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

@TestOn('!js')
library;

import 'dart:convert';
import 'dart:io' as io;
import 'dart:typed_data';

import 'package:connectrpc/connect.dart';
import 'package:connectrpc/src/gzip.dart';
import 'package:connectrpc/src/protocol/compression.dart';
import 'package:connectrpc/src/protocol/envelope.dart';
import 'package:test/test.dart';

void main() {
  group('decompress', () {
    Future<List<EnvelopedMessage>> decompress(int flags, List<int> data) {
      return Stream.value(
        EnvelopedMessage(flags, Uint8List.fromList(data)),
      ).decompress(GzipCompression()).toList();
    }

    test('decompresses a compressed envelope', () async {
      final envelopes = await decompress(1, io.gzip.encode(utf8.encode('ok')));
      expect(envelopes.single.flags, equals(0));
      expect(utf8.decode(envelopes.single.data), equals('ok'));
    });

    group('reports internal for malformed gzip data in', () {
      // A gzip header followed by data that is not valid deflate.
      final malformed = base64.decode('H4sIAAAAAAAA/////w==');
      const envelopes = {
        'a message': 1, // compressed
        'a Connect end-of-stream message': 3, // compressed + end stream
        'a gRPC-web trailer': 129, // compressed + trailer
      };
      for (final MapEntry(key: description, value: flags)
          in envelopes.entries) {
        test(description, () async {
          await expectLater(
            decompress(flags, malformed),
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
}
