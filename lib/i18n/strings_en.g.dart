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
	late final Translations$app$en app = Translations$app$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$login$en login = Translations$login$en.internal(_root);
	late final Translations$pagination$en pagination = Translations$pagination$en.internal(_root);
	late final Translations$posts$en posts = Translations$posts$en.internal(_root);
	late final Translations$comments$en comments = Translations$comments$en.internal(_root);
	late final Translations$albums$en albums = Translations$albums$en.internal(_root);
	late final Translations$photos$en photos = Translations$photos$en.internal(_root);
	late final Translations$todos$en todos = Translations$todos$en.internal(_root);
	late final Translations$users$en users = Translations$users$en.internal(_root);
	late final Translations$errors$en errors = Translations$errors$en.internal(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Flutter Rule Example'
	String get title => 'Flutter Rule Example';
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get title => 'Home';

	/// en: 'Welcome Home'
	String get placeholderTitle => 'Welcome Home';

	/// en: 'Explore JSONPlaceholder resources below.'
	String get placeholderSubtitle => 'Explore JSONPlaceholder resources below.';

	late final Translations$home$resources$en resources = Translations$home$resources$en.internal(_root);
}

// Path: login
class Translations$login$en {
	Translations$login$en.internal(this._root);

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

// Path: pagination
class Translations$pagination$en {
	Translations$pagination$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'No items found.'
	String get emptyList => 'No items found.';

	/// en: 'Could not load more items.'
	String get loadMoreError => 'Could not load more items.';

	/// en: 'You've reached the end.'
	String get endOfList => 'You\'ve reached the end.';
}

// Path: posts
class Translations$posts$en {
	Translations$posts$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Posts'
	String get title => 'Posts';

	/// en: 'Post #$id · User #$userId'
	String meta({required Object id, required Object userId}) => 'Post #${id} · User #${userId}';
}

// Path: comments
class Translations$comments$en {
	Translations$comments$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Comments'
	String get title => 'Comments';

	/// en: 'Post #$postId · $email'
	String meta({required Object postId, required Object email}) => 'Post #${postId} · ${email}';
}

// Path: albums
class Translations$albums$en {
	Translations$albums$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Albums'
	String get title => 'Albums';

	/// en: 'Album #$id · User #$userId'
	String meta({required Object id, required Object userId}) => 'Album #${id} · User #${userId}';

	/// en: 'Album'
	String get iconSemanticLabel => 'Album';
}

// Path: photos
class Translations$photos$en {
	Translations$photos$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Photos'
	String get title => 'Photos';

	/// en: 'Photo #$id · Album #$albumId'
	String meta({required Object id, required Object albumId}) => 'Photo #${id} · Album #${albumId}';

	/// en: 'Photo thumbnail for $title'
	String thumbnailSemanticLabel({required Object title}) => 'Photo thumbnail for ${title}';

	/// en: 'Image unavailable'
	String get brokenImageSemanticLabel => 'Image unavailable';
}

// Path: todos
class Translations$todos$en {
	Translations$todos$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Todos'
	String get title => 'Todos';

	/// en: 'Todo #$id · User #$userId'
	String meta({required Object id, required Object userId}) => 'Todo #${id} · User #${userId}';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Pending'
	String get pending => 'Pending';
}

// Path: users
class Translations$users$en {
	Translations$users$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Users'
	String get title => 'Users';

	/// en: '@$username'
	String username({required Object username}) => '@${username}';

	/// en: '$email · $city · $company'
	String details({required Object email, required Object city, required Object company}) => '${email} · ${city} · ${company}';
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en.internal(this._root);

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

// Path: home.resources
class Translations$home$resources$en {
	Translations$home$resources$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Posts'
	String get posts => 'Posts';

	/// en: '/posts'
	String get postsSubtitle => '/posts';

	/// en: 'Comments'
	String get comments => 'Comments';

	/// en: '/comments'
	String get commentsSubtitle => '/comments';

	/// en: 'Albums'
	String get albums => 'Albums';

	/// en: '/albums'
	String get albumsSubtitle => '/albums';

	/// en: 'Photos'
	String get photos => 'Photos';

	/// en: '/photos'
	String get photosSubtitle => '/photos';

	/// en: 'Todos'
	String get todos => 'Todos';

	/// en: '/todos'
	String get todosSubtitle => '/todos';

	/// en: 'Users'
	String get users => 'Users';

	/// en: '/users'
	String get usersSubtitle => '/users';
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
			'home.placeholderSubtitle' => 'Explore JSONPlaceholder resources below.',
			'home.resources.posts' => 'Posts',
			'home.resources.postsSubtitle' => '/posts',
			'home.resources.comments' => 'Comments',
			'home.resources.commentsSubtitle' => '/comments',
			'home.resources.albums' => 'Albums',
			'home.resources.albumsSubtitle' => '/albums',
			'home.resources.photos' => 'Photos',
			'home.resources.photosSubtitle' => '/photos',
			'home.resources.todos' => 'Todos',
			'home.resources.todosSubtitle' => '/todos',
			'home.resources.users' => 'Users',
			'home.resources.usersSubtitle' => '/users',
			'login.title' => 'Sign In',
			'login.emailLabel' => 'Email',
			'login.passwordLabel' => 'Password',
			'login.submitButton' => 'Sign In',
			'pagination.retry' => 'Retry',
			'pagination.emptyList' => 'No items found.',
			'pagination.loadMoreError' => 'Could not load more items.',
			'pagination.endOfList' => 'You\'ve reached the end.',
			'posts.title' => 'Posts',
			'posts.meta' => ({required Object id, required Object userId}) => 'Post #${id} · User #${userId}',
			'comments.title' => 'Comments',
			'comments.meta' => ({required Object postId, required Object email}) => 'Post #${postId} · ${email}',
			'albums.title' => 'Albums',
			'albums.meta' => ({required Object id, required Object userId}) => 'Album #${id} · User #${userId}',
			'albums.iconSemanticLabel' => 'Album',
			'photos.title' => 'Photos',
			'photos.meta' => ({required Object id, required Object albumId}) => 'Photo #${id} · Album #${albumId}',
			'photos.thumbnailSemanticLabel' => ({required Object title}) => 'Photo thumbnail for ${title}',
			'photos.brokenImageSemanticLabel' => 'Image unavailable',
			'todos.title' => 'Todos',
			'todos.meta' => ({required Object id, required Object userId}) => 'Todo #${id} · User #${userId}',
			'todos.completed' => 'Completed',
			'todos.pending' => 'Pending',
			'users.title' => 'Users',
			'users.username' => ({required Object username}) => '@${username}',
			'users.details' => ({required Object email, required Object city, required Object company}) => '${email} · ${city} · ${company}',
			'errors.network' => 'Network error. Please check your connection and try again.',
			'errors.api' => ({required Object statusCode}) => 'Server error (${statusCode}). Please try again later.',
			'errors.validation' => 'Please check your input and try again.',
			'errors.authRevoked' => 'Your session has expired. Please sign in again.',
			'errors.unknown' => 'Something went wrong. Please try again.',
			_ => null,
		};
	}
}
