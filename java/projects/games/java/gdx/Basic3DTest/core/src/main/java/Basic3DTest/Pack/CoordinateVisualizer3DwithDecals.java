package Basic3DTest.Pack;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.PerspectiveCamera;
import com.badlogic.gdx.graphics.g3d.Model;
import com.badlogic.gdx.graphics.g3d.ModelBatch;
import com.badlogic.gdx.graphics.g3d.ModelInstance;
import com.badlogic.gdx.graphics.g3d.utils.ModelBuilder;
import com.badlogic.gdx.graphics.g3d.utils.MeshPartBuilder;
import com.badlogic.gdx.graphics.Color;
import com.badlogic.gdx.graphics.g3d.Material;
import com.badlogic.gdx.graphics.g3d.attributes.ColorAttribute;
import com.badlogic.gdx.graphics.VertexAttributes;
import com.badlogic.gdx.graphics.g3d.utils.CameraInputController;
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.g2d.BitmapFontCache;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;
import com.badlogic.gdx.math.Vector3;
import com.badlogic.gdx.math.Matrix4;
import com.badlogic.gdx.graphics.g3d.utils.shapebuilders.CylinderShapeBuilder;
import com.badlogic.gdx.graphics.g3d.decals.Decal;
import com.badlogic.gdx.graphics.g3d.decals.DecalBatch;
import com.badlogic.gdx.graphics.g3d.decals.CameraGroupStrategy;
import com.badlogic.gdx.graphics.Texture;
import com.badlogic.gdx.graphics.g2d.TextureRegion;
import com.badlogic.gdx.graphics.Pixmap;
import com.badlogic.gdx.graphics.glutils.FrameBuffer;
import com.badlogic.gdx.utils.ScreenUtils;
import com.badlogic.gdx.utils.viewport.ScreenViewport;
import com.badlogic.gdx.utils.Align;
import com.badlogic.gdx.files.FileHandle;

import com.badlogic.gdx.graphics.g2d.freetype.FreeTypeFontGenerator;
import com.badlogic.gdx.graphics.g2d.freetype.FreeTypeFontGenerator.FreeTypeFontParameter;
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.Texture;

import com.badlogic.gdx.graphics.glutils.ShaderProgram;

public class CoordinateVisualizer3DwithDecals extends ApplicationAdapter {
    private PerspectiveCamera cam;
    private CameraInputController camController;
    private ModelBatch modelBatch;

    private ModelInstance xAxis, yAxis, zAxis;
    private Vector3 labelPositionX;
    private Vector3 labelPositionY;
    private Vector3 labelPositionZ;

    private BitmapFont font;
    private BitmapFontCache fontCache;
    private SpriteBatch spriteBatch;
    private DecalBatch decalBatch;
    private ScreenViewport uiViewport;
    
    
    private static final float AXIS_RADIUS = 0.2f;
    private static final float AXIS_LENGTH = 20f;

