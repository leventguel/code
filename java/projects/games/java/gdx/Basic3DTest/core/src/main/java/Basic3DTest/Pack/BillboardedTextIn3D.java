package Basic3DTest.Pack;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.PerspectiveCamera;
import com.badlogic.gdx.graphics.g3d.Model;
import com.badlogic.gdx.graphics.g3d.ModelBatch;
import com.badlogic.gdx.graphics.g3d.ModelInstance;
import com.badlogic.gdx.graphics.g3d.utils.ModelBuilder;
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
import com.badlogic.gdx.graphics.g3d.decals.Decal;
import com.badlogic.gdx.graphics.g3d.decals.DecalBatch;
import com.badlogic.gdx.graphics.g3d.decals.CameraGroupStrategy;
import com.badlogic.gdx.graphics.g2d.TextureRegion;
import com.badlogic.gdx.utils.Align;
import com.badlogic.gdx.utils.viewport.ScreenViewport;

public class BillboardedTextIn3D extends ApplicationAdapter {
    private PerspectiveCamera cam;
    private CameraInputController camController;
    private ModelBatch modelBatch;
    private ModelInstance cubeInstance;
    private DecalBatch decalBatch;
    private BitmapFont font;
    private BitmapFontCache fontCache;
    private SpriteBatch spriteBatch;
    private ScreenViewport uiViewport;

    private Vector3 textPosition = new Vector3(2.5f, 2.5f, 2.5f);

    @Override
    public void create() {
        cam = new PerspectiveCamera(67, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
        cam.position.set(10f, 10f, 10f);
        cam.lookAt(0f, 0f, 0f);
        cam.near = 1f;
        cam.far = 300f;
        cam.update();

        camController = new CameraInputController(cam);
        Gdx.input.setInputProcessor(camController);

        modelBatch = new ModelBatch();
        ModelBuilder modelBuilder = new ModelBuilder();
        Model cubeModel = modelBuilder.createBox(5f, 5f, 5f, 
                new Material(ColorAttribute.createDiffuse(Color.GREEN)), 
                VertexAttributes.Usage.Position | VertexAttributes.Usage.Normal);
        cubeInstance = new ModelInstance(cubeModel);

        font = new BitmapFont();
        fontCache = new BitmapFontCache(font, false);
        spriteBatch = new SpriteBatch();
        decalBatch = new DecalBatch(new CameraGroupStrategy(cam));
        uiViewport = new ScreenViewport();
    }

    @Override
    public void render() {
        camController.update();

        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT | GL20.GL_DEPTH_BUFFER_BIT);

        modelBatch.begin(cam);
        modelBatch.render(cubeInstance);
        modelBatch.end();

        renderBillboardText("Now in 3D", textPosition);
    }

    private void renderBillboardText(String text, Vector3 worldPosition) {
        Vector3 screenPosition = new Vector3(worldPosition);
        float w = multiplyProjective(cam.combined, screenPosition, 1f);

        if (screenPosition.z >= -1f && screenPosition.z <= 1f) {
            float textPosX = screenPosition.x * Gdx.graphics.getWidth() * 0.5f;
            float textPosY = screenPosition.y * Gdx.graphics.getHeight() * 0.5f;

            fontCache.setText(text, 0f, 0f);
            float fontSize = 5f;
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

            uiViewport.update(Gdx.graphics.getWidth(), Gdx.graphics.getHeight(), true);
            spriteBatch.setProjectionMatrix(uiViewport.getCamera().projection);
            spriteBatch.begin();
            fontCache.draw(spriteBatch);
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
        font.dispose();
        spriteBatch.dispose();
    }
}