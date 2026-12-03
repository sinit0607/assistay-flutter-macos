import 'package:intl/intl.dart';
import 'dart:convert';
import 'dart:math' as math;

/// A collection of top-level utility functions used by the generated flutter export
/// to apply data transformations and bindings.

// --- String Functions ---

dynamic toUpperCase(dynamic data) {
  if (data is List) return data.map((e) => e?.toString().toUpperCase() ?? '').toList();
  return data?.toString().toUpperCase() ?? '';
}

dynamic toLowerCase(dynamic data) {
  if (data is List) return data.map((e) => e?.toString().toLowerCase() ?? '').toList();
  return data?.toString().toLowerCase() ?? '';
}

dynamic toCamelCase(dynamic data) {
  if (data is List) return data.map((e) => toCamelCase(e)).toList();
  if (data == null) return '';
  final words = data.toString().split(RegExp(r'[\s_\-]+'));
  if (words.isEmpty) return '';
  return words.first.toLowerCase() +
      words
          .skip(1)
          .map((w) => w.isEmpty
              ? ''
              : w[0].toUpperCase() + w.substring(1).toLowerCase())
          .join();
}

dynamic ucWords(dynamic data) {
  if (data is List) return data.map((e) => ucWords(e)).toList();
  if (data == null) return '';
  final words = data.toString().split(RegExp(r'\s+'));
  if (words.isEmpty) return '';
  return words
      .map((w) => w.isEmpty
          ? ''
          : w[0].toUpperCase() + w.substring(1).toLowerCase())
      .join(' ');
}

dynamic trim(dynamic data) {
  if (data is List) return data.map((e) => e?.toString().trim() ?? '').toList();
  return data?.toString().trim() ?? '';
}

dynamic trimStart(dynamic data) {
  if (data is List) return data.map((e) => e?.toString().trimLeft() ?? '').toList();
  return data?.toString().trimLeft() ?? '';
}

dynamic trimEnd(dynamic data) {
  if (data is List) return data.map((e) => e?.toString().trimRight() ?? '').toList();
  return data?.toString().trimRight() ?? '';
}

dynamic replaceFirst(dynamic data, dynamic newValue, dynamic oldValue) {
  if (data is List) return data.map((e) => replaceFirst(e, newValue, oldValue)).toList();
  if (data == null) return '';
  return data.toString().replaceFirst(oldValue?.toString() ?? '', newValue?.toString() ?? '');
}

dynamic replaceAll(dynamic data, dynamic newValue, dynamic oldValue) {
  if (data is List) return data.map((e) => replaceAll(e, newValue, oldValue)).toList();
  if (data == null) return '';
  return data.toString().replaceAll(oldValue?.toString() ?? '', newValue?.toString() ?? '');
}

dynamic slice(dynamic data, dynamic start, dynamic end) {
  if (data is List) return data.map((e) => slice(e, start, end)).toList();
  if (data == null) return '';
  final str = data.toString();
  final s = start is int ? start : int.tryParse(start?.toString() ?? '0') ?? 0;
  final e = end != null
      ? (end is int ? end : int.tryParse(end?.toString() ?? str.length.toString()) ?? str.length)
      : str.length;
  return str.substring(s.clamp(0, str.length), e.clamp(s, str.length));
}

dynamic subString(dynamic data, dynamic start, dynamic end) {
  if (data is List) return data.map((e) => subString(e, start, end)).toList();
  if (data == null) return '';
  final str = data.toString();
  final s = start is int ? start : int.tryParse(start?.toString() ?? '0') ?? 0;
  final e = end != null
      ? (end is int ? end : int.tryParse(end?.toString() ?? str.length.toString()) ?? str.length)
      : str.length;
  return str.substring(s.clamp(0, str.length), e.clamp(s, str.length));
}

List<String> split(dynamic data, dynamic delimiter) {
  if (data == null) return [];
  return data.toString().split(delimiter?.toString() ?? ',');
}

List<String> splitString(dynamic data, dynamic delimiter) {
  return split(data, delimiter);
}

dynamic concat(dynamic data, dynamic value) {
  if (data is List) return data.map((e) => concat(e, value)).toList();
  return (data?.toString() ?? '') + (value?.toString() ?? '');
}

bool startsWith(dynamic data, dynamic value) {
  if (data == null) return false;
  return data.toString().startsWith(value?.toString() ?? '');
}

bool endsWith(dynamic data, dynamic value) {
  if (data == null) return false;
  return data.toString().endsWith(value?.toString() ?? '');
}

int indexOf(dynamic data, dynamic value) {
  if (data == null) return -1;
  return data.toString().indexOf(value?.toString() ?? '');
}

int lastIndexOf(dynamic data, dynamic value) {
  if (data == null) return -1;
  return data.toString().lastIndexOf(value?.toString() ?? '');
}

/// The index the way JavaScript's charAt/charCodeAt read it: any number (a
/// double state such as 2.0 included) or numeric string, truncated; a missing or
/// non-numeric value is 0. Returns null for an infinite index, which is out of
/// range for any string.
int? _jsIndex(dynamic index) {
  final n = index is num ? index : num.tryParse(index?.toString().trim() ?? '');
  if (n == null || n.isNaN) return 0;
  if (n.isInfinite) return null;
  return n.truncate();
}

String charAt(dynamic data, dynamic index) {
  if (data == null) return '';
  final str = data.toString();
  final i = _jsIndex(index);
  if (i != null && i >= 0 && i < str.length) {
    return str[i];
  }
  return '';
}

/// The UTF-16 code unit at [index], or -1 when there is none (JavaScript returns
/// NaN there, which an int cannot hold).
int charCodeAt(dynamic data, dynamic index) {
  if (data == null) return -1;
  final str = data.toString();
  final i = _jsIndex(index);
  if (i != null && i >= 0 && i < str.length) {
    return str.codeUnitAt(i);
  }
  return -1;
}

/// Case Sensitive Check (CMS string function `case_sensitive_check`): true only
/// when [data] and [compareWith] are exactly equal, letter case included — "Hello"
/// and "hello" are not. Both sides are compared as text, so 5 and '5' match, and a
/// null equals only another null. [compareWith] is optional so a CMS node with no
/// operand still compiles (it compares against null).
bool caseSensitiveCheck(dynamic data, [dynamic compareWith]) {
  if (data == null || compareWith == null) {
    return data == null && compareWith == null;
  }
  return data.toString() == compareWith.toString();
}

int length(dynamic data) {
  if (data == null) return 0;
  if (data is List || data is String || data is Map) {
    return data.length;
  }
  return data.toString().length;
}


// ============================================================================
// String Functions v1 (string_functions_v1.md)
// ============================================================================

const Set<int> _sfSpace = {0x20, 0x09, 0x0A, 0x0D, 0x0C, 0x0B, 0xA0};
final Set<int> _sfPunct = '!"#\$%&\'()*+,-./:;<=>?@[\\]^_`{|}~“”‘’«»'.runes.toSet();
const int _sfMax = 1000;

int _sfInt(dynamic value, int fallback) {
  final n = double.tryParse(value?.toString().trim() ?? '');
  if (n == null || !n.isFinite) return fallback;
  return n.clamp(-1e9, 1e9).truncate();
}

String _sfTrim(String v) {
  final runes = v.runes.toList();
  var a = 0;
  while (a < runes.length && _sfSpace.contains(runes[a])) {
    a++;
  }
  var b = runes.length;
  while (b > a && _sfSpace.contains(runes[b - 1])) {
    b--;
  }
  return String.fromCharCodes(runes.sublist(a, b));
}

List<String> _sfWords(dynamic value) {
  final words = <String>[];
  final word = StringBuffer();
  for (final rune in (value?.toString() ?? '').runes) {
    if (_sfSpace.contains(rune)) {
      if (word.isNotEmpty) words.add(word.toString());
      word.clear();
    } else {
      word.writeCharCode(rune);
    }
  }
  if (word.isNotEmpty) words.add(word.toString());
  return words;
}

String _sfInitial(String word) {
  for (final rune in word.runes) {
    if (!_sfPunct.contains(rune)) return String.fromCharCode(rune).toUpperCase();
  }
  return '';
}

({List<String> all, String first, List<String> middle, String last}) _sfName(dynamic value) {
  final all = _sfWords(value).where((w) => _sfInitial(w).isNotEmpty).toList();
  return (
    all: all,
    first: all.isNotEmpty ? all.first : '',
    middle: all.length > 2 ? all.sublist(1, all.length - 1) : <String>[],
    last: all.length > 1 ? all.last : '',
  );
}

