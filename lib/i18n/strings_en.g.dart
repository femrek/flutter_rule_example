///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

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
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$en app = Translations$app$en._(_root);
	late final Translations$home$en home = Translations$home$en._(_root);
	late final Translations$login$en login = Translations$login$en._(_root);
	late final Translations$errors$en errors = Translations$errors$en._(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Flutter Rule Example'
	String get title => 'Flutter Rule Example';
}

// Path: home
class Translations$home$en {
	Translations$home$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get title => 'Home';

	/// en: 'Welcome Home'
	String get placeholderTitle => 'Welcome Home';

	/// en: 'Your Clean Architecture boilerplate is ready.'
	String get placeholderSubtitle => 'Your Clean Architecture boilerplate is ready.';
}

// Path: login
class Translations$login$en {
	Translations$login$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sign In'
	String get title => 'Sign In';

	/// en: 'Email'
	String get emailLabel => 'Email';

	/// en: 'Password'
	String get passwordLabel => 'Password';

	/// en: 'Sign In'
	String get submitButton => 'Sign In';
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Network error. Please check your connection and try again.'
	String get network => 'Network error. Please check your connection and try again.';

	/// en: 'Server error ($statusCode). Please try again later.'
	String api({required Object statusCode}) => 'Server error (${statusCode}). Please try again later.';

	/// en: 'Please check your input and try again.'
	String get validation => 'Please check your input and try again.';

	/// en: 'Your session has expired. Please sign in again.'
	String get authRevoked => 'Your session has expired. Please sign in again.';

	/// en: 'Something went wrong. Please try again.'
	String get unknown => 'Something went wrong. Please try again.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.title' => 'Flutter Rule Example',
			'home.title' => 'Home',
			'home.placeholderTitle' => 'Welcome Home',
			'home.placeholderSubtitle' => 'Your Clean Architecture boilerplate is ready.',
			'login.title' => 'Sign In',
			'login.emailLabel' => 'Email',
			'login.passwordLabel' => 'Password',
			'login.submitButton' => 'Sign In',
			'errors.network' => 'Network error. Please check your connection and try again.',
			'errors.api' => ({required Object statusCode}) => 'Server error (${statusCode}). Please try again later.',
			'errors.validation' => 'Please check your input and try again.',
			'errors.authRevoked' => 'Your session has expired. Please sign in again.',
			'errors.unknown' => 'Something went wrong. Please try again.',
			_ => null,
		};
	}
}
