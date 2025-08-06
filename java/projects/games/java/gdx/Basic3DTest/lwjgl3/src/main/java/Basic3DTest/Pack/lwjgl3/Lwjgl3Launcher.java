package Basic3DTest.Pack.lwjgl3;

import com.badlogic.gdx.backends.lwjgl3.Lwjgl3Application;
import com.badlogic.gdx.backends.lwjgl3.Lwjgl3ApplicationConfiguration;
import Basic3DTest.Pack.Basic3DTest;
import Basic3DTest.Pack.ShaderTest;
import Basic3DTest.Pack.RollingBall;
import Basic3DTest.Pack.CoordinateVisualizer;
import Basic3DTest.Pack.CoordinateVisualizer3DwithLines;
import Basic3DTest.Pack.CoordinateVisualizer3DwithTriangles;
import Basic3DTest.Pack.CoordinateVisualizer3DwithCylinders;
import Basic3DTest.Pack.CoordinateVisualizer3DwithShapeBuilders;
import Basic3DTest.Pack.CoordinateVisualizer3DwithFonts;
import Basic3DTest.Pack.CoordinateVisualizer3DwithDecals;
import Basic3DTest.Pack.CoordinateVisualizer3DwithFramebuffer;
import Basic3DTest.Pack.CoordinateVisualizer3DwithFramebuffer2;
import Basic3DTest.Pack.BillboardedTextIn3D;

/** Launches the desktop (LWJGL3) application. */
public class Lwjgl3Launcher {
    public static void main(String[] args) {
        if (StartupHelper.startNewJvmIfRequired()) return; // This handles macOS support and helps on Windows.
        createApplication();
    }

    private static Lwjgl3Application createApplication() {
        return new Lwjgl3Application(new CoordinateVisualizer(), getDefaultConfiguration());
    }

    private static Lwjgl3ApplicationConfiguration getDefaultConfiguration() {
        Lwjgl3ApplicationConfiguration configuration = new Lwjgl3ApplicationConfiguration();
        configuration.setTitle("Basic3DTest");
        //// Vsync limits the frames per second to what your hardware can display, and helps eliminate
        //// screen tearing. This setting doesn't always work on Linux, so the line after is a safeguard.
        configuration.useVsync(true);
        //// Limits FPS to the refresh rate of the currently active monitor, plus 1 to try to match fractional
        //// refresh rates. The Vsync setting above should limit the actual FPS to match the monitor.
        configuration.setForegroundFPS(Lwjgl3ApplicationConfiguration.getDisplayMode().refreshRate + 1);
        //// If you remove the above line and set Vsync to false, you can get unlimited FPS, which can be
        //// useful for testing performance, but can also be very stressful to some hardware.
        //// You may also need to configure GPU drivers to fully disable Vsync; this can cause screen tearing.

        configuration.setBackBufferConfig(8, 8, 8, 8, 64, 0, 64); // Enables 64x MSAA

        configuration.setWindowedMode(1024, 780);
        //// You can change these files; they are in lwjgl3/src/main/resources/ .
        //// They can also be loaded from the root of assets/ .
        configuration.setWindowIcon("libgdx128.png", "libgdx64.png", "libgdx32.png", "libgdx16.png");
        return configuration;
    }
}