List<String> _sfDots(List<String> words) => words.map((w) => '${_sfInitial(w)}.').toList();

// ---- Names (§5) ----

dynamic initials(dynamic data) {
  if (data is List) return data.map(initials).toList();
  return _sfName(data).all.map(_sfInitial).join(' ');
}

dynamic initialsWithDot(dynamic data) {
  if (data is List) return data.map(initialsWithDot).toList();
  return _sfDots(_sfName(data).all).join(' ');
}

dynamic initialsNoSpace(dynamic data) {
  if (data is List) return data.map(initialsNoSpace).toList();
  return _sfName(data).all.map(_sfInitial).join('');
}

dynamic initialsWithDotNoSpace(dynamic data) {
  if (data is List) return data.map(initialsWithDotNoSpace).toList();
  return _sfDots(_sfName(data).all).join('');
}

dynamic avatarInitials(dynamic data) {
  if (data is List) return data.map(avatarInitials).toList();
  final n = _sfName(data);
  return _sfInitial(n.first) + _sfInitial(n.last);
}

dynamic firstInitialLastName(dynamic data) {
  if (data is List) return data.map(firstInitialLastName).toList();
  final n = _sfName(data);
  return n.last.isNotEmpty ? '${_sfInitial(n.first)} ${n.last}' : n.first;
}

dynamic firstInitialDotLastName(dynamic data) {
  if (data is List) return data.map(firstInitialDotLastName).toList();
  final n = _sfName(data);
  return n.last.isNotEmpty ? '${_sfInitial(n.first)}. ${n.last}' : n.first;
}

dynamic initialsDotLastName(dynamic data) {
  if (data is List) return data.map(initialsDotLastName).toList();
  final n = _sfName(data);
  return n.last.isNotEmpty ? [..._sfDots([n.first, ...n.middle]), n.last].join(' ') : n.first;
}

dynamic firstNameLastInitial(dynamic data) {
  if (data is List) return data.map(firstNameLastInitial).toList();
  final n = _sfName(data);
  return n.last.isNotEmpty ? '${n.first} ${_sfInitial(n.last)}' : n.first;
}

dynamic firstNameLastInitialDot(dynamic data) {
  if (data is List) return data.map(firstNameLastInitialDot).toList();
  final n = _sfName(data);
  return n.last.isNotEmpty ? '${n.first} ${_sfInitial(n.last)}.' : n.first;
}

dynamic abbreviateMiddleName(dynamic data) {
  if (data is List) return data.map(abbreviateMiddleName).toList();
  final n = _sfName(data);
  return [n.first, ..._sfDots(n.middle), n.last].where((s) => s.isNotEmpty).join(' ');
}

dynamic firstAndLastName(dynamic data) {
  if (data is List) return data.map(firstAndLastName).toList();
  final n = _sfName(data);
  return [n.first, n.last].where((s) => s.isNotEmpty).join(' ');
}

dynamic lastNameFirstName(dynamic data) {
  if (data is List) return data.map(lastNameFirstName).toList();
  final n = _sfName(data);
  return [n.last, n.first, ...n.middle].where((s) => s.isNotEmpty).join(' ');
}

dynamic lastNameCommaFirstName(dynamic data) {
  if (data is List) return data.map(lastNameCommaFirstName).toList();
  final n = _sfName(data);
  return n.last.isNotEmpty ? '${n.last}, ${[n.first, ...n.middle].join(' ')}' : n.first;
}

dynamic lastNameCommaInitials(dynamic data) {
  if (data is List) return data.map(lastNameCommaInitials).toList();
  final n = _sfName(data);
  return n.last.isNotEmpty ? '${n.last}, ${_sfDots([n.first, ...n.middle]).join(' ')}' : n.first;
}

dynamic getFirstName(dynamic data) {
  if (data is List) return data.map(getFirstName).toList();
  return _sfName(data).first;
}

dynamic getMiddleName(dynamic data) {
  if (data is List) return data.map(getMiddleName).toList();
  return _sfName(data).middle.join(' ');
}

dynamic getLastName(dynamic data) {
  if (data is List) return data.map(getLastName).toList();
  return _sfName(data).last;
}

dynamic formatName(dynamic data, [dynamic formatPattern = '{First} {Last}']) {
  if (data is List) return data.map((e) => formatName(e, formatPattern)).toList();
  final n = _sfName(data);
  if (n.all.isEmpty) return '';
  final pattern = formatPattern?.toString() ?? '{First} {Last}';
  final values = <String, String>{
    'First': n.first,
    'Middle': n.middle.join(' '),
    'Last': n.last,
    'F': _sfInitial(n.first),
    'L': _sfInitial(n.last),
  };
  final re = RegExp(r'\{(First|Middle|Last|F|M|L)\}');
  final matches = re.allMatches(pattern).toList();
  if (matches.isEmpty) return pattern;
  var out = pattern.substring(0, matches[0].start);
  for (var i = 0; i < matches.length; i++) {
    final m = matches[i];
    final token = m.group(1)!;
    final end = (i + 1 < matches.length) ? matches[i + 1].start : pattern.length;
    final after = pattern.substring(m.end, end);
    if (token == 'M') {
      out += n.middle.map((w) => _sfInitial(w) + after).join('');
    } else if (values[token] != null && values[token]!.isNotEmpty) {
      out += values[token]! + after;
    }
  }
  return _sfTrim(out);
}

// ---- Case (§6) ----

dynamic capitalizeWords(dynamic data) {
  if (data is List) return data.map(capitalizeWords).toList();
  final runes = (data?.toString() ?? '').runes;
  var start = true;
  final out = StringBuffer();
  for (final r in runes) {
    if (_sfSpace.contains(r)) {
      start = true;
      out.writeCharCode(r);
    } else if (!start || _sfPunct.contains(r)) {
      out.writeCharCode(r);
    } else {
      start = false;
      out.write(String.fromCharCode(r).toUpperCase());
    }
  }
  return out.toString();
}

dynamic toSentenceCase(dynamic data) {
  if (data is List) return data.map(toSentenceCase).toList();
  final runes = (data?.toString() ?? '').runes;
  var capital = true;
  var end = false;
  final out = StringBuffer();
  for (final r in runes) {
    if (_sfSpace.contains(r)) {
      if (end) capital = true;
      end = false;
      out.writeCharCode(r);
    } else if (r == 0x2E || r == 0x21 || r == 0x3F) { // . ! ?
      end = true;
      out.writeCharCode(r);
    } else {
      end = false;
      if (_sfPunct.contains(r)) {
        out.writeCharCode(r);
      } else if (capital) {
        capital = false;
        out.write(String.fromCharCode(r).toUpperCase());
      } else {
        out.write(String.fromCharCode(r).toLowerCase());
      }
    }
  }
  return out.toString();
}

dynamic ucFirst(dynamic data) {
  if (data is List) return data.map(ucFirst).toList();
  final runes = (data?.toString() ?? '').runes.toList();
  if (runes.isEmpty) return '';
  return String.fromCharCode(runes[0]).toUpperCase() + String.fromCharCodes(runes.sublist(1));
}

dynamic lcFirst(dynamic data) {
  if (data is List) return data.map(lcFirst).toList();
  final runes = (data?.toString() ?? '').runes.toList();
  if (runes.isEmpty) return '';
  return String.fromCharCode(runes[0]).toLowerCase() + String.fromCharCodes(runes.sublist(1));
}

dynamic swapCase(dynamic data) {
  if (data is List) return data.map(swapCase).toList();
  final runes = (data?.toString() ?? '').runes;
  final out = StringBuffer();
  for (final r in runes) {
    final s = String.fromCharCode(r);
    final u = s.toUpperCase();
    final l = s.toLowerCase();
    if (s != l && s == u) {
      out.write(l);
    } else if (s != u && s == l) {
      out.write(u);
    } else {
      out.write(s);
    }
  }
  return out.toString();
}

bool _sfIsUpper(String s) => s != s.toLowerCase() && s == s.toUpperCase();
bool _sfIsLower(String s) => s != s.toUpperCase() && s == s.toLowerCase();
bool _sfIsDigit(String s) => s.isNotEmpty && s.codeUnitAt(0) >= 0x30 && s.codeUnitAt(0) <= 0x39;

