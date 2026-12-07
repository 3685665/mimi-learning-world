import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../domain/models/world_product.dart';
import 'fly_to_cart_overlay.dart';
import 'mimi_coin_chip.dart';
import 'product_art.dart';

Offset? globalWidgetCenter(GlobalKey key) {
  final box = key.currentContext?.findRenderObject() as RenderBox?;
  if (box == null || !box.hasSize) {
    return null;
  }
  return box.localToGlobal(box.size.center(Offset.zero));
}

class CartFlyPayload {
  const CartFlyPayload({
    required this.product,
    required this.start,
    required this.end,
  });

  final WorldProduct product;
  final Offset start;
  final Offset end;
}

class CoinFlyPayload {
  const CoinFlyPayload({
    required this.value,
    required this.start,
    required this.end,
  });

  final int value;
  final Offset start;
  final Offset end;
}

/// Flies a Mimi coin into the payment tray.
Widget buildCoinFlyOverlay({
  required BuildContext overlayContext,
  required CoinFlyPayload fly,
  required AppMotion motion,
  required VoidCallback onFinished,
}) {
  return _CoinFlyOverlayHost(
    fly: fly,
    motion: motion,
    onFinished: onFinished,
  );
}

/// Flies [fly] into the cart, or calls [onFinished] if the overlay is not ready.
Widget buildCartFlyOverlay({
  required BuildContext overlayContext,
  required CartFlyPayload fly,
  required AppMotion motion,
  required Color tint,
  required VoidCallback onFinished,
  double artSize = 56,
}) {
  return _CartFlyOverlayHost(
    fly: fly,
    motion: motion,
    tint: tint,
    artSize: artSize,
    onFinished: onFinished,
  );
}

class _CartFlyOverlayHost extends StatefulWidget {
  const _CartFlyOverlayHost({
    required this.fly,
    required this.motion,
    required this.tint,
    required this.artSize,
    required this.onFinished,
  });

  final CartFlyPayload fly;
  final AppMotion motion;
  final Color tint;
  final double artSize;
  final VoidCallback onFinished;

  @override
  State<_CartFlyOverlayHost> createState() => _CartFlyOverlayHostState();
}

class _CoinFlyOverlayHost extends StatefulWidget {
  const _CoinFlyOverlayHost({
    required this.fly,
    required this.motion,
    required this.onFinished,
  });

  final CoinFlyPayload fly;
  final AppMotion motion;
  final VoidCallback onFinished;

  @override
  State<_CoinFlyOverlayHost> createState() => _CoinFlyOverlayHostState();
}

class _CoinFlyOverlayHostState extends State<_CoinFlyOverlayHost> {
  static const _maxLayoutAttempts = 8;
  var _layoutAttempts = 0;
  var _finished = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_waitForOverlayLayout);
  }

  void _waitForOverlayLayout(_) {
    if (!mounted || _finished) {
      return;
    }
    _layoutAttempts++;
    final box = context.findRenderObject() as RenderBox?;
    if (box != null && box.hasSize) {
      setState(() {});
      return;
    }
    if (_layoutAttempts >= _maxLayoutAttempts) {
      _complete();
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback(_waitForOverlayLayout);
  }

  void _complete() {
    if (_finished) {
      return;
    }
    _finished = true;
    widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) {
      return const SizedBox.shrink();
    }
    return FlyToCartOverlay(
      start: box.globalToLocal(widget.fly.start),
      end: box.globalToLocal(widget.fly.end),
      motion: widget.motion,
      onFinished: _complete,
      child: MimiCoinChip(
        value: widget.fly.value,
        onTap: () {},
        compact: true,
        motion: widget.motion,
      ),
    );
  }
}

class _CartFlyOverlayHostState extends State<_CartFlyOverlayHost> {
  static const _maxLayoutAttempts = 8;
  var _layoutAttempts = 0;
  var _finished = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_waitForOverlayLayout);
  }

  void _waitForOverlayLayout(_) {
    if (!mounted || _finished) {
      return;
    }
    _layoutAttempts++;
    final box = context.findRenderObject() as RenderBox?;
    if (box != null && box.hasSize) {
      setState(() {});
      return;
    }
    if (_layoutAttempts >= _maxLayoutAttempts) {
      _complete();
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback(_waitForOverlayLayout);
  }

  void _complete() {
    if (_finished) {
      return;
    }
    _finished = true;
    widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) {
      return const SizedBox.shrink();
    }
    return FlyToCartOverlay(
      start: box.globalToLocal(widget.fly.start),
      end: box.globalToLocal(widget.fly.end),
      motion: widget.motion,
      onFinished: _complete,
      child: SizedBox(
        width: widget.artSize,
        height: widget.artSize,
        child: ProductArt(
          product: widget.fly.product,
          tint: widget.tint,
          size: widget.artSize,
        ),
      ),
    );
  }
}
