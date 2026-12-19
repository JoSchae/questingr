// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_sheet_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CharacterSheetController)
final characterSheetControllerProvider = CharacterSheetControllerFamily._();

final class CharacterSheetControllerProvider
    extends $AsyncNotifierProvider<CharacterSheetController, Character> {
  CharacterSheetControllerProvider._({
    required CharacterSheetControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'characterSheetControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$characterSheetControllerHash();

  @override
  String toString() {
    return r'characterSheetControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CharacterSheetController create() => CharacterSheetController();

  @override
  bool operator ==(Object other) {
    return other is CharacterSheetControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$characterSheetControllerHash() =>
    r'aed84c50299525fc0a0dd6c5b371aa9d98cae1ca';

final class CharacterSheetControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CharacterSheetController,
          AsyncValue<Character>,
          Character,
          FutureOr<Character>,
          String
        > {
  CharacterSheetControllerFamily._()
    : super(
        retry: null,
        name: r'characterSheetControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CharacterSheetControllerProvider call(String id) =>
      CharacterSheetControllerProvider._(argument: id, from: this);

  @override
  String toString() => r'characterSheetControllerProvider';
}

abstract class _$CharacterSheetController extends $AsyncNotifier<Character> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  FutureOr<Character> build(String id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Character>, Character>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Character>, Character>,
              AsyncValue<Character>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
