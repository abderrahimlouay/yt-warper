import 'dart:convert';

/// Incrementally splits a JSON document whose top level is an array into the
/// source text of each element, so huge Takeout files can be parsed one record
/// at a time with bounded memory (docs/TAKEOUT_IMPORT_SPEC.md §9).
///
/// Feed decoded text chunks with [add]; each call returns the elements that
/// were completed. Call [close] at the end of input.
class JsonArraySplitter {
  JsonArraySplitter({this.maxElementLength = 1 << 20});

  /// Upper bound on a single element's length in UTF-16 code units.
  final int maxElementLength;

  bool _started = false;
  bool _finished = false;
  bool _inElement = false;
  bool _inString = false;
  bool _escape = false;
  int _depth = 0;
  final StringBuffer _buffer = StringBuffer();

  static const int _lbracket = 0x5B; // [
  static const int _rbracket = 0x5D; // ]
  static const int _lbrace = 0x7B; // {
  static const int _rbrace = 0x7D; // }
  static const int _quote = 0x22; // "
  static const int _backslash = 0x5C; // \
  static const int _comma = 0x2C; // ,
  static const int _bom = 0xFEFF;

  static bool _isWhitespace(int c) =>
      c == 0x20 || c == 0x0A || c == 0x0D || c == 0x09;

  List<String> add(String chunk) {
    final out = <String>[];
    var segmentStart = 0;
    for (var i = 0; i < chunk.length; i++) {
      final c = chunk.codeUnitAt(i);
      if (_finished) {
        if (!_isWhitespace(c)) {
          throw const FormatException('Unexpected content after JSON array');
        }
        continue;
      }
      if (!_started) {
        if (_isWhitespace(c) || c == _bom) continue;
        if (c != _lbracket) {
          throw const FormatException('Top level is not a JSON array');
        }
        _started = true;
        continue;
      }
      if (!_inElement) {
        if (_isWhitespace(c) || c == _comma) continue;
        if (c == _rbracket) {
          _finished = true;
          continue;
        }
        _inElement = true;
        segmentStart = i;
        _depth = 0;
        if (c == _quote) {
          _inString = true;
        } else if (c == _lbrace || c == _lbracket) {
          _depth = 1;
        }
        continue;
      }
      if (_inString) {
        if (_escape) {
          _escape = false;
        } else if (c == _backslash) {
          _escape = true;
        } else if (c == _quote) {
          _inString = false;
          if (_depth == 0) {
            out.add(_take(chunk, segmentStart, i + 1));
          }
        }
        continue;
      }
      if (c == _quote) {
        _inString = true;
      } else if (c == _lbrace || c == _lbracket) {
        _depth++;
      } else if (c == _rbrace || c == _rbracket) {
        if (_depth == 0) {
          // End of a scalar element followed by the end of the array.
          if (c != _rbracket) {
            throw const FormatException('Unbalanced brace in JSON array');
          }
          out.add(_take(chunk, segmentStart, i).trim());
          _finished = true;
          continue;
        }
        _depth--;
        if (_depth == 0) {
          out.add(_take(chunk, segmentStart, i + 1));
        }
      } else if (c == _comma && _depth == 0) {
        out.add(_take(chunk, segmentStart, i).trim());
      }
    }
    if (_inElement) {
      _buffer.write(chunk.substring(segmentStart));
      _checkLength();
    }
    return out;
  }

  String _take(String chunk, int start, int end) {
    _buffer.write(chunk.substring(start, end));
    _checkLength();
    final text = _buffer.toString();
    _buffer.clear();
    _inElement = false;
    return text;
  }

  void _checkLength() {
    if (_buffer.length > maxElementLength) {
      throw const FormatException('JSON array element is too large');
    }
  }

  /// Validates that the input ended exactly at the end of the array.
  void close() {
    if (!_started) throw const FormatException('Empty input');
    if (!_finished) {
      throw const FormatException('Truncated JSON array');
    }
  }
}

/// Decodes a UTF-8 byte stream holding a top-level JSON array into its
/// decoded elements, one at a time.
Stream<Object?> decodeJsonArrayStream(
  Stream<List<int>> bytes, {
  int maxElementLength = 1 << 20,
}) async* {
  final splitter = JsonArraySplitter(maxElementLength: maxElementLength);
  await for (final chunk in bytes.cast<List<int>>().transform(utf8.decoder)) {
    for (final element in splitter.add(chunk)) {
      yield jsonDecode(element);
    }
  }
  splitter.close();
}
