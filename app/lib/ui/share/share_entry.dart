import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../state/artifact_files.dart';
import '../../state/artifacts.dart';

/// Shares a delivered artifact file via the system share sheet.
Future<void> shareArtifact(BuildContext context, {required String sessionId, required Artifact artifact}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final files = container.read(artifactFilesProvider);
  if (!files.canFetch) return;
  try {
    final file = await files.materialize(sessionId, artifact).timeout(const Duration(seconds: 20));
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path, name: artifact.name)]));
  } catch (_) {}
}
