package ai.onnxruntime;
import java.nio.FloatBuffer;
import java.nio.LongBuffer;
public class OnnxTensor implements OnnxTensorLike {
    public static OnnxTensor createTensor(OrtEnvironment env, FloatBuffer data, long[] shape) throws OrtException { return null; }
    public static OnnxTensor createTensor(OrtEnvironment env, LongBuffer data, long[] shape) throws OrtException { return null; }
    public FloatBuffer getFloatBuffer() { return null; }
    public Object getValue() { return null; }
    public ValueInfo getInfo() { return null; }
    public void close() { }
}
