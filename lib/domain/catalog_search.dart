import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';

/// Unified result entry returned by [CatalogSearch.search] covering both concrete
/// [ServiceItemSpec] SKUs and uncovered [SubCategorySpec] offerings.
class SearchCatalogHit {
  final ServiceCategorySpec category;
  final SubCategorySpec subCategory;
  final ServiceItemSpec? service;
  final String title;
  final String subtitle;
  final int price;
  final String imageAsset;
  final int score;

  const SearchCatalogHit({
    required this.category,
    required this.subCategory,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageAsset,
    required this.score,
    this.service,
  });
}

/// Pure Dart token & intent-synonym search across all 4 core trades, SKUs,
/// bullets, and sub-categories.
class CatalogSearch {
  static const Map<String, List<String>> _synonyms = {
    'repair': ['repair', 'fix', 'swap', 'replace', 'replacement', 'service', 'patch'],
    'fix': ['fix', 'repair', 'swap', 'replace', 'unblock', 'seal', 'arrest'],
    'grouting': ['grouting', 'grout', 'seal', 'epoxy'],
    'grout': ['grout', 'grouting', 'seal', 'epoxy'],
    'leak': ['leak', 'leakage', 'leaking', 'seepage', 'drip'],
    'leakage': ['leakage', 'leak', 'leaking', 'seepage'],
    'leaking': ['leaking', 'leak', 'leakage', 'drip', 'seepage'],
    'pipe': ['pipe', 'piping', 'cpvc', 'upvc', 'elbow', 'joint', 'drain'],
    'tile': ['tile', 'tiles', 'marble', 'epoxy'],
    'tiles': ['tiles', 'tile', 'marble'],
    'tap': ['tap', 'faucet', 'mixer', 'spindle', 'valve'],
    'wiring': ['wiring', 'rewiring', 'wire', 'switchboard'],
    'wire': ['wire', 'wiring', 'rewiring'],
    'lock': ['lock', 'locks', 'mortise', 'latch', 'handle', 'aldrop'],
    'hinge': ['hinge', 'hinges', 'channel', 'cupboard', 'cabinet'],
    'hinges': ['hinges', 'hinge', 'channel', 'cupboard'],
    'plaster': ['plaster', 'plastering', 'crack', 'mortar', 'patch'],
    'brick': ['brick', 'brickwork', 'chaukhat', 'mason', 'masonry'],
    'brickwork': ['brickwork', 'brick', 'chaukhat', 'masonry'],
    'check': ['check', 'inspection', 'diagnosis', 'visit', 'test'],
    'inspection': ['inspection', 'visit', 'diagnosis', 'survey', 'check'],
    'seal': ['seal', 'sealing', 'waterproof', 'waterproofing', 'grout', 'silicone'],
    'waterproof': ['waterproof', 'waterproofing', 'seepage', 'seal'],
    'waterproofing': ['waterproofing', 'waterproof', 'seepage', 'seal'],
    'commode': ['commode', 'toilet', 'flush', 'cistern', 'jet'],
    'toilet': ['toilet', 'commode', 'flush', 'cistern', 'jet', 'spray'],
    'flush': ['flush', 'cistern', 'commode', 'toilet'],
    'jet': ['jet', 'spray', 'faucet', 'toilet'],
    'geyser': ['geyser', 'heater', 'inlet', 'tripping', 'point', 'power'],
    'tripping': ['tripping', 'trip', 'mcb', 'geyser', 'short', 'circuit'],
    'washing': ['washing', 'washer', 'inlet', 'outlet', 'machine'],
    'jammed': ['jammed', 'stuck', 'alignment', 'planing', 'door', 'sliding', 'track'],
    'door': ['door', 'doors', 'lock', 'hinge', 'jammed', 'planing', 'stopper'],
    'tv': ['tv', 'drill', 'mount', 'wall', 'mirror', 'bracket'],
    'drill': ['drill', 'drilling', 'mount', 'hang', 'tv', 'mirror', 'rod'],
    'window': ['window', 'sliding', 'track', 'roller', 'mesh', 'mosquito'],
    'mosquito': ['mosquito', 'mesh', 'sliding', 'window'],
    'hollow': ['hollow', 'popped', 'loose', 'tile', 'tiles'],
    'popped': ['popped', 'hollow', 'tile', 'tiles'],
    'washbasin': ['washbasin', 'basin', 'sink', 'siphon', 'silicone', 'mount'],
    'sink': ['sink', 'washbasin', 'basin', 'mixer', 'trap', 'silicone'],
    'chandelier': ['chandelier', 'light', 'lights', 'led', 'tube', 'sconce'],
    'exhaust': ['exhaust', 'fan', 'geyser', 'power'],
  };

