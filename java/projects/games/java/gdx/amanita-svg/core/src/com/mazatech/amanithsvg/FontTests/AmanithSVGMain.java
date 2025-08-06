import com.mazatech.amanithsvg.SVGT;
import com.mazatech.amanithsvg.SVGTHandle;

public class AmanithSVGMain {

    private SVGTHandle svgDoc;
    private SVGTHandle surface;

    public AmanithSVGMain() {
        initializeAmanith();
        loadSVG("double-helix-svgrepo-com.svg");
    }

    private void initializeAmanith() {
        SVGT.SVGTConfigSet(SVGT.SVGT_CONFIG_CURVES_QUALITY, 75.0f); // ✅ Set rendering quality
        SVGT.SVGTInit(); // ✅ Initialize AmanithSVG
    }

    private void loadSVG(String filePath) {
        svgDoc = SVGT.SVGTDocCreate(filePath, 1.0f); // ✅ Load SVG with scale factor
        surface = SVGT.SVGTCreateSurface(1024, 780); // ✅ Create a surface matching viewport size
    }

    public void render() {
        if (svgDoc != null) {
            SVGT.SVGTDraw(svgDoc, 0, 0, 1024, 780); // ✅ Draw SVG at (0,0) with full viewport size
        }
    }

    public void cleanup() {
        if (svgDoc != null) {
            SVGT.SVGTDocDestroy(svgDoc); // ✅ Free memory
        }
        SVGT.SVGTTerminate(); // ✅ Shut down AmanithSVG
    }

    public static void main(String[] args) {
        AmanithSVGMain app = new AmanithSVGMain();
        app.render(); // ✅ Render SVG font
        app.cleanup(); // ✅ Cleanup resources
    }
}