List<String> _sfCaseWords(dynamic v) {
  final runes = (v?.toString() ?? '').runes.toList();
  final chars = runes.map(String.fromCharCode).toList();
  final words = <String>[];
  final word = <String>[];
  void flush() {
    if (word.isNotEmpty) {
      words.add(word.join(''));
      word.clear();
    }
  }
  for (var i = 0; i < chars.length; i++) {
    final ch = chars[i];
    final rune = runes[i];
    if (ch == "'" || ch == '’') continue;
    if (_sfSpace.contains(rune) || _sfPunct.contains(rune)) {
      flush();
      continue;
    }
    final prev = word.isNotEmpty ? word.last : null;
    final next = (i + 1 < chars.length) ? chars[i + 1] : null;
    final boundary = prev != null && _sfIsUpper(ch) && (
      _sfIsLower(prev) || _sfIsDigit(prev) || (_sfIsUpper(prev) && next != null && _sfIsLower(next))
    );
    if (boundary) flush();
    word.add(ch);
  }
  flush();
  return words;
}

String _sfCap(String w) {
  final runes = w.runes.toList();
  if (runes.isEmpty) return '';
  return String.fromCharCode(runes[0]).toUpperCase() +
      String.fromCharCodes(runes.sublist(1)).toLowerCase();
}

dynamic toPascalCase(dynamic data) {
  if (data is List) return data.map(toPascalCase).toList();
  return _sfCaseWords(data).map(_sfCap).join('');
}

dynamic toSnakeCase(dynamic data) {
  if (data is List) return data.map(toSnakeCase).toList();
  return _sfCaseWords(data).map((w) => w.toLowerCase()).join('_');
}

dynamic toKebabCase(dynamic data) {
  if (data is List) return data.map(toKebabCase).toList();
  return _sfCaseWords(data).map((w) => w.toLowerCase()).join('-');
}

dynamic toDotCase(dynamic data) {
  if (data is List) return data.map(toDotCase).toList();
  return _sfCaseWords(data).map((w) => w.toLowerCase()).join('.');
}

dynamic toConstantCase(dynamic data) {
  if (data is List) return data.map(toConstantCase).toList();
  return _sfCaseWords(data).map((w) => w.toUpperCase()).join('_');
}

// ---- Clean-up (§7) ----

dynamic removeExtraSpaces(dynamic data) {
  if (data is List) return data.map(removeExtraSpaces).toList();
  return _sfWords(data).join(' ');
}

dynamic removeSpaces(dynamic data) {
  if (data is List) return data.map(removeSpaces).toList();
  final out = StringBuffer();
  for (final r in (data?.toString() ?? '').runes) {
    if (!_sfSpace.contains(r)) out.writeCharCode(r);
  }
  return out.toString();
}

dynamic digitsOnly(dynamic data) {
  if (data is List) return data.map(digitsOnly).toList();
  final out = StringBuffer();
  for (final r in (data?.toString() ?? '').runes) {
    if (r >= 0x30 && r <= 0x39) out.writeCharCode(r);
  }
  return out.toString();
}

dynamic removeSpecialCharacters(dynamic data) {
  if (data is List) return data.map(removeSpecialCharacters).toList();
  final out = StringBuffer();
  for (final r in (data?.toString() ?? '').runes) {
    if (!_sfPunct.contains(r)) out.writeCharCode(r);
  }
  return out.toString();
}

const Map<int, String> _sfAccentsMap = {
  0xC0: 'A', 0xC1: 'A', 0xC2: 'A', 0xC3: 'A', 0xC4: 'A', 0xC5: 'A',
  0xC6: 'AE', 0xC7: 'C',
  0xC8: 'E', 0xC9: 'E', 0xCA: 'E', 0xCB: 'E',
  0xCC: 'I', 0xCD: 'I', 0xCE: 'I', 0xCF: 'I',
  0xD0: 'D', 0xD1: 'N',
  0xD2: 'O', 0xD3: 'O', 0xD4: 'O', 0xD5: 'O', 0xD6: 'O', 0xD8: 'O',
  0xD9: 'U', 0xDA: 'U', 0xDB: 'U', 0xDC: 'U',
  0xDD: 'Y', 0xDE: 'TH', 0xDF: 'ss',
  0xE0: 'a', 0xE1: 'a', 0xE2: 'a', 0xE3: 'a', 0xE4: 'a', 0xE5: 'a',
  0xE6: 'ae', 0xE7: 'c',
  0xE8: 'e', 0xE9: 'e', 0xEA: 'e', 0xEB: 'e',
  0xEC: 'i', 0xED: 'i', 0xEE: 'i', 0xEF: 'i',
  0xF0: 'd', 0xF1: 'n',
  0xF2: 'o', 0xF3: 'o', 0xF4: 'o', 0xF5: 'o', 0xF6: 'o', 0xF8: 'o',
  0xF9: 'u', 0xFA: 'u', 0xFB: 'u', 0xFC: 'u',
  0xFD: 'y', 0xFE: 'th', 0xFF: 'y',
  0x100: 'A', 0x101: 'a', 0x102: 'A', 0x103: 'a', 0x104: 'A', 0x105: 'a',
  0x106: 'C', 0x107: 'c', 0x108: 'C', 0x109: 'c', 0x10A: 'C', 0x10B: 'c', 0x10C: 'C', 0x10D: 'c',
  0x10E: 'D', 0x10F: 'd', 0x110: 'D', 0x111: 'd',
  0x112: 'E', 0x113: 'e', 0x114: 'E', 0x115: 'e', 0x116: 'E', 0x117: 'e', 0x118: 'E', 0x119: 'e', 0x11A: 'E', 0x11B: 'e',
  0x11C: 'G', 0x11D: 'g', 0x11E: 'G', 0x11F: 'g', 0x120: 'G', 0x121: 'g', 0x122: 'G', 0x123: 'g',
  0x124: 'H', 0x125: 'h', 0x126: 'H', 0x127: 'h',
  0x128: 'I', 0x129: 'i', 0x12A: 'I', 0x12B: 'i', 0x12C: 'I', 0x12D: 'i', 0x12E: 'I', 0x12F: 'i', 0x130: 'I', 0x131: 'i',
  0x132: 'IJ', 0x133: 'ij', 0x134: 'J', 0x135: 'j',
  0x136: 'K', 0x137: 'k', 0x138: 'k',
  0x139: 'L', 0x13A: 'l', 0x13B: 'L', 0x13C: 'l', 0x13D: 'L', 0x13E: 'l', 0x13F: 'L', 0x140: 'l', 0x141: 'L', 0x142: 'l',
  0x143: 'N', 0x144: 'n', 0x145: 'N', 0x146: 'n', 0x147: 'N', 0x148: 'n', 0x149: 'n', 0x14A: 'N', 0x14B: 'n',
  0x14C: 'O', 0x14D: 'o', 0x14E: 'O', 0x14F: 'o', 0x150: 'O', 0x151: 'o', 0x152: 'OE', 0x153: 'oe',
  0x154: 'R', 0x155: 'r', 0x156: 'R', 0x157: 'r', 0x158: 'R', 0x159: 'r',
  0x15A: 'S', 0x15B: 's', 0x15C: 'S', 0x15D: 's', 0x15E: 'S', 0x15F: 's', 0x160: 'S', 0x161: 's',
  0x162: 'T', 0x163: 't', 0x164: 'T', 0x165: 't', 0x166: 'T', 0x167: 't',
  0x168: 'U', 0x169: 'u', 0x16A: 'U', 0x16B: 'u', 0x16C: 'U', 0x16D: 'u', 0x16E: 'U', 0x16F: 'u', 0x170: 'U', 0x171: 'u', 0x172: 'U', 0x173: 'u',
  0x174: 'W', 0x175: 'w',
  0x176: 'Y', 0x177: 'y', 0x178: 'Y',
  0x179: 'Z', 0x17A: 'z', 0x17B: 'Z', 0x17C: 'z', 0x17D: 'Z', 0x17E: 'z',
  0x17F: 's',
};

dynamic removeAccents(dynamic data) {
  if (data is List) return data.map(removeAccents).toList();
  final out = StringBuffer();
  for (final r in (data?.toString() ?? '').runes) {
    out.write(_sfAccentsMap[r] ?? String.fromCharCode(r));
  }
  return out.toString();
}

dynamic slugify(dynamic data) {
  if (data is List) return data.map(slugify).toList();
  final noAcc = removeAccents(data).toString().toLowerCase();
  return noAcc
      .replaceAll(RegExp(r"['’]"), '')
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
}

