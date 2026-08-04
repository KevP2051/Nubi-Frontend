abstract interface class LlmRuntime {
  Future<bool> isAvailable();

  Future<String?> complete(String prompt, {int maxTokens});
}

class UnavailableLlmRuntime implements LlmRuntime {
  const UnavailableLlmRuntime();

  @override
  Future<bool> isAvailable() async => false;

  @override
  Future<String?> complete(String prompt, {int maxTokens = 0}) async => null;
}