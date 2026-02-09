/// Defines every navigable route in the app.
///
/// Each entry carries its [path] and whether it [canNavigateFromDeeplink].
/// Feature modules reference these to build their `GoRoute` lists so there
/// is a single source-of-truth for path strings.
enum AppRoutePath {
  // ── Home tab & related screens ────────────────────────────────────
  home('/', canNavigateFromDeeplink: true),

  // ── wallpaper tab & related screens ─────────────────────────────────
  wallpaper('/wallpaper', canNavigateFromDeeplink: true),

  // ── Profile tab & related screens ─────────────────────────────────
  songs('/songs', canNavigateFromDeeplink: true),

  // ── Full-screen routes (no bottom nav) ────────────────────────────
  // Add new routes here as the app grows. Example:
  // detailScreen('/detail', canNavigateFromDeeplink: true),

  /// Fallback for analytics / edge-case tracking.
  unknown('/unknown');

  final String path;

  /// Whether this route can be navigated to from a deep link.
  final bool canNavigateFromDeeplink;

  const AppRoutePath(
    this.path, {
    this.canNavigateFromDeeplink = false,
  });

  /// Resolves an [AppRoutePath] from a raw path string.
  ///
  /// Normalises paths that lack a leading `/`.
  /// Returns `null` when no match is found.
  static AppRoutePath? fromPath(String path) {
    final normalized = path.startsWith('/') ? path : '/$path';
    if (path.trim() == '/') return home;

    for (final route in AppRoutePath.values) {
      if (route.path.toLowerCase() == normalized.toLowerCase()) {
        return route;
      }
    }
    return null;
  }

  /// Returns only routes that are reachable via deep links.
  static List<AppRoutePath> get deeplinkableRoutes =>
      values.where((r) => r.canNavigateFromDeeplink).toList();
}
