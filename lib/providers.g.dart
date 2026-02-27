// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$welcomeMessageHash() => r'f3f1526262a3c39638c9759e9b2cb1e6731ccb82';

/// See also [welcomeMessage].
@ProviderFor(welcomeMessage)
final welcomeMessageProvider = AutoDisposeProvider<String>.internal(
  welcomeMessage,
  name: r'welcomeMessageProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$welcomeMessageHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WelcomeMessageRef = AutoDisposeProviderRef<String>;
String _$counterHash() => r'62f90c3cc0a0fcf91df40402ff8eb4d74410d7eb';

/// See also [Counter].
@ProviderFor(Counter)
final counterProvider = AutoDisposeNotifierProvider<Counter, int>.internal(
  Counter.new,
  name: r'counterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$counterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Counter = AutoDisposeNotifier<int>;
String _$productListHash() => r'5e5865e2fd0bb68d896e505ff72666c229d7e8ad';

/// See also [ProductList].
@ProviderFor(ProductList)
final productListProvider =
    AutoDisposeAsyncNotifierProvider<ProductList, List<String>>.internal(
      ProductList.new,
      name: r'productListProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$productListHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ProductList = AutoDisposeAsyncNotifier<List<String>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