dynamic stripHtml(dynamic data) {
  if (data is List) return data.map(stripHtml).toList();
  final text = (data?.toString() ?? '')
      .replaceAll(RegExp(r'<(br|/p|/div|/li|/tr|/h[1-6])\b[^>]*>', caseSensitive: false), ' ')
      .replaceAll(RegExp(r'<[^>]*>'), '')
      .replaceAll(RegExp(r'&nbsp;', caseSensitive: false), ' ')
      .replaceAll(RegExp(r'&lt;', caseSensitive: false), '<')
      .replaceAll(RegExp(r'&gt;', caseSensitive: false), '>')
      .replaceAll(RegExp(r'&quot;', caseSensitive: false), '"')
      .replaceAll(RegExp(r'&(#39|apos);', caseSensitive: false), "'")
      .replaceAll(RegExp(r'&amp;', caseSensitive: false), '&');
  return removeExtraSpaces(text);
}

// ---- Length, padding, truncation (§8) ----

dynamic padStart(dynamic data, [dynamic targetLength = 0, dynamic padText = ' ']) {
  if (data is List) return data.map((e) => padStart(e, targetLength, padText)).toList();
  final runes = (data?.toString() ?? '').runes.toList();
  final padRunes = (padText?.toString() ?? ' ').runes.toList();
  final target = _sfInt(targetLength, 0).clamp(0, _sfMax);
  if (runes.length >= target || padRunes.isEmpty) return String.fromCharCodes(runes);
  final needed = target - runes.length;
  final fill = <int>[];
  while (fill.length < needed) {
    fill.addAll(padRunes);
  }
  return String.fromCharCodes(fill.sublist(0, needed)) + String.fromCharCodes(runes);
}

dynamic padEnd(dynamic data, [dynamic targetLength = 0, dynamic padText = ' ']) {
  if (data is List) return data.map((e) => padEnd(e, targetLength, padText)).toList();
  final runes = (data?.toString() ?? '').runes.toList();
  final padRunes = (padText?.toString() ?? ' ').runes.toList();
  final target = _sfInt(targetLength, 0).clamp(0, _sfMax);
  if (runes.length >= target || padRunes.isEmpty) return String.fromCharCodes(runes);
  final needed = target - runes.length;
  final fill = <int>[];
  while (fill.length < needed) {
    fill.addAll(padRunes);
  }
  return String.fromCharCodes(runes) + String.fromCharCodes(fill.sublist(0, needed));
}

dynamic truncateText(dynamic data, [dynamic maxLength = -1, dynamic suffix = '']) {
  if (data is List) return data.map((e) => truncateText(e, maxLength, suffix)).toList();
  final text = data?.toString() ?? '';
  final runes = text.runes.toList();
  final max = _sfInt(maxLength, -1);
  if (max < 0 || runes.length <= max) return text;
  var end = max;
  while (end > 0 && _sfSpace.contains(runes[end - 1])) {
    end--;
  }
  return String.fromCharCodes(runes, 0, end) + (suffix?.toString() ?? '');
}

dynamic truncateWords(dynamic data, [dynamic wordCount = -1, dynamic suffix = '']) {
  if (data is List) return data.map((e) => truncateWords(e, wordCount, suffix)).toList();
  final words = _sfWords(data);
  final max = _sfInt(wordCount, -1);
  return (max < 0 || words.length <= max)
      ? (data?.toString() ?? '')
      : words.sublist(0, max).join(' ') + (suffix?.toString() ?? '');
}

dynamic repeatText(dynamic data, [dynamic count = 0]) {
  if (data is List) return data.map((e) => repeatText(e, count)).toList();
  final n = _sfInt(count, 0).clamp(0, _sfMax);
  return n > 0 ? (data?.toString() ?? '') * n : '';
}

// ---- Words and parts (§9) ----

dynamic substringBefore(dynamic data, [dynamic searchText = '']) {
  if (data is List) return data.map((e) => substringBefore(e, searchText)).toList();
  final t = data?.toString() ?? '';
  final s = searchText?.toString() ?? '';
  if (s.isEmpty) return t;
  final i = t.indexOf(s);
  return i < 0 ? t : t.substring(0, i);
}

dynamic substringAfter(dynamic data, [dynamic searchText = '']) {
  if (data is List) return data.map((e) => substringAfter(e, searchText)).toList();
  final t = data?.toString() ?? '';
  final s = searchText?.toString() ?? '';
  if (s.isEmpty) return '';
  final i = t.indexOf(s);
  return i < 0 ? '' : t.substring(i + s.length);
}

dynamic substringBeforeLast(dynamic data, [dynamic searchText = '']) {
  if (data is List) return data.map((e) => substringBeforeLast(e, searchText)).toList();
  final t = data?.toString() ?? '';
  final s = searchText?.toString() ?? '';
  if (s.isEmpty) return t;
  final i = t.lastIndexOf(s);
  return i < 0 ? t : t.substring(0, i);
}

dynamic substringAfterLast(dynamic data, [dynamic searchText = '']) {
  if (data is List) return data.map((e) => substringAfterLast(e, searchText)).toList();
  final t = data?.toString() ?? '';
  final s = searchText?.toString() ?? '';
  if (s.isEmpty) return '';
  final i = t.lastIndexOf(s);
  return i < 0 ? '' : t.substring(i + s.length);
}

int wordCount(dynamic data) => _sfWords(data).length;

dynamic getWord(dynamic data, [dynamic wordIndex = 0]) {
  if (data is List) return data.map((e) => getWord(e, wordIndex)).toList();
  final words = _sfWords(data);
  final i = _sfInt(wordIndex, 0);
  final idx = i < 0 ? words.length + i : i;
  return (idx >= 0 && idx < words.length) ? words[idx] : '';
}

dynamic reverseWords(dynamic data) {
  if (data is List) return data.map(reverseWords).toList();
  return _sfWords(data).reversed.join(' ');
}

int countOccurrences(dynamic data, [dynamic searchText = '']) {
  final t = data?.toString() ?? '';
  final s = searchText?.toString() ?? '';
  if (s.isEmpty) return 0;
  var count = 0;
  var i = t.indexOf(s);
  while (i >= 0) {
    count++;
    i = t.indexOf(s, i + s.length);
  }
  return count;
}

dynamic reverseText(dynamic data) {
  if (data is List) return data.map(reverseText).toList();
  final runes = (data?.toString() ?? '').runes.toList();
  return String.fromCharCodes(runes.reversed);
}

// ---- Checks (§10) ----

bool contains(dynamic data, [dynamic searchText = '']) {
  final s = searchText?.toString() ?? '';
  return s.isNotEmpty && (data?.toString() ?? '').contains(s);
}

bool containsIgnoreCase(dynamic data, [dynamic searchText = '']) {
  final s = (searchText?.toString() ?? '').toLowerCase();
  return s.isNotEmpty && (data?.toString() ?? '').toLowerCase().contains(s);
}

bool isBlank(dynamic data) {
  final runes = (data?.toString() ?? '').runes;
  for (final r in runes) {
    if (!_sfSpace.contains(r)) return false;
  }
  return true;
}

bool equalsIgnoreCase(dynamic data, [dynamic compareWith = '']) {
  return (data?.toString() ?? '').toLowerCase() == (compareWith?.toString() ?? '').toLowerCase();
}

bool isNumeric(dynamic data) {
  final t = _sfTrim(data?.toString() ?? '');
  return RegExp(r'^[+-]?([0-9]+(\.[0-9]+)?|\.[0-9]+)$').hasMatch(t);
}

bool isEmail(dynamic data) {
  final t = _sfTrim(data?.toString() ?? '');
  for (final r in t.runes) {
    if (_sfSpace.contains(r)) return false;
  }
  return RegExp(r'^[^@]+@[^@]+\.[^@]{2,}$').hasMatch(t);
}

// ---- Masks (§11) ----

dynamic maskName(dynamic data) {
  if (data is List) return data.map(maskName).toList();
  return _sfWords(data).map((w) {
    final runes = w.runes.toList();
    if (runes.isEmpty) return '';
    return String.fromCharCode(runes[0]) + ('*' * (runes.length - 1));
  }).join(' ');
}

dynamic maskEmail(dynamic data) {
  if (data is List) return data.map(maskEmail).toList();
  final t = _sfTrim(data?.toString() ?? '');
  if (t.isEmpty) return '';
  final at = t.lastIndexOf('@');
  final localRunes = (at < 0 ? t : t.substring(0, at)).runes.toList();
  final keep = localRunes.length > 2 ? 2 : 1;
  final kept = String.fromCharCodes(localRunes.sublist(0, localRunes.length < keep ? localRunes.length : keep));
  return '$kept***${at < 0 ? '' : t.substring(at)}';
}

