// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_screen_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeScreenNotifier)
final homeScreenProvider = HomeScreenNotifierProvider._();

final class HomeScreenNotifierProvider
    extends $AsyncNotifierProvider<HomeScreenNotifier, List<Post>> {
  HomeScreenNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeScreenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeScreenNotifierHash();

  @$internal
  @override
  HomeScreenNotifier create() => HomeScreenNotifier();
}

String _$homeScreenNotifierHash() =>
    r'db1a24dd00aa03c0d462a97a4bcbeea5045978d1';

abstract class _$HomeScreenNotifier extends $AsyncNotifier<List<Post>> {
  FutureOr<List<Post>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Post>>, List<Post>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Post>>, List<Post>>,
              AsyncValue<List<Post>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
