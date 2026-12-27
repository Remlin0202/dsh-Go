// Lightweight Material 3 DshThemeStyle stub (theme packs removed).

import 'dart:io';

import 'package:flutter/material.dart';

import 'highlight_theme.dart';
import 'shapes.dart';
import 'squircle.dart';
import 'surfaces.dart';
import 'typography.dart';

enum ThemeCornerStyle { squircle, round, bevel }

enum ThemeBubbleCorners { uniform, tail, leaf }

enum ThemeHeaderStyle { glass, ghost, outlined, minimal }

enum ThemeHeaderTitleFont { ui, heading, code }

enum ThemeComposerStyle { floatingGlass, solidPaper, outlined }

enum ThemeSendButtonStyle { primary, ink, tonal, outlined }

enum ThemeSendButtonShape { circle, squircle, square }

enum ThemeUserBubbleStyle { soft, outlined, accent, minimal, gradient }

enum ThemeAssistantStyle { plain, card, leftRule, quote, glass }

enum ThemeSuggestionCardStyle { glass, paper, outlined, minimal }

enum ThemeCodeBlockStyle { well, outlined, card }

enum ThemeCodeHeaderStyle { bar, plain }

enum ThemeTurnDivider { none, hairline, dashed, dots, fade }

enum ThemeHeadingStyle { plain, accent, underline, marker }

enum ThemeBulletStyle { dot, dash, diamond, arrow, square }

enum ThemeEmptyLayout { centered, editorial, compact }

enum ThemeHeroStyle { whale, badge, customImage, hidden, glyph, seal }

enum ThemeSuggestionsDisplay { expanded, collapsible, grid }

@immutable
class ThemeLocalizedText {
  const ThemeLocalizedText({this.zh, this.en});

  final String? zh;
  final String? en;
}

@immutable
class ThemeShapeSpec {
  const ThemeShapeSpec({
    this.cornerScale = 1.0,
    this.borderWidth = 0.5,
    this.turnGap = 16.0,
    this.inTurnGap = 8.0,
    this.gutter = 16.0,
    this.cornerStyle = ThemeCornerStyle.round,
    this.bubbleCorners = ThemeBubbleCorners.uniform,
    this.bubbleRadius,
    this.cardRadius,
    this.codeRadius,
    this.composerRadius,
    this.bubblePadH = 16.0,
    this.bubblePadV = 8.0,
    this.bubbleMaxWidth = 0.82,
  });

  final double cornerScale;
  final double borderWidth;
  final double turnGap;
  final double inTurnGap;
  final double gutter;
  final ThemeCornerStyle cornerStyle;
  final ThemeBubbleCorners bubbleCorners;
  final double? bubbleRadius;
  final double? cardRadius;
  final double? codeRadius;
  final double? composerRadius;
  final double bubblePadH;
  final double bubblePadV;
  final double bubbleMaxWidth;
}

@immutable
class ThemeTypographySpec {
  const ThemeTypographySpec({
    this.uiFont = 'system',
    this.readingFont = 'system',
    this.headingFont = 'system',
    this.codeFont = 'mono',
    this.readingScale = 1.0,
    this.readingLineHeight = 1.5,
    this.headingScale = 1.0,
    this.readingLetterSpacing = 0.0,
    this.headingLetterSpacing = 0.0,
    this.headingWeight,
    this.codeScale = 1.0,
  });

  final String uiFont;
  final String readingFont;
  final String headingFont;
  final String codeFont;
  final double readingScale;
  final double readingLineHeight;
  final double headingScale;
  final double readingLetterSpacing;
  final double headingLetterSpacing;
  final int? headingWeight;
  final double codeScale;
}

@immutable
class ThemeEmptyStateSpec {
  const ThemeEmptyStateSpec({
    this.layout = ThemeEmptyLayout.centered,
    this.heroStyle = ThemeHeroStyle.whale,
    this.heroImage,
    this.useReadingFontForGreeting = false,
    this.showConnectedSubtitle = true,
    this.suggestionsDisplay = ThemeSuggestionsDisplay.expanded,
    this.heroGlyph,
    this.heroScale = 1.0,
    this.greeting,
    this.subtitle,
    this.heroOpacity = 0,
    this.heroSize = 0,
    this.showSuggestions = true,
  });