  static List<String> _tokenize(String text) => text
      .toLowerCase()
      .split(RegExp(r'[^a-z0-9]+'))
      .where((t) => t.isNotEmpty)
      .toList();

  static bool _matchesToken(String haystack, Set<String> words, String token) {
    final candidates = [token, ...?_synonyms[token]];
    for (final cand in candidates) {
      if (words.any((w) => w.startsWith(cand))) return true;
      if (cand.length >= 3 && haystack.contains(cand)) return true;
    }
    return false;
  }

  static int _scoreMatch(
    String titleField,
    String metaField,
    List<String> tokens,
    String normalizedPhrase, {
    required bool isMainSku,
  }) {
    final combined = '$titleField $metaField';
    final words = _tokenize(combined).toSet();
    for (final t in tokens) {
      if (!_matchesToken(combined, words, t)) return 0;
    }

    int score = isMainSku ? 10 : 2;
    if (titleField.contains(normalizedPhrase)) score += 24;
    final titleWords = _tokenize(titleField).toSet();
    for (final t in tokens) {
      if (titleWords.any((w) => w.startsWith(t)) || (t.length >= 3 && titleField.contains(t))) {
        score += 12;
      } else if (_matchesToken(titleField, titleWords, t)) {
        score += 7;
      } else {
        score += 4;
      }
    }
    return score;
  }

  static int _inferSubCategoryPrice(ServiceCategorySpec cat, SubCategorySpec sub) {
    final subWords = _tokenize(sub.title).where((w) => w.length >= 3).toSet();
    RateCardLine? bestLine;
    int bestOverlap = 0;
    for (final line in cat.rateCardLines) {
      final lineWords = _tokenize(line.itemName).toSet();
      final overlap = subWords.intersection(lineWords).length;
      if (overlap > bestOverlap) {
        bestOverlap = overlap;
        bestLine = line;
      }
    }
    if (bestLine != null) {
      final digits = bestLine.rateLabel.replaceAll(RegExp(r'[^0-9]'), '');
      final parsed = int.tryParse(digits);
      if (parsed != null && parsed > 0) return parsed;
    }
    return sub.id.endsWith('_consult') ? 99 : 299;
  }

  static List<SearchCatalogHit> search(String rawQuery) {
    final normalizedPhrase = _tokenize(rawQuery).join(' ');
    final tokens = _tokenize(rawQuery);
    if (tokens.isEmpty) return const [];

    final catById = {for (final c in kAllCategories) c.id: c};
    final hits = <SearchCatalogHit>[];
    final coveredSubIds = <String>{};

    for (final srv in kAllServices) {
      final cat = catById[srv.categoryId] ?? kAllCategories.first;
      final sub = cat.subCategories.firstWhere(
        (s) => s.id == srv.subCategoryId,
        orElse: () => cat.subCategories.first,
      );
      final titleField = srv.title.toLowerCase();
      final metaField =
          '${cat.title} ${sub.title} ${srv.categoryId} ${srv.description} ${srv.bullets.join(' ')}'.toLowerCase();
      final score = _scoreMatch(titleField, metaField, tokens, normalizedPhrase, isMainSku: !srv.isAddon);
      if (score > 0) {
        coveredSubIds.add(sub.id);
        hits.add(
          SearchCatalogHit(
            category: cat,
            subCategory: sub,
            service: srv,
            title: srv.title,
            subtitle: srv.description,
            price: srv.price,
            imageAsset: srv.imageAsset,
            score: score,
          ),
        );
      }
    }

    for (final cat in kAllCategories) {
      for (final sub in cat.subCategories) {
        if (coveredSubIds.contains(sub.id)) continue;
        final titleField = sub.title.toLowerCase();
        final metaField = '${cat.title} ${cat.tagline} ${cat.bannerSubtitle}'.toLowerCase();
        final score = _scoreMatch(titleField, metaField, tokens, normalizedPhrase, isMainSku: false);
        if (score > 0) {
          hits.add(
            SearchCatalogHit(
              category: cat,
              subCategory: sub,
              title: sub.title,
              subtitle: '${cat.title} · ${cat.tagline} · View fixed-rate options',
              price: _inferSubCategoryPrice(cat, sub),
              imageAsset: sub.imageAsset,
              score: score + 4,
            ),
          );
        }
      }
    }

    hits.sort((a, b) {
      final byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      return a.price.compareTo(b.price);
    });
    return hits;
  }
}
