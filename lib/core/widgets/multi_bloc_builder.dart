import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MultiBlocBuilder extends StatefulWidget {
  final List<BlocBase<dynamic>> blocs;
  final bool Function(BlocBase<dynamic> bloc) isLoading;
  final bool Function(BlocBase<dynamic> bloc) hasError;
  final VoidCallback onRetry;
  final Widget Function(BuildContext context) builder;

  const MultiBlocBuilder({
    super.key,
    required this.blocs,
    required this.isLoading,
    required this.hasError,
    required this.onRetry,
    required this.builder,
  });

  @override
  State<MultiBlocBuilder> createState() => _MultiBlocBuilderState();
}

class _MultiBlocBuilderState extends State<MultiBlocBuilder> {
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  @override
  void initState() {
    super.initState();
    _listenToBlocs();
  }

  void _listenToBlocs() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }

    _subscriptions.clear();

    for (final bloc in widget.blocs) {
      _subscriptions.add(
        bloc.stream.listen((_) {
          if (mounted) setState(() {});
        }),
      );
    }
  }

  @override
  void didUpdateWidget(covariant MultiBlocBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.blocs.length != widget.blocs.length ||
        !List.generate(
          widget.blocs.length,
          (index) => identical(oldWidget.blocs[index], widget.blocs[index]),
        ).every((element) => element)) {
      _listenToBlocs();
    }
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = widget.blocs.any(widget.isLoading);
    final hasError = widget.blocs.any(widget.hasError);

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (hasError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Something went wrong.'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: widget.onRetry,
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    return widget.builder(context);
  }
}
