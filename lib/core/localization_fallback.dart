import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Envolve um delegate do Flutter (Material, Cupertino, Widgets) e, para
/// idiomas que ele não conhece (ex.: javanês), carrega o inglês no lugar
/// em vez de deixar o app sem MaterialLocalizations.
class FallbackLocalizationsDelegate<T> extends LocalizationsDelegate<T> {
  const FallbackLocalizationsDelegate(this.inner, {this.fallback = const Locale('en')});

  final LocalizationsDelegate<T> inner;
  final Locale fallback;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<T> load(Locale locale) =>
      inner.load(inner.isSupported(locale) ? locale : fallback);

  @override
  bool shouldReload(covariant FallbackLocalizationsDelegate<T> old) =>
      inner != old.inner;

  @override
  Type get type => inner.type;

  @override
  String toString() => 'Fallback(${describeIdentity(inner)})';
}