dynamic maskNumber(dynamic data, [dynamic visibleDigits = 4]) {
  if (data is List) return data.map((e) => maskNumber(e, visibleDigits)).toList();
  final runes = (data?.toString() ?? '').runes.toList();
  final keep = _sfInt(visibleDigits, 4).clamp(0, 1000000);
  var totalDigits = 0;
  for (final r in runes) {
    if (r >= 0x30 && r <= 0x39) totalDigits++;
  }
  var seen = 0;
  final out = StringBuffer();
  for (final r in runes) {
    if (r >= 0x30 && r <= 0x39) {
      seen++;
      if (seen > totalDigits - keep) {
        out.writeCharCode(r);
      } else {
        out.write('*');
      }
    } else {
      out.writeCharCode(r);
    }
  }
  return out.toString();
}

dynamic maskText(dynamic data, [dynamic visibleStart = 1, dynamic visibleEnd = 1, dynamic maskCharacter = '*']) {
  if (data is List) return data.map((e) => maskText(e, visibleStart, visibleEnd, maskCharacter)).toList();
  final runes = (data?.toString() ?? '').runes.toList();
  final start = _sfInt(visibleStart, 1).clamp(0, 1000000);
  final end = _sfInt(visibleEnd, 1).clamp(0, 1000000);
  final maskRunes = (maskCharacter?.toString() ?? '*').runes.toList();
  final maskChar = maskRunes.isNotEmpty ? maskRunes[0] : 0x2A; // '*'
  if (start + end >= runes.length) return String.fromCharCodes(runes);
  final out = StringBuffer();
  for (var i = 0; i < runes.length; i++) {
    if (i < start || i >= runes.length - end) {
      out.writeCharCode(runes[i]);
    } else {
      out.writeCharCode(maskChar);
    }
  }
  return out.toString();
}

// ---- Default value (§12) ----

dynamic defaultIfEmpty(dynamic data, [dynamic defaultText = '']) {
  if (data is List) return data.map((e) => defaultIfEmpty(e, defaultText)).toList();
  return isBlank(data) ? (defaultText?.toString() ?? '') : (data?.toString() ?? '');
}

List<String> toStringList(dynamic data) {
  if (data is List<String>) return data;
  if (data is List) return data.map((e) => e?.toString() ?? '').toList();
  if (data == null) return <String>[];
  return <String>[data.toString()];
}

int _coerceInt(dynamic v) {
  if (v is int) return v;
  if (v is num) return v.toInt();
  if (v is String) {
    return int.tryParse(v) ?? double.tryParse(v)?.toInt() ?? 0;
  }
  return 0;
}

List<int> toIntList(dynamic data) {
  if (data is List<int>) return data;
  if (data is List) return data.map(_coerceInt).toList();
  if (data == null) return <int>[];
  return <int>[_coerceInt(data)];
}

double _coerceDouble(dynamic v) {
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? 0.0;
  return 0.0;
}

List<double> toDoubleList(dynamic data) {
  if (data is List<double>) return data;
  if (data is List) return data.map(_coerceDouble).toList();
  if (data == null) return <double>[];
  return <double>[_coerceDouble(data)];
}

bool _coerceBool(dynamic v) {
  if (v is bool) return v;
  if (v is int) return v != 0;
  if (v is String) return v.toLowerCase().trim() == 'true' || v.trim() == '1';
  return false;
}

List<bool> toBoolList(dynamic data) {
  if (data is List<bool>) return data;
  if (data is List) return data.map(_coerceBool).toList();
  if (data == null) return <bool>[];
  return <bool>[_coerceBool(data)];
}

// --- Math Functions ---

num _parseNum(dynamic val) {
  if (val == null) return 0;
  if (val is num) return val;
  return num.tryParse(val.toString()) ?? 0;
}

num add(dynamic data, dynamic value) {
  return _parseNum(data) + _parseNum(value);
}

num subtract(dynamic data, dynamic value) {
  return _parseNum(data) - _parseNum(value);
}

num multiply(dynamic data, dynamic value) {
  return _parseNum(data) * _parseNum(value);
}

num divide(dynamic data, dynamic value) {
  final div = _parseNum(value);
  if (div == 0) return 0;
  return _parseNum(data) / div;
}

num mod(dynamic data, dynamic value) {
  final div = _parseNum(value);
  if (div == 0) return 0;
  return _parseNum(data) % div;
}

num power(dynamic data, dynamic value) {
  final num base = _parseNum(data);
  final num exponent = _parseNum(value);
  return math.pow(base, exponent);
}

double squareRoot(dynamic data) {
  final num a = _parseNum(data);
  return math.sqrt(a);
}

num absoluteValue(dynamic data) {
  final num a = _parseNum(data);
  return a.abs();
}

int ceil(dynamic data) {
  final double a = double.tryParse(data?.toString() ?? '') ?? 0.0;
  return a.ceil();
}

int floor(dynamic data) {
  final double a = double.tryParse(data?.toString() ?? '') ?? 0.0;
  return a.floor();
}

int round(dynamic data) {
  final double a = double.tryParse(data?.toString() ?? '') ?? 0.0;
  return a.round();
}

num max(dynamic data, [dynamic value]) {
  final num a = _parseNum(data);
  if (value == null) return a;
  final num b = _parseNum(value);
  return math.max(a, b);
}

num min(dynamic data, [dynamic value]) {
  final num a = _parseNum(data);
  if (value == null) return a;
  final num b = _parseNum(value);
  return math.min(a, b);
}

int random(dynamic data) {
  final int a = int.tryParse(data?.toString() ?? '') ?? 0;
  if (a <= 0) return 0;
  return math.Random().nextInt(a);
}

int randoN(dynamic data, dynamic value) {
  final int n = int.tryParse(value?.toString() ?? '100') ?? 100;
  if (n < 0) return 0;
  return math.Random().nextInt(n + 1);
}

int randomMN(dynamic data, dynamic minValue, dynamic maxValue) {
  final int m = int.tryParse(minValue?.toString() ?? '0') ?? 0;
  final int n = int.tryParse(maxValue?.toString() ?? '100') ?? 100;
  if (n <= m) return m;
  return m + math.Random().nextInt(n - m + 1);
}

// --- Conversion Functions ---
String convertToString(dynamic data) {
  return data?.toString() ?? '';
}

/// Mimics React operationUtils.convertToInt: coerces [data] to a number
/// without dropping decimals or failing on floating-point strings like "691.16".
/// In CMS, users apply `toInt` as a generic coercion to number before math operations (e.g. `add`).
num convertToInt(dynamic data) {
  if (data == null) return 0;
  if (data is num) return data;
  final str = data.toString().trim();
  return num.tryParse(str) ?? 0;
}

double convertToDouble(dynamic data) {
  if (data is double) return data;
  if (data is int) return data.toDouble();
  return double.tryParse(data?.toString() ?? '') ?? 0.0;
}

double convertToDecimal(dynamic data) {
  if (data is double) return data;
  if (data is int) return data.toDouble();
  return double.tryParse(data?.toString() ?? '') ?? 0.0;
}

double convertToFloat(dynamic data) {
  if (data is double) return data;
  if (data is int) return data.toDouble();
  return double.tryParse(data?.toString() ?? '') ?? 0.0;
}

T _castOrConvertValue<T>(dynamic value) {
  if (value is T) return value;
  
  if (T == String) {
    return (value?.toString() ?? '') as T;
  }
  if (T == int) {
    if (value is num) return value.toInt() as T;
    return (int.tryParse(value?.toString() ?? '') ?? 0) as T;
  }
  if (T == double) {
    if (value is num) return value.toDouble() as T;
    return (double.tryParse(value?.toString() ?? '') ?? 0.0) as T;
  }
  if (T == num) {
    return (num.tryParse(value?.toString() ?? '') ?? 0) as T;
  }
  if (T == bool) {
    if (value == null) return false as T;
    final str = value.toString().toLowerCase().trim();
    return (str == 'true' || str == '1') as T;
  }
  
  return value as T;
}

// --- Array Modifiers ---

List<dynamic> pushBeginning(dynamic data, dynamic value) {
  if (data is List) {
    var copy = List<dynamic>.from(data);
    copy.insert(0, value);
    return copy;
  }
  return <dynamic>[];
}

List<dynamic> pushEnd(dynamic data, dynamic value) {
  if (data is List) {
    var copy = List<dynamic>.from(data);
    copy.add(value);
    return copy;
  }
  return <dynamic>[];
}

