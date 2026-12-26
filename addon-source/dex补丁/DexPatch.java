import com.android.tools.smali.dexlib2.*;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
import com.android.tools.smali.dexlib2.iface.reference.*;
import com.android.tools.smali.dexlib2.immutable.instruction.*;
import com.android.tools.smali.dexlib2.immutable.*;
import com.android.tools.smali.dexlib2.immutable.reference.ImmutableMethodReference;
import com.android.tools.smali.dexlib2.immutable.reference.ImmutableFieldReference;
import com.android.tools.smali.dexlib2.writer.builder.*;
import java.io.*;
import java.util.*;

public class DexPatch {
    static DexBackedDexFile dex;

    static Method find(String cls, String name, String ret, int nParams) {
        for (ClassDef cd : dex.getClasses()) {
            if (!cd.getType().equals(cls)) continue;
            for (Method m : cd.getMethods()) {
                if (!m.getName().equals(name)) continue;
                if (!m.getReturnType().equals(ret)) continue;
                if (m.getParameters().size() != nParams) continue;
                return m;
            }
        }
        return null;
    }

    static Instruction ins(String opcode, Object... args) {
        throw new RuntimeException("unused");
    }

    public static void main(String[] a) throws Exception {
        String in = a[0], out = a[1], mode = a[2];
        MultiDexContainer<? extends DexBackedDexFile> c = DexFileFactory.loadDexContainer(new File(in), Opcodes.getDefault());
        dex = c.getEntry(c.getDexEntryNames().get(0)).getDexFile();

        DexBuilder b = new DexBuilder(Opcodes.getDefault());
        for (ClassDef cd : dex.getClasses()) {
            List<BuilderField> fields = new ArrayList<>();
            for (Field f : cd.getStaticFields()) fields.add(b.internField(cd.getType(), f.getName(), f.getType(), f.getAccessFlags(), f.getInitialValue(), f.getAnnotations(), f.getHiddenApiRestrictions()));
            for (Field f : cd.getInstanceFields()) fields.add(b.internField(cd.getType(), f.getName(), f.getType(), f.getAccessFlags(), f.getInitialValue(), f.getAnnotations(), f.getHiddenApiRestrictions()));
            List<BuilderMethod> methods = new ArrayList<>();
            for (Method m : cd.getMethods()) {
                MethodImplementation impl = m.getImplementation();
                if ("import".equals(mode) && cd.getType().equals("Lcom/multitrack/app/ui/EditorState;") && m.getName().equals("importUri")) {
                    impl = patchImportUri(m);
                }
                if ("fab".equals(mode) && cd.getType().equals("Lcom/multitrack/app/player/ui/CyrilRootKt$CyrilRoot$2$1$1$1;") && m.getName().equals("invoke") && m.getReturnType().equals("V")) {
                    impl = patchFab(m);
                }
                if ("fab".equals(mode) && cd.getType().equals("Lcom/multitrack/app/player/ui/CyrilRootKt;") && m.getName().equals("CyrilRoot")) {
                    impl = patchInitEditing(m);
                }
                methods.add(b.internMethod(cd.getType(), m.getName(), m.getParameters(), m.getReturnType(), m.getAccessFlags(), m.getAnnotations(), m.getHiddenApiRestrictions(), impl));
            }
            b.internClassDef(cd.getType(), cd.getAccessFlags(), cd.getSuperclass(), cd.getInterfaces(), cd.getSourceFile(), cd.getAnnotations(), fields, methods);
        }
        com.android.tools.smali.dexlib2.writer.io.DexDataStore ds = new com.android.tools.smali.dexlib2.writer.io.FileDataStore(new File(out));
        try { b.writeTo(ds); } finally { ds.close(); }
        System.out.println("wrote " + out);
    }

    static boolean isStatic(Field f) { return (f.getAccessFlags() & 0x8) != 0; }

