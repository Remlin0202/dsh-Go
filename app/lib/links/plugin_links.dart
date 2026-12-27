// Plugin links stubbed out (hosted share links removed).

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'link_router.dart';

String marketPluginLink(String name) => 'https://www.npmjs.com/package/$name';
String? marketPluginLinkName(Uri uri) => null;
Future<bool> openMarketPluginLink(BuildContext context, Uri uri) async => false;
VoidCallback registerPluginLinks(LinkRouter router) => () {};
