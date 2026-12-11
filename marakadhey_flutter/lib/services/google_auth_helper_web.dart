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
      final data = json.decode(result.dartify().toString());
      return data is Map<String, dynamic> ? data : null;
    }
  } catch (e) {
    return {"success": false, "error": e.toString()};
  }
  return null;
}
