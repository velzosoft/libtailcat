// Copyright (c) 2026 the libtailcat Dart package authors.
// SPDX-License-Identifier: BSD-3-Clause

/// Pinned prebuilt native artifacts, rewritten by `tool/update_manifest.dart`.
library;

/// `native-<commit>-<n>`; empty until a native release is pinned.
const nativeReleaseTag = 'native-99a157626aa2-2';

/// Base URL of GitHub release downloads.
const nativeReleaseBaseUrl =
    'https://github.com/velzosoft/libtailcat/releases/download';

/// SHA-256 (hex) by `NativeTarget.artifactFileName`. Generated; don't edit.
const nativeArtifacts = <String, String>{
  'libtailcat-macos-arm64.dylib':
      '441be90e02ff86962b81edfb64b3132cbdfc2d174da50dc7ed9c747dddc801d8',
  'libtailcat-macos-x64.dylib':
      '1bf118699b35eeed9def6149ce992a05072154a97d63064aefcd6bdfd5db996d',
  'libtailcat-ios-arm64-iphoneos.dylib':
      'c8d092f93166069f6288b7d144596fe5d962580f78a16dc33e05a4906311ada7',
  'libtailcat-ios-arm64-iphonesimulator.dylib':
      '99fa4f59812564695da9a012b31aa79ccd506974dd312e8af45ff4d2f4fc04f4',
  'libtailcat-ios-x64-iphonesimulator.dylib':
      '34425b154eb7f1db56d34630b74be1ec14035347a3d869b985141d78f7791fc1',
  'libtailcat-linux-x64.so':
      '8ace31f4dd297974621709cb557104685a7e7f3ae25063a159d682380eddbe9a',
  'libtailcat-linux-arm64.so':
      'e77267b88b99965d121e749c947b7a3f906e82ba803af1af5e74403c739570af',
  'libtailcat-windows-x64.dll':
      'd34e045c1196d56763e3fa51095a6d81e8a5d6b85611332d4b2add3cc4fb6479',
  'libtailcat-android-arm64.so':
      '21301260681013f4e846ac695bbdb5c496ceec9088c8d96fccb3c30bf97af993',
  'libtailcat-android-x64.so':
      'f9bdfc90722b763ba3668bc5099ad1aef607b0a793948ebdfd50cf9c1c761a70',
  'libtailcat-android-arm.so':
      '393e66697d24ae2cb2f2f21aaf6929d05d1b09033f60d95cb7701571f3cf7648',
};

/// The prebuilt artifacts of one native release.
final class NativeManifest {
  /// Creates a manifest.
  const NativeManifest({
    required this.releaseTag,
    required this.baseUrl,
    required this.artifacts,
  });

  /// The release this package version pins.
  static const pinned = NativeManifest(
    releaseTag: nativeReleaseTag,
    baseUrl: nativeReleaseBaseUrl,
    artifacts: nativeArtifacts,
  );

  /// Release tag holding the libraries; empty when none is pinned.
  final String releaseTag;

  /// URL the release tags hang under.
  final String baseUrl;

  /// SHA-256 (hex) by artifact file name.
  final Map<String, String> artifacts;

  /// The pinned SHA-256 of [artifactFileName], or `null`.
  String? sha256Of(String artifactFileName) => artifacts[artifactFileName];

  /// Download URL of [artifactFileName], or `null`.
  Uri? urlOf(String artifactFileName) => artifacts.containsKey(artifactFileName)
      ? Uri.parse('$baseUrl/$releaseTag/$artifactFileName')
      : null;
}
