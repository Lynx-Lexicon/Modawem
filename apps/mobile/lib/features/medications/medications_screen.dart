import 'package:material_ui/material_ui.dart';

import 'package:modawem_app/core/l10n/app_localizations_extension.dart';
import 'package:modawem_app/shared/widgets/app_header.dart';
import 'package:modawem_app/shared/widgets/placeholder_page_content.dart';

class MedicationsScreen extends StatelessWidget {
  const MedicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(
        child: PlaceholderPageContent(labelText: "أدويتي"),
      ),

      body: Center(child: Text(context.l10n.navBarMedications)),
    );
  }
}
