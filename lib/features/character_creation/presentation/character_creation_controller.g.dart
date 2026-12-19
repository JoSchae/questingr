// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_creation_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the in-progress character draft across the creation steps.

@ProviderFor(CreationDraft)
final creationDraftProvider = CreationDraftProvider._();

/// Holds the in-progress character draft across the creation steps.
final class CreationDraftProvider
    extends $NotifierProvider<CreationDraft, CreationState> {
  /// Holds the in-progress character draft across the creation steps.
  CreationDraftProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'creationDraftProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$creationDraftHash();

  @$internal
  @override
  CreationDraft create() => CreationDraft();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreationState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreationState>(value),
    );
  }
}

String _$creationDraftHash() => r'6db5c75eada17d75828b6e3cc9a358906d7952ac';

/// Holds the in-progress character draft across the creation steps.

abstract class _$CreationDraft extends $Notifier<CreationState> {
  CreationState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CreationState, CreationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CreationState, CreationState>,
              CreationState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
