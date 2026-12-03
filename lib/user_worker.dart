import 'dart:js_interop';

@JS('parseWithWorker')
external JSPromise<JSAny?> parseWithWorker(JSString jsonString);

Future<List<dynamic>> parseUsersInWorker(String json) async {
  // Send JSON to JavaScript Web Worker
  final result = await parseWithWorker(json.toJS).toDart;

  // Convert JavaScript data into Dart data
  return (result.dartify() as List).cast<dynamic>();
}