  final ThemeEmptyLayout layout;
  final ThemeHeroStyle heroStyle;
  final String? heroImage;
  final bool useReadingFontForGreeting;
  final bool showConnectedSubtitle;
  final ThemeSuggestionsDisplay suggestionsDisplay;
  final String? heroGlyph;
  final double heroScale;
  final ThemeLocalizedText? greeting;
  final ThemeLocalizedText? subtitle;
  final double heroOpacity;
  final double heroSize;
  final bool showSuggestions;
}

@immutable
class ThemeComponentSpec {
  const ThemeComponentSpec({
    this.headerStyle = ThemeHeaderStyle.minimal,
    this.composerStyle = ThemeComposerStyle.outlined,
    this.sendButtonStyle = ThemeSendButtonStyle.primary,
    this.sendButtonShape = ThemeSendButtonShape.circle,
    this.userBubbleStyle = ThemeUserBubbleStyle.soft,
    this.assistantStyle = ThemeAssistantStyle.plain,
    this.useReadingFontForReply = false,
    this.suggestionCardStyle = ThemeSuggestionCardStyle.outlined,
    this.codeBlockStyle = ThemeCodeBlockStyle.well,
    this.codeHeaderStyle = ThemeCodeHeaderStyle.bar,
    this.turnDivider = ThemeTurnDivider.none,
    this.headingStyle = ThemeHeadingStyle.plain,
    this.bulletStyle = ThemeBulletStyle.dot,
    this.headerTitleFont = ThemeHeaderTitleFont.ui,
    this.sendGlyph,
    this.dividerWidth = 0.5,
    this.showAvatars = false,
    this.cardBorder = true,
    this.assistantBubbleStyle,
    this.codeStyle,
    this.composerHint,
  });

  final ThemeHeaderStyle headerStyle;
  final ThemeComposerStyle composerStyle;
  final ThemeSendButtonStyle sendButtonStyle;
  final ThemeSendButtonShape sendButtonShape;
  final ThemeUserBubbleStyle userBubbleStyle;
  final ThemeAssistantStyle assistantStyle;
  final bool useReadingFontForReply;
  final ThemeSuggestionCardStyle suggestionCardStyle;
  final ThemeCodeBlockStyle codeBlockStyle;
  final ThemeCodeHeaderStyle codeHeaderStyle;
  final ThemeTurnDivider turnDivider;
  final ThemeHeadingStyle headingStyle;
  final ThemeBulletStyle bulletStyle;
  final ThemeHeaderTitleFont headerTitleFont;
  final String? sendGlyph;
  final double dividerWidth;
  final bool showAvatars;
  final bool cardBorder;
  final Object? assistantBubbleStyle;
  final Object? codeStyle;
  final ThemeLocalizedText? composerHint;
}

@immutable
class DshThemeStyle extends ThemeExtension<DshThemeStyle> {
  const DshThemeStyle({
    this.loadedFonts = const {},
    this.assistantBubble,
    this.onAssistantBubble,
    this.link,
    this.heading,
    this.rule,
    this.userBubbleBorder,
    this.assistantBorder,
    this.composerFill,
    this.composerBorder,
    this.sendButton,
    this.onSendButton,
    this.inlineCodeBg,
    this.inlineCodeFg,
    this.syntax,
  });

  final Object? pack = null;
  final Map<String, String> loadedFonts;
  final Color? assistantBubble;
  final Color? onAssistantBubble;
  final Color? link;
  final Color? heading;
  final Color? rule;
  final Color? userBubbleBorder;
  final Color? assistantBorder;
  final Color? composerFill;
  final Color? composerBorder;
  final Color? sendButton;
  final Color? onSendButton;
  final Color? inlineCodeBg;
  final Color? inlineCodeFg;
  final ThemeSyntaxColors? syntax;

  static DshThemeStyle of(BuildContext context) =>
      Theme.of(context).extension<DshThemeStyle>() ?? const DshThemeStyle();

  String? get packId => null;
  String? get folderPath => null;
  int get assetRevision => 0;
  String? localized(Object? text) => null;
  File? assetFile(String? name) => null;
  Key assetKey(String name) => ValueKey(name);

  double get cornerScale => 1.0;
  double get borderWidth => 0.5;
  double scaleRadius(double base) => base;
  BorderRadius scaledBorderRadius(double base) => BorderRadius.all(Radius.circular(base));
  double get bubbleRadius => AppShape.lg;
  double get cardRadius => AppShape.md;
  double get codeRadius => AppShape.md;
  double get composerRadius => AppShape.xl;

