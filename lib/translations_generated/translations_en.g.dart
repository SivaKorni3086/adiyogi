///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'translations.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	/// [AppLocaleUtils.buildWithOverrides] is recommended for overriding.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final TranslationsBottomNavBarEn bottomNavBar = TranslationsBottomNavBarEn.internal(_root);
	late final TranslationsWallpaperTabEn wallpaperTab = TranslationsWallpaperTabEn.internal(_root);
	late final TranslationsCommonEn common = TranslationsCommonEn.internal(_root);
}

// Path: bottomNavBar
class TranslationsBottomNavBarEn {
	TranslationsBottomNavBarEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Darshan'
	String get darshan => TranslationOverrides.string(_root.$meta, 'bottomNavBar.darshan', {}) ?? 'Darshan';

	/// en: 'Wallpaper'
	String get wallpaper => TranslationOverrides.string(_root.$meta, 'bottomNavBar.wallpaper', {}) ?? 'Wallpaper';

	/// en: 'Songs'
	String get songs => TranslationOverrides.string(_root.$meta, 'bottomNavBar.songs', {}) ?? 'Songs';
}

// Path: wallpaperTab
class TranslationsWallpaperTabEn {
	TranslationsWallpaperTabEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Download'
	String get download => TranslationOverrides.string(_root.$meta, 'wallpaperTab.download', {}) ?? 'Download';

	/// en: 'Shiva Wallpapers'
	String get shivaWallpapers => TranslationOverrides.string(_root.$meta, 'wallpaperTab.shivaWallpapers', {}) ?? 'Shiva Wallpapers';
}

// Path: common
class TranslationsCommonEn {
	TranslationsCommonEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mo'
	String get mo => TranslationOverrides.string(_root.$meta, 'common.mo', {}) ?? 'Mo';

	/// en: 'Tu'
	String get tu => TranslationOverrides.string(_root.$meta, 'common.tu', {}) ?? 'Tu';

	/// en: 'We'
	String get we => TranslationOverrides.string(_root.$meta, 'common.we', {}) ?? 'We';

	/// en: 'Th'
	String get th => TranslationOverrides.string(_root.$meta, 'common.th', {}) ?? 'Th';

	/// en: 'Fr'
	String get fr => TranslationOverrides.string(_root.$meta, 'common.fr', {}) ?? 'Fr';

	/// en: 'Sa'
	String get sa => TranslationOverrides.string(_root.$meta, 'common.sa', {}) ?? 'Sa';

	/// en: 'Su'
	String get su => TranslationOverrides.string(_root.$meta, 'common.su', {}) ?? 'Su';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'bottomNavBar.darshan' => TranslationOverrides.string(_root.$meta, 'bottomNavBar.darshan', {}) ?? 'Darshan',
			'bottomNavBar.wallpaper' => TranslationOverrides.string(_root.$meta, 'bottomNavBar.wallpaper', {}) ?? 'Wallpaper',
			'bottomNavBar.songs' => TranslationOverrides.string(_root.$meta, 'bottomNavBar.songs', {}) ?? 'Songs',
			'wallpaperTab.download' => TranslationOverrides.string(_root.$meta, 'wallpaperTab.download', {}) ?? 'Download',
			'wallpaperTab.shivaWallpapers' => TranslationOverrides.string(_root.$meta, 'wallpaperTab.shivaWallpapers', {}) ?? 'Shiva Wallpapers',
			'common.mo' => TranslationOverrides.string(_root.$meta, 'common.mo', {}) ?? 'Mo',
			'common.tu' => TranslationOverrides.string(_root.$meta, 'common.tu', {}) ?? 'Tu',
			'common.we' => TranslationOverrides.string(_root.$meta, 'common.we', {}) ?? 'We',
			'common.th' => TranslationOverrides.string(_root.$meta, 'common.th', {}) ?? 'Th',
			'common.fr' => TranslationOverrides.string(_root.$meta, 'common.fr', {}) ?? 'Fr',
			'common.sa' => TranslationOverrides.string(_root.$meta, 'common.sa', {}) ?? 'Sa',
			'common.su' => TranslationOverrides.string(_root.$meta, 'common.su', {}) ?? 'Su',
			_ => null,
		};
	}
}
