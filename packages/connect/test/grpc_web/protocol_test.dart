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
import 'package:connectrpc/protocol/grpc_web.dart' as grpc_web;
import 'package:protobuf/well_known_types/google/protobuf/wrappers.pb.dart';
import 'package:test/test.dart';

const bidiStream = Spec(
  '/TestService/BidiStream',
  StreamType.bidi,
  StringValue.new,
  StringValue.new,
);

void main() {
  test('trailers-only response copies headers into trailers', () async {
    final transport = grpc_web.Transport(
      baseUrl: 'https://example.com',
      codec: const ProtoCodec(),
      statusParser: const StatusParser(),
      httpClient:
          (req) async => HttpResponse(
            200,
            Headers()
              ..add('content-type', 'application/grpc-web+proto')
              ..add('grpc-status', '0')
              ..add('x-custom-header', 'foo')
              ..add('x-custom-trailer', 'bing'),
            const Stream.empty(),
            Headers(),
          ),
    );
    final res = await transport.stream(
      bidiStream,
      const Stream<StringValue>.empty(),
    );
    expect(await res.message.toList(), isEmpty);

    expect(res.headers['content-type'], equals('application/grpc-web+proto'));
    expect(res.headers['x-custom-header'], equals('foo'));
    expect(res.headers['x-custom-trailer'], equals('bing'));

    expect(res.trailers['grpc-status'], equals('0'));
    expect(res.trailers['x-custom-header'], equals('foo'));
    expect(res.trailers['x-custom-trailer'], equals('bing'));
    expect(res.trailers.contains('content-type'), isFalse);
  });
}
