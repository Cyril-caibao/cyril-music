package ai.onnxruntime;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
public class OrtSession implements AutoCloseable {
    public Result run(Map<String, ? extends OnnxTensorLike> inputs, Set<String> outputNames) throws OrtException { return null; }
    public void close() { }
    public static class SessionOptions implements AutoCloseable {
        public enum OptLevel { NO_OPT, BASIC_OPT, EXTENDED_OPT, ALL_OPT }
        public void setIntraOpNumThreads(int n) throws OrtException { }
        public void setInterOpNumThreads(int n) throws OrtException { }
        public void setOptimizationLevel(OptLevel level) throws OrtException { }
        public void setCPUArenaAllocator(boolean useArena) throws OrtException { }
        public void setMemoryPatternOptimization(boolean memoryPatternOptimization) throws OrtException { }
        public void close() { }
    }
    public static class Result implements AutoCloseable {
        public Optional<OnnxValue> get(String name) { return Optional.empty(); }
        public void close() { }
    }
}
