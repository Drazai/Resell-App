abstract class UseCase<Type, Params> {
  //type return call
  //params come from presentation layer
  Future<Type> call({Params params});
}
