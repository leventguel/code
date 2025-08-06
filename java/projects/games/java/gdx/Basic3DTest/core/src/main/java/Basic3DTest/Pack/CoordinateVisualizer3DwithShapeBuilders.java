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
import com.badlogic.gdx.graphics.g2d.SpriteBatch;
import com.badlogic.gdx.math.Vector3;
import com.badlogic.gdx.graphics.g3d.utils.shapebuilders.CylinderShapeBuilder;

public class CoordinateVisualizer3DwithShapeBuilders extends ApplicationAdapter {
    private PerspectiveCamera cam;
    private CameraInputController camController;
    private ModelBatch modelBatch;
    private ModelInstance xAxis, yAxis, zAxis;
    private SpriteBatch batch;
    private BitmapFont font;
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

     // Create X-axis (Red) using CylinderShapeBuilder
        modelBuilder.begin();
        Material redMaterial = new Material(ColorAttribute.createDiffuse(Color.RED));
        MeshPartBuilder builderX = modelBuilder.part("x-axis", GL20.GL_TRIANGLES, VertexAttributes.Usage.Position, redMaterial);
        CylinderShapeBuilder.build(builderX, AXIS_RADIUS * 2, AXIS_LENGTH, AXIS_RADIUS * 2, 64);
        Model xModel = modelBuilder.end();
        xAxis = new ModelInstance(xModel);
        xAxis.transform.setToTranslation(0f, 0f, 0f).rotate(Vector3.Z, 90f);

        // Create Y-axis (Green) using CylinderShapeBuilder
        modelBuilder.begin();
        Material greenMaterial = new Material(ColorAttribute.createDiffuse(Color.GREEN));
        MeshPartBuilder builderY = modelBuilder.part("y-axis", GL20.GL_TRIANGLES, VertexAttributes.Usage.Position, greenMaterial);
        CylinderShapeBuilder.build(builderY, AXIS_RADIUS * 2, AXIS_LENGTH, AXIS_RADIUS * 2, 64);
        Model yModel = modelBuilder.end();
        yAxis = new ModelInstance(yModel);
        yAxis.transform.setToTranslation(0f, 0f, 0f);

        // Create Z-axis (Blue) using CylinderShapeBuilder
        modelBuilder.begin();
        Material blueMaterial = new Material(ColorAttribute.createDiffuse(Color.BLUE));
        MeshPartBuilder builderZ = modelBuilder.part("z-axis", GL20.GL_TRIANGLES, VertexAttributes.Usage.Position, blueMaterial);
        CylinderShapeBuilder.build(builderZ, AXIS_RADIUS * 2, AXIS_LENGTH, AXIS_RADIUS * 2, 64);
        Model zModel = modelBuilder.end();
        zAxis = new ModelInstance(zModel);
        zAxis.transform.setToTranslation(0f, 0f, 0f).rotate(Vector3.X, 90f);

        batch = new SpriteBatch();
        font = new BitmapFont();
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

        batch.begin();
        Vector3 originScreenPos = cam.project(new Vector3(0, 0, 0));
        Vector3 xScreenPos = cam.project(new Vector3(10, 0, 0));
        Vector3 yScreenPos = cam.project(new Vector3(0, 10, 0));
        Vector3 zScreenPos = cam.project(new Vector3(0, 0, 10));

        font.draw(batch, "0,0,0 (Origin)", originScreenPos.x, originScreenPos.y);
        font.draw(batch, "+X", xScreenPos.x, xScreenPos.y);
        font.draw(batch, "+Y", yScreenPos.x, yScreenPos.y);
        font.draw(batch, "+Z (Forward)", zScreenPos.x, zScreenPos.y);

        batch.end();
    }

    @Override
    public void dispose() {
        modelBatch.dispose();
        batch.dispose();
        font.dispose();
    }
}