List<dynamic> insertAtIndex(dynamic data, dynamic indexData, dynamic value) {
  if (data is List) {
    var index = int.tryParse(indexData?.toString() ?? '') ?? 0;
    var copy = List<dynamic>.from(data);
    if (index >= 0 && index <= copy.length) {
      copy.insert(index, value);
    }
    return copy;
  }
  return <dynamic>[];
}

List<dynamic> popBeginning(dynamic data) {
  if (data is List) {
    var copy = List<dynamic>.from(data);
    if (copy.isNotEmpty) copy.removeAt(0);
    return copy;
  }
  return <dynamic>[];
}

List<dynamic> popEnd(dynamic data) {
  if (data is List) {
    var copy = List<dynamic>.from(data);
    if (copy.isNotEmpty) copy.removeLast();
    return copy;
  }
  return <dynamic>[];
}

List<dynamic> popFromIndex(dynamic data, dynamic indexData) {
  if (data is List) {
    var copy = List<dynamic>.from(data);
    var index = int.tryParse(indexData?.toString() ?? '') ?? 0;
    if (index >= 0 && index < copy.length) {
      copy.removeAt(index);
    }
    return copy;
  }
  return <dynamic>[];
}

dynamic first(dynamic data) {
  if (data is List) return data.isNotEmpty ? data.first : null;
  if (data is String) return data.isNotEmpty ? data[0] : '';
  return data;
}

dynamic last(dynamic data) {
  if (data is List) return data.isNotEmpty ? data.last : null;
  if (data is String) return data.isNotEmpty ? data[data.length - 1] : '';
  return data;
}

List<dynamic> updateAtIndex(dynamic data, dynamic indexData, dynamic value) {
  if (data is List) {
    var copy = List<dynamic>.from(data);
    var index = int.tryParse(indexData?.toString() ?? '') ?? 0;
    if (index >= 0 && index < copy.length) {
      copy[index] = value;
    }
    return copy;
  }
  return <dynamic>[];
}

List<T> filter<T>(dynamic data, Map<String, dynamic>? function) {
  if (data is! List) return <T>[];
  final filterCondition = function?["filterConditionData"];
  final copy = List<T>.from(data);
  if (filterCondition == null) return copy;

  return copy.where((item) {
    try {
      return _evaluateCondition(item, filterCondition);
    } catch (e) {
      return false;
    }
  }).toList();
}

bool _evaluateCondition(dynamic item, Map<String, dynamic> condition) {
  final type = condition["type"]?.toString() ?? "single_condition";
  if (type == "combine_condition") {
    final conditions = condition["conditions"] as List?;
    final conditionType = condition["conditionType"]?.toString() ?? "AND";
    if (conditions == null || conditions.isEmpty) return true;

    if (conditionType == "OR") {
      for (var cond in conditions) {
        final subCond = cond is Map ? (cond["value"] ?? cond) : cond;
        if (subCond is Map<String, dynamic> && _evaluateCondition(item, subCond)) {
          return true;
        }
      }
      return false;
    } else {
      for (var cond in conditions) {
        final subCond = cond is Map ? (cond["value"] ?? cond) : cond;
        if (subCond is Map<String, dynamic> && !_evaluateCondition(item, subCond)) {
          return false;
        }
      }
      return true;
    }
  } else {
    return _evaluateSingleCondition(item, condition);
  }
}

bool _evaluateSingleCondition(dynamic item, Map<String, dynamic> condition) {
  final String operator = condition["operator"]?.toString() ?? "==";
  dynamic resolvedSecondValue = condition["secondValue"];
  // The studio wraps a static compare value as {value, actualValue, displayValue};
  // unwrap it so the comparison sees the raw scalar instead of the map's toString().
  if (resolvedSecondValue is Map) {
    resolvedSecondValue = resolvedSecondValue["actualValue"] ??
        resolvedSecondValue["value"] ??
        resolvedSecondValue["displayValue"];
  }

  String? itemJsonPath = _buildFilterItemPath(condition["firstValue"]);
  if (itemJsonPath == null) itemJsonPath = _buildFilterItemPath(condition["firstValueMetadata"]);

  dynamic itemValue;
  if (itemJsonPath != null && item is Map) {
    itemValue = _getByPath(Map<String, dynamic>.from(item), itemJsonPath);
  } else {
    itemValue = item;
  }

  return _compareFilterValues(itemValue, operator, resolvedSecondValue);
}

dynamic _getByPath(Map<String, dynamic> map, String path) {
  final parts = path.split('.');
  dynamic current = map;
  for (final p in parts) {
    if (current is Map) {
      current = current[p];
    } else {
      return null;
    }
  }
  return current;
}

String? _buildFilterItemPath(dynamic source) {
  if (source is! Map) return null;
  final pathItems = source["assignJsonPathItems"];
  if (pathItems is! List || pathItems.isEmpty) return null;

  final pathBuffer = StringBuffer();
  for (final seg in pathItems) {
    if (seg is Map && seg["path"] != null) {
      pathBuffer.write(seg["path"]);
    }
  }
  String built = pathBuffer.toString();
  if (built.startsWith(r'$.')) built = built.substring(2);
  else if (built.startsWith(r'$')) built = built.substring(1);
  return built.isNotEmpty ? built : null;
}

bool _compareFilterValues(dynamic value1, String operator, dynamic value2) {
  final v1Str = value1?.toString().trim() ?? '';
  final v2Str = value2?.toString().trim() ?? '';
  final num1 = num.tryParse(v1Str);
  final num2 = num.tryParse(v2Str);

  switch (operator) {
    case "==":
      if (num1 != null && num2 != null) return num1 == num2;
      return v1Str == v2Str;
    case "!=":
      if (num1 != null && num2 != null) return num1 != num2;
      return v1Str != v2Str;
    case ">":
      if (num1 != null && num2 != null) return num1 > num2;
      return false;
    case "<":
      if (num1 != null && num2 != null) return num1 < num2;
      return false;
    case ">=":
      if (num1 != null && num2 != null) return num1 >= num2;
      return false;
    case "<=":
      if (num1 != null && num2 != null) return num1 <= num2;
      return false;
    case "contains":
      return v1Str.contains(v2Str);
    case "not_contains":
      return !v1Str.contains(v2Str);
    case "starts_with":
      return v1Str.startsWith(v2Str);
    case "ends_with":
      return v1Str.endsWith(v2Str);
    default:
      return false;
  }
}

