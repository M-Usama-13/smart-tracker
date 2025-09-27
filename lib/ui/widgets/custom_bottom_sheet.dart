import 'package:dosebuddy/resources/general_imports.dart';

class CustomBottomSheet extends StatefulWidget {
  final Widget child;
  final double initialFraction;
  final double maxFraction;
  final bool draggable;
  final bool closeOnDrag;
  final Color? backgroundColor;
  final double elevation;
  final ShapeBorder? shape;
  final Clip clipBehavior;
  final bool isDismissible;
  final bool enableDrag;
  final Color? barrierColor;
  final bool useRootNavigator;
  final bool isScrollControlled;
  final RouteSettings? routeSettings;
  final AnimationController? transitionAnimationController;
  final Function()? onClose;

  const CustomBottomSheet({
    super.key,
    required this.child,
    this.initialFraction = 0.4,
    this.maxFraction = 0.8,
    this.draggable = true,
    this.closeOnDrag = true,
    this.backgroundColor,
    this.elevation = 0,
    this.shape,
    this.clipBehavior = Clip.none,
    this.isDismissible = true,
    this.enableDrag = true,
    this.barrierColor,
    this.useRootNavigator = false,
    this.isScrollControlled = true,
    this.routeSettings,
    this.transitionAnimationController,
    this.onClose,
  });

  @override
  State<CustomBottomSheet> createState() => _CustomBottomSheetState();
}

class _CustomBottomSheetState extends State<CustomBottomSheet>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late double currentFraction;
  late double screenHeight;
  late AnimationController _controller;
  Animation<double>? _animation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    currentFraction = widget.initialFraction;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    widget.onClose?.call();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final kb = MediaQuery.of(context).viewInsets.bottom;
    if (kb > 0 && currentFraction < widget.maxFraction) {
      _animateTo(widget.maxFraction);
    }
  }

  void _animateTo(double targetFraction) {
    _animation = Tween<double>(
      begin: currentFraction,
      end: targetFraction.clamp(0.0, widget.maxFraction),
    ).animate(_controller);

    _controller
      ..reset()
      ..forward();

    _animation!.addListener(() {
      setState(() {
        currentFraction = _animation!.value;
      });
    });
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final delta = details.primaryDelta! / screenHeight;
    setState(() {
      currentFraction = (currentFraction - delta).clamp(
        0.0,
        widget.maxFraction,
      );
    });
  }

  void _onDragEnd(DragEndDetails details) {
    if (widget.closeOnDrag && currentFraction < widget.initialFraction * 0.75) {
      Navigator.of(context).pop();
      return;
    }
    final mid = (widget.initialFraction + widget.maxFraction) / 2;
    _animateTo(
      currentFraction < mid ? widget.initialFraction : widget.maxFraction,
    );
  }

  Widget _buildDragHandle(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onVerticalDragUpdate: _onDragUpdate,
      onVerticalDragEnd: _onDragEnd,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          height: 24,
          child: Center(
            child: Container(
              height: 4,
              width: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    screenHeight = MediaQuery.of(context).size.height;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        height:
            (screenHeight * currentFraction) -
            (keyboardHeight < (screenHeight * currentFraction)
                ? keyboardHeight
                : 0),
        width: getWidth(context),
        decoration: ShapeDecoration(
          color: widget.backgroundColor,
          shape:
              widget.shape ??
              const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
        ),
        clipBehavior: widget.clipBehavior,
        child: Column(
          children: [
            if (widget.draggable) _buildDragHandle(context),
            Expanded(
              child: MediaQuery.removeViewInsets(
                removeBottom: true,
                context: context,
                child: widget.child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<T?> showCustomBottomSheet<T>(
  BuildContext context, {
  required Widget child,
  double initialFraction = 0.4,
  double maxFraction = 0.8,
  bool draggable = true,
  bool closeOnDrag = true,
  Color? backgroundColor,
  double elevation = 0,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  bool isDismissible = true,
  bool enableDrag = true,
  Color? barrierColor,
  bool useRootNavigator = false,
  bool isScrollControlled = true,
  RouteSettings? routeSettings,
  AnimationController? transitionAnimationController,
  Function()? onClose,
}) {
  final overlayContext = Get.overlayContext ?? context;

  return showModalBottomSheet<T>(
    context: overlayContext,
    backgroundColor: backgroundColor,
    barrierColor: barrierColor,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    useRootNavigator: useRootNavigator,
    isScrollControlled: isScrollControlled,
    useSafeArea: true,
    builder: (_) => CustomBottomSheet(
      initialFraction: initialFraction,
      maxFraction: maxFraction,
      draggable: draggable,
      closeOnDrag: closeOnDrag,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      barrierColor: barrierColor,
      useRootNavigator: useRootNavigator,
      isScrollControlled: isScrollControlled,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      child: child,
    ),
  ).whenComplete(() {
    if (onClose != null) onClose();
  });
}
