import 'package:material_ui/material_ui.dart';

/// Colour pair for a status badge.
@immutable
class BadgeColors {
  const BadgeColors({required this.background, required this.text});

  final Color background;
  final Color text;

  static BadgeColors lerp(BadgeColors a, BadgeColors b, double t) =>
      BadgeColors(
        background: Color.lerp(a.background, b.background, t)!,
        text: Color.lerp(a.text, b.text, t)!,
      );
}

/// App colours for both modes. Values follow the home screen frames
/// (40:4917 light, 59:29229 dark).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.page,
    required this.card,
    required this.iconTile,
    required this.brand,
    required this.onBrand,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.icon,
    required this.divider,
    required this.searchBorder,
    required this.fieldBorder,
    required this.hero,
    required this.heroGreeting,
    required this.heroAction,
    required this.onHeroAction,
    required this.onHeroActionMuted,
    required this.accentTile,
    required this.onAccentTile,
    required this.rateDot,
    required this.unread,
    required this.navBorder,
    required this.success,
    required this.warning,
    required this.danger,
    required this.neutral,
    required this.border,
    required this.textMuted,
    required this.selected,
    required this.onSelected,
    required this.summary,
    required this.summaryIcon,
    required this.summaryTile,
    required this.softTile,
    required this.addedBorder,
    required this.summaryDivider,
    required this.summaryValue,
    required this.onSummary,
    required this.brandSoft,
    required this.sheetHandle,
    required this.chartBar,
    required this.positive,
    required this.caution,
    required this.critical,
  });

  final Color page;
  final Color card;
  final Color iconTile;
  final Color brand;
  final Color onBrand;
  final Color textPrimary;

  /// Supporting text inside cards.
  final Color textSecondary;

  /// Search hint and invoice details.
  final Color textHint;
  final Color icon;
  final Color divider;
  final Color searchBorder;

  /// Fields drawn with a visible outline.
  final Color fieldBorder;
  final Color hero;
  final Color heroGreeting;
  final Color heroAction;
  final Color onHeroAction;
  final Color onHeroActionMuted;
  final Color accentTile;
  final Color onAccentTile;
  final Color rateDot;
  final Color unread;
  final Color navBorder;
  final BadgeColors success;
  final BadgeColors warning;
  final BadgeColors danger;

  /// Neutral fills: icon tiles, notes, tab tracks.
  final Color neutral;
  final Color border;

  /// Supporting text on forms and lists.
  final Color textMuted;

  /// Chosen option in a group.
  final Color selected;
  final Color onSelected;

  /// Large summary cards.
  final Color summary;
  final Color summaryIcon;

  /// Icon tile on a yellow card.
  final Color summaryTile;

  /// Pale yellow icon tile on a white card.
  final Color softTile;

  /// Outline of a product already in the invoice.
  final Color addedBorder;
  final Color summaryDivider;
  final Color summaryValue;
  final Color onSummary;
  final Color brandSoft;
  final Color sheetHandle;
  final Color chartBar;

  /// Note, summary and action tones.
  final BadgeColors positive;
  final BadgeColors caution;
  final BadgeColors critical;

  static const light = AppColors(
    page: Color(0xFFF7F6F2),
    card: Color(0xFFFFFFFF),
    iconTile: Color(0xFFE8E3D8),
    brand: Color(0xFFFCD24F),
    onBrand: Color(0xFF292C30),
    textPrimary: Color(0xFF292C30),
    textSecondary: Color(0xFF292C30),
    textHint: Color(0xFF858580),
    icon: Color(0xFF292C30),
    divider: Color(0xFFEAE8E2),
    searchBorder: Color(0x00FFFFFF),
    fieldBorder: Color(0xFFE8E3D8),
    hero: Color(0xFFFCD24F),
    heroGreeting: Color(0xFF292C30),
    heroAction: Color(0xFFFFFFFF),
    onHeroAction: Color(0xFF292C30),
    onHeroActionMuted: Color(0xFF292C30),
    accentTile: Color(0xFFFCD24F),
    onAccentTile: Color(0xFF292C30),
    rateDot: Color(0xFFD9B65D),
    unread: Color(0xFFFF0004),
    navBorder: Color(0xFFFFFFFF),
    success: BadgeColors(
      background: Color(0xFFE5EFE5),
      text: Color(0xFF39734D),
    ),
    warning: BadgeColors(
      background: Color(0xFFFBF1CF),
      text: Color(0xFF93701C),
    ),
    danger: BadgeColors(background: Color(0xFFF8E7E5), text: Color(0xFFA94D49)),
    neutral: Color(0xFFE8E3D8),
    border: Color(0xFFE8E3D8),
    textMuted: Color(0xFF77766F),
    selected: Color(0xFFFCD24F),
    onSelected: Color(0xFF292C30),
    summary: Color(0xFFFCD24F),
    summaryIcon: Color(0xFFE8E3D8),
    summaryTile: Color(0xFFFFFFFF),
    softTile: Color(0xFFFDF1CC),
    addedBorder: Color(0xFFE4CB87),
    summaryDivider: Color(0xFF292C30),
    summaryValue: Color(0xFF292C30),
    onSummary: Color(0xFF292C30),
    brandSoft: Color(0xFFFCECC0),
    sheetHandle: Color(0xFFC5C1B5),
    chartBar: Color(0xFFE8D6A0),
    positive: BadgeColors(
      background: Color(0xFFE3F2EA),
      text: Color(0xFF1F6B43),
    ),
    caution: BadgeColors(
      background: Color(0xFFF7EFE0),
      text: Color(0xFF8C5A12),
    ),
    critical: BadgeColors(
      background: Color(0xFFF9E6E6),
      text: Color(0xFF9E2A2B),
    ),
  );

  static const dark = AppColors(
    page: Color(0xFF111111),
    card: Color(0xFF1D1D1D),
    iconTile: Color(0xFF262626),
    brand: Color(0xFFFCD24F),
    onBrand: Color(0xFF171717),
    textPrimary: Color(0xFFF5F5F5),
    textSecondary: Color(0xFFB8B8B8),
    textHint: Color(0xFFB8B8B8),
    icon: Color(0xFFEDEDED),
    divider: Color(0xFF303030),
    searchBorder: Color(0xFF707070),
    fieldBorder: Color(0xFF707070),
    hero: Color(0xFF1D1D1D),
    heroGreeting: Color(0xFFB8B8B8),
    heroAction: Color(0xFFFCD24F),
    onHeroAction: Color(0xFF171717),
    onHeroActionMuted: Color(0xFF44370F),
    accentTile: Color(0xFF262626),
    onAccentTile: Color(0xFFFCD24F),
    rateDot: Color(0xFF2C2616),
    unread: Color(0xFFFF0004),
    navBorder: Color(0xFF303030),
    success: BadgeColors(
      background: Color(0xFF192D21),
      text: Color(0xFFA0DBB5),
    ),
    warning: BadgeColors(
      background: Color(0xFF30281A),
      text: Color(0xFFF2D28B),
    ),
    danger: BadgeColors(background: Color(0xFF352323), text: Color(0xFFF5B0AE)),
    neutral: Color(0xFF262626),
    border: Color(0xFF303030),
    textMuted: Color(0xFFB8B8B8),
    selected: Color(0xFF2C2616),
    onSelected: Color(0xFFFCD24F),
    summary: Color(0xFF1D1D1D),
    summaryIcon: Color(0xFF262626),
    summaryTile: Color(0xFF262626),
    softTile: Color(0xFF262626),
    addedBorder: Color(0xFF5C5030),
    summaryDivider: Color(0xFF303030),
    summaryValue: Color(0xFFFCD24F),
    onSummary: Color(0xFFF5F5F5),
    brandSoft: Color(0xFF2C2616),
    sheetHandle: Color(0xFF707070),
    chartBar: Color(0xFF5C5030),
    positive: BadgeColors(
      background: Color(0xFF192D21),
      text: Color(0xFFA0DBB5),
    ),
    caution: BadgeColors(
      background: Color(0xFF30281A),
      text: Color(0xFFF2D28B),
    ),
    critical: BadgeColors(
      background: Color(0xFF352323),
      text: Color(0xFFF5B0AE),
    ),
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      page: mix(page, other.page),
      card: mix(card, other.card),
      iconTile: mix(iconTile, other.iconTile),
      brand: mix(brand, other.brand),
      onBrand: mix(onBrand, other.onBrand),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      textHint: mix(textHint, other.textHint),
      icon: mix(icon, other.icon),
      divider: mix(divider, other.divider),
      searchBorder: mix(searchBorder, other.searchBorder),
      fieldBorder: mix(fieldBorder, other.fieldBorder),
      hero: mix(hero, other.hero),
      heroGreeting: mix(heroGreeting, other.heroGreeting),
      heroAction: mix(heroAction, other.heroAction),
      onHeroAction: mix(onHeroAction, other.onHeroAction),
      onHeroActionMuted: mix(onHeroActionMuted, other.onHeroActionMuted),
      accentTile: mix(accentTile, other.accentTile),
      onAccentTile: mix(onAccentTile, other.onAccentTile),
      rateDot: mix(rateDot, other.rateDot),
      unread: mix(unread, other.unread),
      navBorder: mix(navBorder, other.navBorder),
      success: BadgeColors.lerp(success, other.success, t),
      warning: BadgeColors.lerp(warning, other.warning, t),
      danger: BadgeColors.lerp(danger, other.danger, t),
      neutral: mix(neutral, other.neutral),
      border: mix(border, other.border),
      textMuted: mix(textMuted, other.textMuted),
      selected: mix(selected, other.selected),
      onSelected: mix(onSelected, other.onSelected),
      summary: mix(summary, other.summary),
      summaryIcon: mix(summaryIcon, other.summaryIcon),
      summaryTile: mix(summaryTile, other.summaryTile),
      softTile: mix(softTile, other.softTile),
      addedBorder: mix(addedBorder, other.addedBorder),
      summaryDivider: mix(summaryDivider, other.summaryDivider),
      summaryValue: mix(summaryValue, other.summaryValue),
      onSummary: mix(onSummary, other.onSummary),
      brandSoft: mix(brandSoft, other.brandSoft),
      sheetHandle: mix(sheetHandle, other.sheetHandle),
      chartBar: mix(chartBar, other.chartBar),
      positive: BadgeColors.lerp(positive, other.positive, t),
      caution: BadgeColors.lerp(caution, other.caution, t),
      critical: BadgeColors.lerp(critical, other.critical, t),
    );
  }
}

/// Meaning carried by a colour.
enum Tone { neutral, positive, caution, critical }

extension AppColorsTone on AppColors {
  BadgeColors tone(Tone tone) => switch (tone) {
    Tone.neutral => BadgeColors(background: neutral, text: textPrimary),
    Tone.positive => positive,
    Tone.caution => caution,
    Tone.critical => critical,
  };
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
