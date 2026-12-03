// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:test/test.dart';
import 'package:vector_graphics_compiler/src/image/image_info.dart';
import 'package:vector_graphics_compiler/vector_graphics_compiler.dart';

const String _png1x1 =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/p9sAAAAASUVORK5CYII=';

const String _jpg1x1 =
    '/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAP//////////////////////////////////////////////////////////////////////////////////////2wBDAf//////////////////////////////////////////////////////////////////////////////////////wAARCAABAAEDASIAAhEBAxEB/8QAFQABAQAAAAAAAAAAAAAAAAAAAAX/xAAUEAEAAAAAAAAAAAAAAAAAAAAA/9oADAMBAAIQAxAAAAH/xAAUEAEAAAAAAAAAAAAAAAAAAAAA/9oACAEBAAEFAqf/xAAUEQEAAAAAAAAAAAAAAAAAAAAA/9oACAEDAQE/ASP/xAAUEQEAAAAAAAAAAAAAAAAAAAAA/9oACAECAQE/ASP/xAAUEAEAAAAAAAAAAAAAAAAAAAAA/9oACAEBAAY/Aqf/xAAUEAEAAAAAAAAAAAAAAAAAAAAA/9oACAEBAAE/IV//2gAMAwEAAgADAAAAEP/EABQRAQAAAAAAAAAAAAAAAAAAABD/2gAIAQMBAT8QH//EABQRAQAAAAAAAAAAAAAAAAAAABD/2gAIAQIBAT8QH//EABQQAQAAAAAAAAAAAAAAAAAAABD/2gAIAQEAAT8QH//Z';

String _svgWithPattern({
  required String href,
  String patternExtra = '',
  String useTransform = 'matrix(1 0 0 1 0 0)',
  String imageExtra = '',
  bool patternBeforeRect = true,
}) {
  final defs =
      '''
    <defs>
      <pattern id="p" patternContentUnits="objectBoundingBox" width="1" height="1" $patternExtra>
        <use xlink:href="#img" transform="$useTransform" />
      </pattern>
      <image id="img" width="1" height="1" $imageExtra xlink:href="$href" />
    </defs>
  ''';
  final rect = '<rect width="10" height="10" fill="url(#p)" />';
  return '''
    <svg xmlns:xlink="http://www.w3.org/1999/xlink" width="10" height="10">
      ${patternBeforeRect ? defs : rect}
      ${patternBeforeRect ? rect : defs}
    </svg>
  ''';
}

void main() {
  test('pattern with base64 PNG image emits pattern and image commands', () {
    final VectorInstructions instructions = parseWithoutOptimizers(
      _svgWithPattern(href: 'data:image/png;base64,$_png1x1'),
    );

    expect(instructions.images, hasLength(1));
    expect(instructions.images.single.format, ImageFormat.png.index);
    expect(instructions.patternData.single.objectBoundingBox, isTrue);
    expect(
      instructions.commands.any(
        (DrawCommand command) => command.type == DrawCommandType.pattern,
      ),
      isTrue,
    );
    expect(
      instructions.commands.any(
        (DrawCommand command) => command.type == DrawCommandType.image,
      ),
      isTrue,
    );
    expect(
      instructions.commands
          .where((DrawCommand command) => command.type == DrawCommandType.path)
          .any((DrawCommand command) => command.patternId != null),
      isTrue,
    );
  });

  test('pattern with base64 JPG image emits jpeg image data', () {
    final VectorInstructions instructions = parseWithoutOptimizers(
      _svgWithPattern(href: 'data:image/jpg;base64,$_jpg1x1'),
    );

    expect(instructions.images, hasLength(1));
    expect(instructions.images.single.format, ImageFormat.jpeg.index);
  });

  test('defs image can be rendered through use inside pattern', () {
    final VectorInstructions instructions = parseWithoutOptimizers(
      _svgWithPattern(href: 'data:image/png;base64,$_png1x1'),
    );

    expect(instructions.drawImages, hasLength(1));
    expect(instructions.drawImages.single.rect.width, 1);
    expect(instructions.drawImages.single.rect.height, 1);
  });

  test('nested matrix transform on use is preserved for raster image', () {
    final VectorInstructions instructions = parseWithoutOptimizers(
      _svgWithPattern(
        href: 'data:image/png;base64,$_png1x1',
        useTransform: 'matrix(0.5 0 0 0.5 2 3)',
      ),
    );

    expect(instructions.drawImages.single.transform, isNotNull);
  });

  test('image opacity is propagated to draw image data', () {
    final VectorInstructions instructions = parseWithoutOptimizers(
      _svgWithPattern(
        href: 'data:image/png;base64,$_png1x1',
        imageExtra: 'opacity="0.25"',
      ),
    );

    expect(instructions.drawImages.single.opacity, closeTo(0.25, 0.001));
  });

  test('forward pattern references are resolved', () {
    final VectorInstructions instructions = parseWithoutOptimizers(
      _svgWithPattern(
        href: 'data:image/png;base64,$_png1x1',
        patternBeforeRect: false,
      ),
    );

    expect(
      instructions.commands
          .where((DrawCommand command) => command.type == DrawCommandType.path)
          .any((DrawCommand command) => command.patternId != null),
      isTrue,
    );
  });

  test('invalid image data is skipped without throwing', () {
    final VectorInstructions instructions = parseWithoutOptimizers(
      _svgWithPattern(href: 'data:image/png;base64,not valid base64'),
    );

    expect(instructions.images, isEmpty);
    expect(
      instructions.commands.any(
        (DrawCommand command) => command.type == DrawCommandType.image,
      ),
      isFalse,
    );
  });
}
