abstract class Failure {
  final String message;
  const Failure(this.message);
}

class AiParsingFailure extends Failure {
  const AiParsingFailure(super.message);
}

class FileFailure extends Failure {
  const FileFailure(super.message);
}
