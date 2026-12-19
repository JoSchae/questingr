// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads one SRD category (races, classes, spells, …) through the
/// storage-agnostic [ContentRepository].

@ProviderFor(srdEntries)
final srdEntriesProvider = SrdEntriesFamily._();

/// Loads one SRD category (races, classes, spells, …) through the
/// storage-agnostic [ContentRepository].

final class SrdEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SrdEntry>>,
          List<SrdEntry>,
          FutureOr<List<SrdEntry>>
        >
    with $FutureModifier<List<SrdEntry>>, $FutureProvider<List<SrdEntry>> {
  /// Loads one SRD category (races, classes, spells, …) through the
  /// storage-agnostic [ContentRepository].
  SrdEntriesProvider._({
    required SrdEntriesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'srdEntriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$srdEntriesHash();

  @override
  String toString() {
    return r'srdEntriesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<SrdEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SrdEntry>> create(Ref ref) {
    final argument = this.argument as String;
    return srdEntries(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SrdEntriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$srdEntriesHash() => r'ba6e3aba8f064b90ed5a3d9cc65cb85fe1e39f7b';

/// Loads one SRD category (races, classes, spells, …) through the
/// storage-agnostic [ContentRepository].

final class SrdEntriesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<SrdEntry>>, String> {
  SrdEntriesFamily._()
    : super(
        retry: null,
        name: r'srdEntriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Loads one SRD category (races, classes, spells, …) through the
  /// storage-agnostic [ContentRepository].

  SrdEntriesProvider call(String category) =>
      SrdEntriesProvider._(argument: category, from: this);

  @override
  String toString() => r'srdEntriesProvider';
}