    static MethodImplementation patchImportUri(Method m) {
        MethodImplementation oi = m.getImplementation();
        if (oi.getTryBlocks() != null && !oi.getTryBlocks().isEmpty()) throw new RuntimeException("importUri has try blocks");
        List<Instruction> list = new ArrayList<>();
        list.add(new ImmutableInstruction35c(Opcode.INVOKE_STATIC, 2, 0, 1, 0, 0, 0,
                new ImmutableMethodReference("Lcom/cyril/app/DawImport;", "importFile",
                        Arrays.asList("Ljava/lang/Object;", "Landroid/net/Uri;"), "Z")));
        list.add(new ImmutableInstruction11x(Opcode.MOVE_RESULT, 0));
        list.add(new ImmutableInstruction21t(Opcode.IF_EQZ, 0, 2));
        list.add(new ImmutableInstruction10x(Opcode.RETURN_VOID));
        List<Instruction> out = new ArrayList<>(list);
        for (Instruction i : oi.getInstructions()) out.add(i);
        return new ImmutableMethodImplementation(oi.getRegisterCount(), out, null, null);
    }

    static MethodImplementation patchFab(Method m) {
        MethodImplementation oi = m.getImplementation();
        if (oi.getTryBlocks() != null && !oi.getTryBlocks().isEmpty()) throw new RuntimeException("fab has try blocks");
        List<Instruction> list = new ArrayList<>();
        list.add(new ImmutableInstruction22c(Opcode.IGET_OBJECT, 0, 2,
                new ImmutableFieldReference("Lcom/multitrack/app/player/ui/CyrilRootKt$CyrilRoot$2$1$1$1;",
                        "$editing$delegate", "Landroidx/compose/runtime/MutableState;")));
        list.add(new ImmutableInstruction35c(Opcode.INVOKE_STATIC, 1, 0, 0, 0, 0, 0,
                new ImmutableMethodReference("Lcom/cyril/app/DawSwitch;", "onFab",
                        Collections.singletonList("Ljava/lang/Object;"), "V")));
        list.add(new ImmutableInstruction10x(Opcode.RETURN_VOID));
        return new ImmutableMethodImplementation(Math.max(oi.getRegisterCount(), 3), list, null, null);
    }

    static MethodImplementation patchInitEditing(Method m) {
        MethodImplementation oi = m.getImplementation();
        List<Instruction> src = new ArrayList<>();
        for (Instruction i : oi.getInstructions()) src.add(i);
        int idx = -1;
        for (int i = 0; i + 1 < src.size(); i++) {
            Instruction cur = src.get(i), nxt = src.get(i + 1);
            if (cur.getOpcode() == Opcode.CONST_4
                    && ((NarrowLiteralInstruction) cur).getNarrowLiteral() == 0
                    && nxt instanceof ReferenceInstruction
                    && ((ReferenceInstruction) nxt).getReference() instanceof MethodReference
                    && ((MethodReference) ((ReferenceInstruction) nxt).getReference()).getName().equals("valueOf")) {
                idx = i;
                break;
            }
        }
        if (idx < 0) throw new RuntimeException("const/4 init not found");
        int reg = ((OneRegisterInstruction) src.get(idx)).getRegisterA();
        List<Instruction> out = new ArrayList<>();
        for (int i = 0; i < src.size(); i++) {
            if (i == idx) {
                out.add(new ImmutableInstruction10x(Opcode.NOP));
                out.add(new ImmutableInstruction35c(Opcode.INVOKE_STATIC, 0, 0, 0, 0, 0, 0,
                        new ImmutableMethodReference("Lcom/cyril/app/DawSwitch;", "initialEditing",
                                Collections.emptyList(), "I")));
                out.add(new ImmutableInstruction11x(Opcode.MOVE_RESULT, reg));
            } else out.add(src.get(i));
        }
        return new ImmutableMethodImplementation(oi.getRegisterCount(), out, oi.getTryBlocks().isEmpty() ? null : oi.getTryBlocks(), null);
    }
}