dynamic reduceNew(dynamic data, Map<String, dynamic>? function) {
  if (data is! List) return data;
  // The studio emits `reduceElement` / `reduceOperation`; keep the legacy
  // `reduceElementPath` / `operation` as fallbacks.
  String reduceElementPath =
      (function?['reduceElementPath'] ?? function?['reduceElement'])?.toString() ?? '';
  String operation =
      (function?['operation'] ?? function?['reduceOperation'])?.toString() ?? '';

  // "Filter Item" (or a bare `$` path) means the array element itself.
  if (reduceElementPath == 'Filter Item' || reduceElementPath == r'$.' || reduceElementPath == r'$') {
    reduceElementPath = '';
  } else if (reduceElementPath.startsWith(r'$.')) {
    reduceElementPath = reduceElementPath.substring(2);
  } else if (reduceElementPath.startsWith(r'$')) {
    reduceElementPath = reduceElementPath.substring(1);
  }

  double toDouble(dynamic v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0.0;
  num compact(double v) => v == v.truncateToDouble() ? v.toInt() : v;
  
  bool isEmptyPath = reduceElementPath.isEmpty;
  dynamic extract(dynamic e) => isEmptyPath ? e : (e is Map ? e[reduceElementPath] : e);

  if (operation == 'Sum') {
    final double sum = data.fold(0.0, (s, e) => s + toDouble(extract(e)));
    return compact(sum);
  }
  if (operation == 'Prod') {
    final double prod = data.fold(1.0, (s, e) => s * toDouble(extract(e)));
    return compact(prod);
  }
  if (operation == 'Avg') {
    if (data.isEmpty) return 0;
    final double sum = data.fold(0.0, (s, e) => s + toDouble(extract(e)));
    return compact(sum / data.length);
  }
  if (operation == 'Min') {
    if (data.isEmpty) return 0;
    final double minVal = data.map((e) => toDouble(extract(e))).reduce((a, b) => a < b ? a : b);
    return compact(minVal);
  }
  if (operation == 'Max') {
    if (data.isEmpty) return 0;
    final double maxVal = data.map((e) => toDouble(extract(e))).reduce((a, b) => a > b ? a : b);
    return compact(maxVal);
  }
  if (operation == 'Count') {
    return data.length;
  }
  if (operation == "Concat") {
    return data.map((e) => extract(e)?.toString() ?? '').join("");
  }
  if (operation == "Join") {
    var separator = function?['joinSeparator']?.toString() ?? ',';
    return data.map((e) => extract(e)?.toString() ?? '').join(separator);
  }
  return data;
}

List<T> sortList<T>(dynamic data, Map<String, dynamic>? function) {
  if (data is! List) return <T>[];
  final copy = List<T>.from(data);
  final bool descending = (function?['sortOrder']?.toString() ?? 'asc') == 'desc';
  copy.sort((a, b) {
    final numA = num.tryParse(a.toString());
    final numB = num.tryParse(b.toString());
    int cmp;
    if (numA != null && numB != null) cmp = numA.compareTo(numB);
    else cmp = a.toString().compareTo(b.toString());
    return descending ? -cmp : cmp;
  });
  return copy;
}

List<T> sortListByProperty<T>(dynamic data, Map<String, dynamic>? function) {
  if (data is! List) return <T>[];
  final copy = List<T>.from(data);
  final String sortKey = function?['sortKey']?.toString() ?? '';
  final bool descending = (function?['sortOrder']?.toString() ?? 'asc') == 'desc';
  if (sortKey.isEmpty) return copy;
  
  dynamic _val(dynamic item) {
    if (item is Map) return item[sortKey];
    try { return (item as dynamic)[sortKey]; } catch (_) { return null; }
  }

  copy.sort((a, b) {
    final dynamic valA = _val(a);
    final dynamic valB = _val(b);
    final numA = num.tryParse(valA?.toString() ?? '');
    final numB = num.tryParse(valB?.toString() ?? '');
    int cmp;
    if (numA != null && numB != null) cmp = numA.compareTo(numB);
    else cmp = (valA?.toString() ?? '').compareTo(valB?.toString() ?? '');
    return descending ? -cmp : cmp;
  });
  return copy;
}

List<T> sortListCustom<T>(dynamic data, Map<String, dynamic>? function) {
  if (data is! List) return <T>[];
  final copy = List<T>.from(data);
  final String comparatorField = function?['comparatorField']?.toString() ?? '';
  final bool descending = (function?['sortOrder']?.toString() ?? 'asc') == 'desc';

  dynamic resolve(dynamic item) {
    if (comparatorField.isEmpty) return item;
    if (item is Map) return item[comparatorField];
    if (comparatorField == 'length') return item.toString().length;
    return item;
  }

  copy.sort((a, b) {
    final dynamic valA = resolve(a);
    final dynamic valB = resolve(b);
    final String strA = valA?.toString() ?? '';
    final String strB = valB?.toString() ?? '';
    int cmp;
    final numA = num.tryParse(strA);
    final numB = num.tryParse(strB);
    if (numA != null && numB != null) {
      cmp = numA.compareTo(numB);
    } else if (DateTime.tryParse(strA) != null && DateTime.tryParse(strB) != null) {
      cmp = DateTime.parse(strA).compareTo(DateTime.parse(strB));
    } else {
      cmp = strA.compareTo(strB);
    }
    return descending ? -cmp : cmp;
  });
  return copy;
}

// --- Utility Functions ---

num increment(dynamic data, [dynamic value]) {
  final num current = num.tryParse(data?.toString() ?? '') ?? 0;
  final num step = num.tryParse(value?.toString() ?? '1') ?? 1;
  return current + step;
}

num decrement(dynamic data, [dynamic value]) {
  final num current = num.tryParse(data?.toString() ?? '') ?? 0;
  final num step = num.tryParse(value?.toString() ?? '1') ?? 1;
  return current - step;
}

String urlEncode(dynamic data) {
  return Uri.encodeComponent(data?.toString() ?? '');
}

String urlDecode(dynamic data) {
  try {
    return Uri.decodeComponent(data?.toString() ?? '');
  } catch (e) {
    return data?.toString() ?? '';
  }
}

// --- Date Functions ---

DateTime _parseDate(dynamic data) {
  if (data is DateTime) return data;
  if (data is int) {
    return DateTime.fromMillisecondsSinceEpoch(data);
  }
  final raw = data?.toString().trim() ?? '';
  if (raw.isEmpty) return DateTime.now();
  return DateTime.tryParse(raw) ?? DateTime.now();
}

DateTime? string_to_date(dynamic data) {
  if (data == null) return null;
  return _parseDate(data);
}

DateTime? stringToDate(dynamic data) => string_to_date(data);

DateTime now(dynamic data) {
  return DateTime.now();
}

DateTime addDays(dynamic data, dynamic value) {
  final days = int.tryParse(value?.toString() ?? '') ?? 0;
  return _parseDate(data).add(Duration(days: days));
}

DateTime addHours(dynamic data, dynamic value) {
  final hours = int.tryParse(value?.toString() ?? '') ?? 0;
  return _parseDate(data).add(Duration(hours: hours));
}

DateTime addMinutes(dynamic data, dynamic value) {
  final minutes = int.tryParse(value?.toString() ?? '') ?? 0;
  return _parseDate(data).add(Duration(minutes: minutes));
}

DateTime subtractDays(dynamic data, dynamic value) {
  final days = int.tryParse(value?.toString() ?? '') ?? 0;
  return _parseDate(data).subtract(Duration(days: days));
}

/// Parses a date the way JavaScript's `new Date(x)` does for the one case that
/// differs from Dart: a date-only string ("2026-03-01") is UTC midnight, where
/// Dart would read it as local midnight and a span across a DST change would come
/// out an hour short.
DateTime _parseDateLikeJs(dynamic data) {
  final raw = data is String ? data.trim() : '';
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(raw);
  if (m != null) {
    return DateTime.utc(
        int.parse(m.group(1)!), int.parse(m.group(2)!), int.parse(m.group(3)!));
  }
  return _parseDate(data);
}

/// Whole days from [data] to [value], rounded down: positive when [value] is the
/// later date. This is the ReactJS util's direction (`value - data`), so
/// differenceInDays("2026-03-01", "2026-03-10") is 9.
int differenceInDays(dynamic data, dynamic value) {
  final ms = _parseDateLikeJs(value).millisecondsSinceEpoch -
      _parseDateLikeJs(data).millisecondsSinceEpoch;
  return (ms / Duration.millisecondsPerDay).floor();
}

const _monthNames = [
  'January', 'February', 'March', 'April', 'May', 'June', 'July',
  'August', 'September', 'October', 'November', 'December',
];

/// Formats [data] with whatever pattern the CMS author typed.
///
/// The pattern is free text in the CMS, and authors write it the way it reads
/// rather than in strict Unicode tokens — project 718 sends
/// "yyyy-mm-dd hh:mm:ss" and means year-month-day 24h-hour:minute:second. The
/// old chain of replaceAll calls only knew `MM`/`HH`, so that came out as
/// "2026-50-05 hh:50:35" (minutes in the month slot, `hh` left as text).
///
/// Standard tokens behave as usual (yyyy/yy, MMMM/MMM/MM/M, dd/d, HH/H, hh/h,
/// mm/m, ss/s, SSS, a; text in single quotes is literal). Two readings are
/// lenient, because a strict reading can only ever be a mistake:
///  * a lowercase `mm` is the MONTH when the pattern has no uppercase `M` and
///    the `mm` is not part of a time (no `:` beside it, no hour/second token
///    next to it). "dd/mm/yyyy" and "yyyy-mm-dd" give the month; "hh:mm" and
///    "yyyy-MM-dd HH:mm" still give minutes.
///  * `hh`/`h` is 24-hour unless the pattern has an `a`/`A` am/pm marker — an
///    API timestamp without am/pm cannot be 12-hour.
String forMatDate(dynamic data, dynamic pattern) {
  final date = _parseDate(data);
  final raw = pattern?.toString() ?? '';
  final format = raw.trim().isEmpty ? 'yyyy-MM-dd' : raw;

  // Split into runs of one repeated letter, quoted literals, and other text.
  final tokens = <String>[];
  for (var i = 0; i < format.length;) {
    final ch = format[i];
    if (ch == "'") {
      final end = format.indexOf("'", i + 1);
      final stop = end == -1 ? format.length : end + 1;
      tokens.add(format.substring(i, stop));
      i = stop;
      continue;
    }
    var j = i + 1;
    if (RegExp(r'[A-Za-z]').hasMatch(ch)) {
      while (j < format.length && format[j] == ch) {
        j++;
      }
    }
    tokens.add(format.substring(i, j));
    i = j;
  }

  final hasUpperMonth = format.replaceAll(RegExp(r"'[^']*'"), '').contains('M');
  final hasMeridiem = tokens.any((t) => t.startsWith('a') || t.startsWith('A'));
  bool isTimeLetter(String t) => t.isNotEmpty && 'hHs'.contains(t[0]);

  bool lowerMmIsMonth(int index) {
    if (hasUpperMonth) return false;
    for (final step in [-1, 1]) {
      final k = index + step;
      if (k < 0 || k >= tokens.length) continue;
      final neighbour = tokens[k];
      if (neighbour.contains(':')) return false;
      if (isTimeLetter(neighbour)) return false;
      // Look one token further, past a single separator such as " " or "-".
      final far = index + step * 2;
      if (neighbour.length == 1 &&
          !RegExp(r'[A-Za-z]').hasMatch(neighbour) &&
          far >= 0 &&
          far < tokens.length &&
          isTimeLetter(tokens[far]) &&
          neighbour != ' ') {
        return false;
      }
    }
    return true;
  }

  String pad(int value, int width) => value.toString().padLeft(width, '0');
  final hour12 = date.hour % 12 == 0 ? 12 : date.hour % 12;

  final out = StringBuffer();
  for (var i = 0; i < tokens.length; i++) {
    final t = tokens[i];
    if (t.startsWith("'")) {
      final body = t.length >= 2 && t.endsWith("'") ? t.substring(1, t.length - 1) : t.substring(1);
      out.write(body.isEmpty ? "'" : body);
      continue;
    }
    final n = t.length;
    switch (t[0]) {
      case 'y':
      case 'Y':
        out.write(n == 2 ? pad(date.year % 100, 2) : pad(date.year, n));
      case 'M':
        out.write(n >= 4
            ? _monthNames[date.month - 1]
            : n == 3
                ? _monthNames[date.month - 1].substring(0, 3)
                : pad(date.month, n));
      case 'm':
        out.write(pad(lowerMmIsMonth(i) ? date.month : date.minute, n.clamp(1, 2)));
      case 'd':
      case 'D':
        out.write(pad(date.day, n.clamp(1, 2)));
      case 'H':
        out.write(pad(date.hour, n.clamp(1, 2)));
      case 'h':
        out.write(pad(hasMeridiem ? hour12 : date.hour, n.clamp(1, 2)));
      case 's':
        out.write(pad(date.second, n.clamp(1, 2)));
      case 'S':
        out.write(pad(date.millisecond, 3).substring(0, n.clamp(1, 3)));
      case 'a':
      case 'A':
        out.write(date.hour < 12 ? 'AM' : 'PM');
      default:
        out.write(t);
    }
  }
  return out.toString();
}

int getYear(dynamic data) {
  return _parseDate(data).year;
}

int getMonth(dynamic data) {
  return _parseDate(data).month;
}

int getDay(dynamic data) {
  return _parseDate(data).day;
}

int getHour(dynamic data) {
  return _parseDate(data).hour;
}

int getMinute(dynamic data) {
  return _parseDate(data).minute;
}

int getWeekday(dynamic data) {
  return _parseDate(data).weekday;
}

bool isBefore(dynamic data, dynamic value) {
  return _parseDate(data).isBefore(_parseDate(value));
}

bool isAfter(dynamic data, dynamic value) {
  return _parseDate(data).isAfter(_parseDate(value));
}

int toTimestamp(dynamic data) {
  return _parseDate(data).millisecondsSinceEpoch;
}


// --- Format & Key Utilities ---


dynamic currency_convert(dynamic value, [dynamic locale, dynamic currencyCode]) {
  if (value is List) return value.map((e) => currency_convert(e, locale, currencyCode)).toList();
  if (value == null) return '';
  final num val = num.tryParse(value.toString()) ?? 0;
  final loc = locale?.toString();
  final code = currencyCode?.toString();
  try {
    final l = loc != null && loc.isNotEmpty ? loc : 'en_US';
    // An ISO code (INR) gets its symbol from intl; a short non-code text ($, Rs) is the symbol itself.
    // NumberFormat.currency(name: 'INR') alone prints the code, "INR1,234.50", not "₹1,234.50".
    final iso = code != null && RegExp(r'^[A-Z]{3}$').hasMatch(code);
    final symbolOnly = code != null && code.isNotEmpty && !iso && code.length <= 3;
    final format = symbolOnly
        ? NumberFormat.currency(locale: l, name: code, symbol: code)
        : NumberFormat.simpleCurrency(locale: l, name: iso ? code : null);
    return format.format(val);
  } catch (_) {
    return '$val';
  }
}
dynamic currencyConvert(dynamic value, [dynamic locale, dynamic currencyCode]) => currency_convert(value, locale, currencyCode);

dynamic thousands_separator(dynamic value, [dynamic locale]) {
  if (value is List) return value.map((e) => thousands_separator(e, locale)).toList();
  if (value == null) return '';
  final num val = num.tryParse(value.toString()) ?? 0;
  final loc = locale?.toString();
  try {
    final format = NumberFormat.decimalPattern(loc != null && loc.isNotEmpty ? loc : 'en_US');
    return format.format(val);
  } catch (_) {
    return '$val';
  }
}
dynamic thousandsSeparator(dynamic value, [dynamic locale]) => thousands_separator(value, locale);

dynamic custom_decimal(dynamic value, [dynamic places = 2]) {
  if (value is List) return value.map((e) => custom_decimal(e, places)).toList();
  if (value == null) return '';
  final num val = num.tryParse(value.toString()) ?? 0;
  final int p = places is int ? places : int.tryParse(places?.toString() ?? '2') ?? 2;
  return val.toStringAsFixed(p.clamp(0, 20));
}
dynamic customDecimal(dynamic value, [dynamic places = 2]) => custom_decimal(value, places);

dynamic percentage(dynamic value) {
  if (value is List) return value.map((e) => percentage(e)).toList();
  if (value == null) return '0%';
  final num val = num.tryParse(value.toString()) ?? 0;
  final double numVal = val / 100;
  return '$numVal%';
}

dynamic ordinal(dynamic value) {
  if (value is List) return value.map((e) => ordinal(e)).toList();
  if (value == null) return '';
  final int n = int.tryParse(value.toString()) ?? 0;
  final int absN = n.abs();
  final int mod100 = absN % 100;
  final int mod10 = absN % 10;
  String suffix = 'th';
  if (mod100 < 11 || mod100 > 13) {
    if (mod10 == 1) suffix = 'st';
    else if (mod10 == 2) suffix = 'nd';
    else if (mod10 == 3) suffix = 'rd';
  }
  return '$n$suffix';
}

dynamic get_all_keys(dynamic data) {
  if (data == null) return [];
  if (data is Map) return data.keys.toList();
  if (data is List) {
    return List.generate(data.length, (i) => i.toString());
  }
  try {
    final json = (data as dynamic).toJson();
    if (json is Map) return json.keys.toList();
  } catch (_) {}
  try {
    if (data is String) {
      final decoded = jsonDecode(data);
      if (decoded is Map) return decoded.keys.toList();
    }
  } catch (_) {}
  return [];
}
dynamic getAllKeys(dynamic data) => get_all_keys(data);

dynamic get_value_by_key(dynamic data, dynamic key) {
  if (data == null || key == null) return null;
  final k = key.toString();
  if (data is Map) {
    if (data.containsKey(key)) return data[key];
    if (data.containsKey(k)) return data[k];
    return null;
  }
  if (data is List) {
    final idx = int.tryParse(k);
    if (idx != null && idx >= 0 && idx < data.length) return data[idx];
    return null;
  }
  try {
    final json = (data as dynamic).toJson();
    if (json is Map) {
      if (json.containsKey(key)) return json[key];
      if (json.containsKey(k)) return json[k];
    }
  } catch (_) {}
  try {
    if (data is String) {
      final decoded = jsonDecode(data);
      if (decoded is Map) return decoded[key] ?? decoded[k];
    }
  } catch (_) {}
  return null;
}
dynamic getValueByKey(dynamic data, dynamic key) => get_value_by_key(data, key);

String stringify(dynamic data) {
  if (data == null) return '';
  if (data is String) return data;
  try {
    return jsonEncode(data, toEncodable: (obj) {
      try {
        return (obj as dynamic).toJson();
      } catch (_) {
        return obj.toString();
      }
    });
  } catch (_) {
    return data.toString();
  }
}
