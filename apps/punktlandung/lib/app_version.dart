import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Reads the real installed version and build from the native iOS bundle.
class AppVersionLabel extends StatefulWidget {
  const AppVersionLabel({super.key, this.compact = false});

  final bool compact;

  @override
  State<AppVersionLabel> createState() => _AppVersionLabelState();
}

class _AppVersionLabelState extends State<AppVersionLabel> {
  static const _channel = MethodChannel('de.juxilo.punktlandung/monetization');
  late final Future<Map<String, String>?> _version = _readVersion();

  Future<Map<String, String>?> _readVersion() async {
    try {
      return await _channel.invokeMapMethod<String, String>('appVersion');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, String>?>(
    future: _version,
    builder: (context, snapshot) {
      final version = snapshot.data?['version'];
      final build = snapshot.data?['build'];
      final label = version == null || version.isEmpty
          ? 'Version: –'
          : 'Version: $version${build == null || build.isEmpty ? '' : ' · Build $build'}';
      return Padding(
        padding: widget.compact
            ? const EdgeInsets.only(top: 6)
            : const EdgeInsets.only(bottom: 12),
        child: Text(
          label,
          key: const Key('app-version-text'),
          textAlign: widget.compact ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: widget.compact ? 11 : 14,
            color: const Color(0xFFA9A5BF),
            height: 1.2,
          ),
        ),
      );
    },
  );
}
