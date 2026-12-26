import com.android.tools.smali.baksmali.*;
import com.android.tools.smali.dexlib2.*;
import com.android.tools.smali.dexlib2.iface.MultiDexContainer;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import brut.androlib.src.SmaliBuilder;
import brut.directory.ExtFile;
import java.io.File;

public class SmaliTool {
    public static void main(String[] a) throws Exception {
        if (a[0].equals("dis")) {
            MultiDexContainer<? extends DexBackedDexFile> c = DexFileFactory.loadDexContainer(new File(a[1]), Opcodes.getDefault());
            DexBackedDexFile d = c.getEntry(c.getDexEntryNames().get(0)).getDexFile();
            BaksmaliOptions o = new BaksmaliOptions();
            o.apiLevel = 30; o.debugInfo = false; o.accessorComments = false; o.implicitReferences = false;
            File dir = new File(a[2]); dir.mkdirs();
            System.out.println("dis=" + Baksmali.disassembleDexFile(d, dir, 1, o) + " classes=" + d.getClasses().size());
        } else {
            File dir = new File(a[1]);
            SmaliBuilder.build(new ExtFile(dir), new File(a[2]), Integer.parseInt(a[3]));
            System.out.println("asm ok " + new File(a[2]).length());
        }
    }
}