    @Override
    public void create() {
        cam = new PerspectiveCamera(67, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
        cam.position.set(1f, 1f, 20f);
        cam.lookAt(0f, 0f, 0f);
        cam.near = 0.1f;
        cam.far = 100f;
        cam.update();

        camController = new CameraInputController(cam);
        Gdx.input.setInputProcessor(camController);

        modelBatch = new ModelBatch();
        ModelBuilder modelBuilder = new ModelBuilder();
        
        FreeTypeFontGenerator generator = new FreeTypeFontGenerator(Gdx.files.internal("fonts/DejaVuSans.ttf"));
        FreeTypeFontGenerator.FreeTypeFontParameter parameter = new FreeTypeFontGenerator.FreeTypeFontParameter();
        
        parameter.size = 20;  // Adjust size dynamically
        //parameter.minFilter = Texture.TextureFilter.MipMapLinearNearest;
        //parameter.minFilter = Texture.TextureFilter.MipMapLinearLinear;
        parameter.minFilter = Texture.TextureFilter.Linear;
        parameter.magFilter = Texture.TextureFilter.Linear;
        //parameter.genMipMaps = true; // Enable mipmaps for smoother scaling

        font = generator.generateFont(parameter);
        
        //font = new BitmapFont(Gdx.files.internal("fonts/DejaVuSans.ttf.fnt"), false);
        fontCache = new BitmapFontCache(font, false);
        generator.dispose();

        // Create Axes
        createAxis(modelBuilder, Color.RED, Vector3.Z, 90f); // X-axis
        createAxis(modelBuilder, Color.GREEN, Vector3.Y, 0f); // Y-axis
        createAxis(modelBuilder, Color.BLUE, Vector3.X, 90f); // Z-axis
        
        spriteBatch = new SpriteBatch();
        decalBatch = new DecalBatch(new CameraGroupStrategy(cam));
        uiViewport = new ScreenViewport();
    }

    private void createAxis(ModelBuilder modelBuilder, Color color, Vector3 rotationAxis, float rotationAngle) {
        modelBuilder.begin();
        Material material = new Material(ColorAttribute.createDiffuse(color));
        MeshPartBuilder builder = modelBuilder.part("axis", GL20.GL_TRIANGLES, VertexAttributes.Usage.Position, material);
        CylinderShapeBuilder.build(builder, AXIS_RADIUS * 2, AXIS_LENGTH, AXIS_RADIUS * 2, 64);
        Model model = modelBuilder.end();
        ModelInstance axis = new ModelInstance(model);
        axis.transform.setToTranslation(0f, 0f, 0f).rotate(rotationAxis, rotationAngle);

        if (color == Color.RED) xAxis = axis;
        else if (color == Color.GREEN) yAxis = axis;
        else zAxis = axis;
    }

    @Override
    public void render() {
        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT | GL20.GL_DEPTH_BUFFER_BIT);

        camController.update();
        cam.update();

        modelBatch.begin(cam);
        modelBatch.render(xAxis);
        modelBatch.render(yAxis);
        modelBatch.render(zAxis);
        modelBatch.end();

        // Render Decals for Axis Labels using Dynamic Text
        renderBillboardText("0,0,0 (Origin)", new Vector3(0, 0, 0));
        renderBillboardText("+X", new Vector3(10, 0, 0));
        renderBillboardText("+Y", new Vector3(0, 10, 0));
        renderBillboardText("+Z (Forward)", new Vector3(0, 0, 10));
    }

private void renderBillboardText(String text, Vector3 worldPosition) {
        Vector3 screenPosition = new Vector3(worldPosition);
        float w = multiplyProjective(cam.combined, screenPosition, 1f);

        if (screenPosition.z >= -1f && screenPosition.z <= 1f) {
            float textPosX = screenPosition.x * Gdx.graphics.getWidth() * 0.5f;
            float textPosY = screenPosition.y * Gdx.graphics.getHeight() * 0.5f;

            fontCache.setText(text, 0f, 0f);
            float fontSize = 20f;
            float fontScale = fontSize / w;

            int regionCount = font.getRegions().size;
            for (int page = 0; page < regionCount; page++) {
                int vertexCount = fontCache.getVertexCount(page);
                float[] vertices = fontCache.getVertices(page);
                for (int v = 0; v < vertexCount; v += 5) {
                    vertices[v] = vertices[v] * fontScale + textPosX;
                    vertices[v + 1] = vertices[v + 1] * fontScale + textPosY;
                }
            }
            
            ShaderProgram fontShader = new ShaderProgram(Gdx.files.internal("shaders/font.vert"), Gdx.files.internal("shaders/font.frag"));
            if (!fontShader.isCompiled()) {
                Gdx.app.error("fontShader", "compilation failed:\n" + fontShader.getLog());
            }

            uiViewport.update(Gdx.graphics.getWidth(), Gdx.graphics.getHeight(), true);
            spriteBatch.setProjectionMatrix(uiViewport.getCamera().projection);
            spriteBatch.begin();
            
            fontShader.begin();
            fontShader.setUniformMatrix("u_projTrans", spriteBatch.getProjectionMatrix());
            fontShader.end();
            
            spriteBatch.setShader(fontShader);
            
            fontCache.draw(spriteBatch);
            
            spriteBatch.setShader(null);
            
            spriteBatch.end();
        }
    }

    private float multiplyProjective(Matrix4 m, Vector3 v, float vW) {
        final float[] mat = m.val;
        float x = v.x * mat[Matrix4.M00] + v.y * mat[Matrix4.M01] + v.z * mat[Matrix4.M02] + vW * mat[Matrix4.M03];
        float y = v.x * mat[Matrix4.M10] + v.y * mat[Matrix4.M11] + v.z * mat[Matrix4.M12] + vW * mat[Matrix4.M13];
        float z = v.x * mat[Matrix4.M20] + v.y * mat[Matrix4.M21] + v.z * mat[Matrix4.M22] + vW * mat[Matrix4.M23];
        float w = v.x * mat[Matrix4.M30] + v.y * mat[Matrix4.M31] + v.z * mat[Matrix4.M32] + vW * mat[Matrix4.M33];
        float iw = 1f / w;
        v.set(x * iw, y * iw, z * iw);
        return w;
    }

    @Override
    public void dispose() {
        modelBatch.dispose();
        decalBatch.dispose();
        spriteBatch.dispose();
        font.dispose();
    }
}