import 'package:envied/envied.dart';
part 'env.g.dart';

@Envied()
abstract class Env {
  @EnviedField(varName: "REMOTE_BASEURL")
  static const String REMOTE_BASEURL = _Env.REMOTE_BASEURL;
}
