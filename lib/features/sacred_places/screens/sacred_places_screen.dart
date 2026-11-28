import 'package:flutter/material.dart';
import 'package:itqan/l10n/app_localizations.dart';

class SacredPlacesScreen extends StatelessWidget {
  const SacredPlacesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context)!.sacredPlacesTitle)),
        body: Center(child: Text(AppLocalizations.of(context)!.sacredPlacesComingSoon)),
      );
}
