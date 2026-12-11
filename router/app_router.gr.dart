part of 'app_router.dart';

/// [NoteDetailPage]
class NoteDetailRoute extends PageRouteInfo<NoteDetailRouteArgs> {
  NoteDetailRoute({
    Key? key,
    required Note note,
    List<PageRouteInfo>? children,
  }) : super(
         NoteDetailRoute.name,
         args: NoteDetailRouteArgs(key: key, note: note),
         initialChildren: children,
       );

  static const String name = 'NoteDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NoteDetailRouteArgs>();
      return NoteDetailPage(key: args.key, note: args.note);
    },
  );
}

class NoteDetailRouteArgs {
  const NoteDetailRouteArgs({this.key, required this.note});

  final Key? key;

  final Note note;

  @override
  String toString() {
    return 'NoteDetailRouteArgs{key: $key, note: $note}';
  }
}

/// [NotesListPage]
class NotesListRoute extends PageRouteInfo<NotesListRouteArgs> {
  NotesListRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        NotesListRoute.name,
        args: NotesListRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'NotesListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NotesListRouteArgs>(
        orElse: () => const NotesListRouteArgs(),
      );
      return NotesListPage(key: args.key);
    },
  );
}

class NotesListRouteArgs {
  const NotesListRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'NotesListRouteArgs{key: $key}';
  }
}
