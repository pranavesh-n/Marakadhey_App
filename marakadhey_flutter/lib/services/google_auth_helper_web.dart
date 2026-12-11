import "dart:convert";
import "dart:js_interop";
import "dart:js_interop_unsafe";

Future<Map<String, dynamic>?> performWebGoogleSignIn() async {
  try {
    if (globalContext.has("firebaseGoogleSignIn")) {
      final jsPromise =
          globalContext.callMethod<JSPromise<JSAny?>>("firebaseGoogleSignIn".toJS);
      final result = await jsPromise.toDart;
      if (result == null) return null;
      final dartified = result.dartify();
      if (dartified is Map) {
        return Map<String, dynamic>.from(dartified);
      }
      final data = json.decode(dartified.toString());
      return data is Map<String, dynamic> ? data : null;
    }
  } catch (e) {
    return {"success": false, "error": e.toString()};
  }
  return null;
}
