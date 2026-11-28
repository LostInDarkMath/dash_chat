part of '../../dash_chat.dart';

class LoadEarlierWidget extends StatelessWidget {
  const LoadEarlierWidget({
    super.key,
    this.onLoadEarlier,
    required this.defaultLoadCallback,
  });

  final Function? onLoadEarlier;
  final void Function(bool) defaultLoadCallback;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onLoadEarlier?.call();
        defaultLoadCallback(false);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12.0,
          vertical: 5.0,
        ),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: const [
              BoxShadow(
                spreadRadius: 1.0,
                blurRadius: 5.0,
                color: Color.fromRGBO(0, 0, 0, 0.2),
                offset: Offset(0, 10),
              )
            ]),
        child: Text(
          'Load Earlier Messages',
          style: TextStyle(
            color: Theme.of(context).primaryColor,
          ),
        ),
      ),
    );
  }
}
