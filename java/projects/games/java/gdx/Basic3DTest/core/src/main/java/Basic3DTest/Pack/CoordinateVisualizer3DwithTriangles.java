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
import com.badlogic.gdx.graphics.VertexAttributes;
import com.badlogic.gdx.graphics.Color;
import com.badlogic.gdx.graphics.g3d.Material;
import com.badlogic.gdx.graphics.g3d.attributes.ColorAttribute;
import com.badlogic.gdx.graphics.g3d.utils.CameraInputController;
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;
import com.badlogic.gdx.math.Vector3;

public class CoordinateVisualizer3DwithTriangles extends ApplicationAdapter {
    private PerspectiveCamera cam;
    private CameraInputController camController;
    private ModelBatch modelBatch;
    private ModelInstance xAxis, yAxis, zAxis;
    private SpriteBatch batch;
    private BitmapFont font;
    private static final float AXIS_THICKNESS = 0.2f;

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

        // Create X-axis (Red) with thickness
        modelBuilder.begin();
        Material redMaterial = new Material(ColorAttribute.createDiffuse(1, 0, 0, 1));
        MeshPartBuilder builderX = modelBuilder.part("x-axis", GL20.GL_TRIANGLES, VertexAttributes.Usage.Position, redMaterial);
        builderX.setColor(Color.RED);
        
        builderX.rect(
        	    new Vector3(-10f, -AXIS_THICKNESS, 0f),  // Bottom-left
        	    new Vector3(10f, -AXIS_THICKNESS, 0f),   // Bottom-right
        	    new Vector3(10f, AXIS_THICKNESS, 0f),    // Top-right
        	    new Vector3(-10f, AXIS_THICKNESS, 0f),   // Top-left
        	    new Vector3(0f, 0f, 1f)                  // Normal vector (direction)
        	); // Creates a thick red X-axis
        
        Model xModel = modelBuilder.end();
        xAxis = new ModelInstance(xModel);

        // Create Y-axis (Green) with thickness
        modelBuilder.begin();
        Material greenMaterial = new Material(ColorAttribute.createDiffuse(0, 1, 0, 1));
        MeshPartBuilder builderY = modelBuilder.part("y-axis", GL20.GL_TRIANGLES, VertexAttributes.Usage.Position, greenMaterial);
        builderY.setColor(Color.GREEN);
        
        builderY.rect(
        	    new Vector3(-AXIS_THICKNESS, -10f, 0f),  // Bottom-left
        	    new Vector3(AXIS_THICKNESS, -10f, 0f),   // Bottom-right
        	    new Vector3(AXIS_THICKNESS, 10f, 0f),    // Top-right
        	    new Vector3(-AXIS_THICKNESS, 10f, 0f),   // Top-left
        	    new Vector3(0f, 0f, 1f)                  // Normal vector
        	); // Creates a thick green Y-axis
        
        Model yModel = modelBuilder.end();
        yAxis = new ModelInstance(yModel);

        // Create Z-axis (Blue) with thickness
        modelBuilder.begin();
        Material blueMaterial = new Material(ColorAttribute.createDiffuse(0, 0, 1, 1));
        MeshPartBuilder builderZ = modelBuilder.part("z-axis", GL20.GL_TRIANGLES, VertexAttributes.Usage.Position, blueMaterial);
        builderZ.setColor(Color.BLUE);
        
        builderZ.rect(
        	    new Vector3(-AXIS_THICKNESS, 0f, -10f),  // Back-left
        	    new Vector3(AXIS_THICKNESS, 0f, -10f),   // Back-right
        	    new Vector3(AXIS_THICKNESS, 0f, 10f),    // Front-right
        	    new Vector3(-AXIS_THICKNESS, 0f, 10f),   // Front-left
        	    new Vector3(0f, 1f, 0f)                  // Normal vector
        	); // Creates a thick blue Z-axis
        
        Model zModel = modelBuilder.end();
        zAxis = new ModelInstance(zModel);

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

        // Convert world coordinates to screen space for labels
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