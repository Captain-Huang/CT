import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class SecureAiKeyStore {
  const SecureAiKeyStore();

  static const _fileName = 'mindloop_ai_key.bin';
  static const _androidChannel = MethodChannel('mindloop/secure_store');

  Future<String> readApiKey() async {
    if (Platform.isAndroid) {
      return await _androidChannel.invokeMethod<String>('readApiKey') ?? '';
    }
    final file = await _keyFile();
    if (!await file.exists()) {
      return '';
    }
    final bytes = await file.readAsBytes();
    if (bytes.isEmpty) {
      return '';
    }
    if (Platform.isWindows) {
      return utf8.decode(_decryptWindows(bytes));
    }
    return utf8.decode(base64Decode(utf8.decode(bytes)));
  }

  Future<void> writeApiKey(String apiKey) async {
    final value = apiKey.trim();
    if (value.isEmpty) {
      return;
    }
    if (Platform.isAndroid) {
      await _androidChannel.invokeMethod<void>('writeApiKey', value);
      return;
    }
    final file = await _keyFile();
    await file.parent.create(recursive: true);
    final bytes = utf8.encode(value);
    if (Platform.isWindows) {
      await file.writeAsBytes(_encryptWindows(Uint8List.fromList(bytes)));
      return;
    }
    await file.writeAsString(base64Encode(bytes));
  }

  Future<void> clearApiKey() async {
    if (Platform.isAndroid) {
      await _androidChannel.invokeMethod<void>('clearApiKey');
      return;
    }
    final file = await _keyFile();
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<File> _keyFile() async {
    final directory = await getApplicationSupportDirectory();
    return File('${directory.path}${Platform.pathSeparator}$_fileName');
  }

  Uint8List _encryptWindows(Uint8List plain) {
    final inBlob = calloc<_DataBlob>();
    final outBlob = calloc<_DataBlob>();
    final data = calloc<Uint8>(plain.length);
    try {
      data.asTypedList(plain.length).setAll(0, plain);
      inBlob.ref
        ..cbData = plain.length
        ..pbData = data;
      final crypt32 = DynamicLibrary.open('crypt32.dll');
      final cryptProtectData = crypt32.lookupFunction<
          Int32 Function(
            Pointer<_DataBlob>,
            Pointer<Utf16>,
            Pointer<_DataBlob>,
            Pointer<Void>,
            Pointer<Void>,
            Uint32,
            Pointer<_DataBlob>,
          ),
          int Function(
            Pointer<_DataBlob>,
            Pointer<Utf16>,
            Pointer<_DataBlob>,
            Pointer<Void>,
            Pointer<Void>,
            int,
            Pointer<_DataBlob>,
          )>('CryptProtectData');
      final ok = cryptProtectData(
        inBlob,
        nullptr,
        nullptr,
        nullptr,
        nullptr,
        0,
        outBlob,
      );
      if (ok == 0) {
        throw const FileSystemException('Windows DPAPI encryption failed');
      }
      return Uint8List.fromList(
        outBlob.ref.pbData.asTypedList(outBlob.ref.cbData),
      );
    } finally {
      if (outBlob.ref.pbData.address != 0) {
        _localFree(outBlob.ref.pbData.cast());
      }
      calloc.free(data);
      calloc.free(inBlob);
      calloc.free(outBlob);
    }
  }

  Uint8List _decryptWindows(Uint8List encrypted) {
    final inBlob = calloc<_DataBlob>();
    final outBlob = calloc<_DataBlob>();
    final data = calloc<Uint8>(encrypted.length);
    try {
      data.asTypedList(encrypted.length).setAll(0, encrypted);
      inBlob.ref
        ..cbData = encrypted.length
        ..pbData = data;
      final crypt32 = DynamicLibrary.open('crypt32.dll');
      final cryptUnprotectData = crypt32.lookupFunction<
          Int32 Function(
            Pointer<_DataBlob>,
            Pointer<Pointer<Utf16>>,
            Pointer<_DataBlob>,
            Pointer<Void>,
            Pointer<Void>,
            Uint32,
            Pointer<_DataBlob>,
          ),
          int Function(
            Pointer<_DataBlob>,
            Pointer<Pointer<Utf16>>,
            Pointer<_DataBlob>,
            Pointer<Void>,
            Pointer<Void>,
            int,
            Pointer<_DataBlob>,
          )>('CryptUnprotectData');
      final ok = cryptUnprotectData(
        inBlob,
        nullptr,
        nullptr,
        nullptr,
        nullptr,
        0,
        outBlob,
      );
      if (ok == 0) {
        return Uint8List(0);
      }
      return Uint8List.fromList(
        outBlob.ref.pbData.asTypedList(outBlob.ref.cbData),
      );
    } finally {
      if (outBlob.ref.pbData.address != 0) {
        _localFree(outBlob.ref.pbData.cast());
      }
      calloc.free(data);
      calloc.free(inBlob);
      calloc.free(outBlob);
    }
  }

  void _localFree(Pointer<Void> pointer) {
    final kernel32 = DynamicLibrary.open('kernel32.dll');
    final localFree = kernel32.lookupFunction<
        Pointer<Void> Function(Pointer<Void>),
        Pointer<Void> Function(Pointer<Void>)>('LocalFree');
    localFree(pointer);
  }
}

base class _DataBlob extends Struct {
  @Uint32()
  external int cbData;

  external Pointer<Uint8> pbData;
}
