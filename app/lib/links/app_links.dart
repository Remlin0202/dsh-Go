// Incoming app links (`dshgo://…`) and files routed to their feature.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/sessions_state.dart' show currentSessionProvider;
import 'computer_links.dart';
import 'link_router.dart';
import 'page_links.dart' show pageLinkResolverProvider, registerPageLinks;

export 'link_router.dart';

class LinkHost extends ConsumerStatefulWidget {
  const LinkHost({super.key});

  @override
  ConsumerState<LinkHost> createState() => _LinkHostState();
}

class _LinkHostState extends ConsumerState<LinkHost> {
  late final LinkRouter _router;
  late final VoidCallback _offPages;
  late final VoidCallback _offComputers;

  @override
  void initState() {
    super.initState();
    _router = ref.read(linkRouterProvider);
    _offComputers = registerComputerLinks(_router);
    _offPages = registerPageLinks(
      _router,
      session: () => ref.read(currentSessionProvider),
      page: ref.read(pageLinkResolverProvider),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _router.attach(context, toast: _toast);
    });
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _offComputers();
    _offPages();
    _router.detach(context);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
