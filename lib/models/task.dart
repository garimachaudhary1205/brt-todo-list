/// A single to-do item.
///
/// Kept intentionally small: an immutable-ish model with a [copyWith]
/// helper so state updates stay explicit and predictable.
class Task {
  Task({required this.title, this.isCompleted = false});

  final String title;
  final bool isCompleted;

  Task copyWith({String? title, bool? isCompleted}) {
    return Task(
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