  OutlinedBorder shapeFor(BorderRadius radius, [BorderSide side = BorderSide.none]) =>
      RoundedRectangleBorder(borderRadius: radius, side: side);

  Widget clipFor(double radius, Widget child) =>
      ClipRRect(borderRadius: BorderRadius.all(Radius.circular(radius)), child: child);

  ShapeBorder cardShape([Color? borderColor, double? width]) => RoundedRectangleBorder(
    borderRadius: const BorderRadius.all(Radius.circular(AppShape.md)),
    side: borderColor == null ? BorderSide.none : BorderSide(color: borderColor, width: width ?? 0.5),
  );

  BorderRadius get bubbleBorderRadius => const BorderRadius.all(Radius.circular(AppShape.lg));

  ShapeBorder bubbleShape([Color? borderColor, double? width]) => RoundedRectangleBorder(
    borderRadius: bubbleBorderRadius,
    side: borderColor == null || (width ?? 0) <= 0 ? BorderSide.none : BorderSide(color: borderColor, width: width!),
  );

  GlassStyle? headerGlass(ColorScheme colors) => null;
  OutlinedBorder? get keyShape => null;

  TextStyle applyFontRole(TextStyle base, String role) {
    if (role == 'mono' || role == 'JetBrainsMono' || role == 'monospace') {
      return base.copyWith(
        fontFamily: AppType.monoFamily,
        fontFeatures: AppType.monoFeatures,
        fontFamilyFallback: AppType.monoFallback,
      );
    }
    return base;
  }

  TextStyle readingTextStyle(TextStyle base) => base;
  TextStyle headingTextStyle(TextStyle base) => base;
  TextStyle headerTitleTextStyle(TextStyle base) => base;
  TextStyle codeTextStyle(TextStyle input, {bool scale = true}) => input;

  ThemeShapeSpec get shapes => const ThemeShapeSpec();
  ThemeTypographySpec get typography => const ThemeTypographySpec();
  ThemeEmptyStateSpec get emptyState => const ThemeEmptyStateSpec();
  ThemeComponentSpec get components => const ThemeComponentSpec();
  _DefaultSurfaces get surfaces => const _DefaultSurfaces();

  @override
  DshThemeStyle copyWith({
    Map<String, String>? loadedFonts,
    Color? assistantBubble,
    Color? onAssistantBubble,
    Color? link,
    Color? heading,
    Color? rule,
    Color? userBubbleBorder,
    Color? assistantBorder,
    Color? composerFill,
    Color? composerBorder,
    Color? sendButton,
    Color? onSendButton,
    Color? inlineCodeBg,
    Color? inlineCodeFg,
    ThemeSyntaxColors? syntax,
  }) => DshThemeStyle(
    loadedFonts: loadedFonts ?? this.loadedFonts,
    assistantBubble: assistantBubble ?? this.assistantBubble,
    onAssistantBubble: onAssistantBubble ?? this.onAssistantBubble,
    link: link ?? this.link,
    heading: heading ?? this.heading,
    rule: rule ?? this.rule,
    userBubbleBorder: userBubbleBorder ?? this.userBubbleBorder,
    assistantBorder: assistantBorder ?? this.assistantBorder,
    composerFill: composerFill ?? this.composerFill,
    composerBorder: composerBorder ?? this.composerBorder,
    sendButton: sendButton ?? this.sendButton,
    onSendButton: onSendButton ?? this.onSendButton,
    inlineCodeBg: inlineCodeBg ?? this.inlineCodeBg,
    inlineCodeFg: inlineCodeFg ?? this.inlineCodeFg,
    syntax: syntax ?? this.syntax,
  );

  @override
  DshThemeStyle lerp(DshThemeStyle? other, double t) => t < 0.5 ? this : (other ?? this);
}

class _DefaultSurfaces {
  const _DefaultSurfaces();
  String? get backdropImage => null;
  double get backdropOpacity => 0;
  double get backdropBlur => 0;
}

Widget? themeRoleTag(BuildContext context, DshThemeStyle style, {required bool user}) => null;

const ShapeBorder _unusedSquircleRef = SquircleBorder();
void _ignoreUnused() => _unusedSquircleRef;
