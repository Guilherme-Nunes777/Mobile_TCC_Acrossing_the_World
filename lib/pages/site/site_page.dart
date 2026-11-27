import 'package:flutter/material.dart';

import 'site_page_stub.dart'
    if (dart.library.io) 'site_page_mobile.dart'
    if (dart.library.js_interop) 'site_page_web.dart'
    as plataforma;

class SitePage extends StatelessWidget {
  const SitePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const plataforma.SitePagePlataforma();
  }
}
