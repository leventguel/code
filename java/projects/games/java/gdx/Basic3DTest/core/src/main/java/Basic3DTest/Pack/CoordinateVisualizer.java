package Basic3DTest.Pack;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.Input;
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
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;
import com.badlogic.gdx.math.Matrix4;
import com.badlogic.gdx.math.Quaternion;
import com.badlogic.gdx.math.Vector3;
import com.badlogic.gdx.graphics.g3d.utils.CameraInputController;

public class CoordinateVisualizer extends ApplicationAdapter {
    private PerspectiveCamera cam;
    private ModelBatch modelBatch;
    private ModelInstance xAxis, yAxis, zAxis;
    private SpriteBatch batch;
    private BitmapFont font;
    private Quaternion rotation;
    private CameraInputController camController;
    private Vector3 orientation;
    
    // New method for setting up the camera
    private void initializeCamera() {
        rotation = new Quaternion();
        rotation.set(Vector3.X, 0); // Ensure a neutral quaternion start      
        cam.position.set(1f, 1f, 20f);
        cam.lookAt(0f, 0f, 0f);
        cam.update();
    }

    @Override
    public void create() {
        cam = new PerspectiveCamera(67, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
        initializeCamera(); // ✅ Now initializes the camera separately
        
        cam.position.set(1f, 1f, 20f);
        cam.lookAt(0f, 0f, 0f);
        cam.near = 0.1f;
        cam.far = 100f;
        cam.update();

        modelBatch = new ModelBatch();
        ModelBuilder modelBuilder = new ModelBuilder();

        // X-axis (Red)
        modelBuilder.begin();
        Material redMaterial = new Material(ColorAttribute.createDiffuse(1, 0, 0, 1));
        MeshPartBuilder builderX = modelBuilder.part("x-axis", GL20.GL_LINES, VertexAttributes.Usage.Position, redMaterial);
        builderX.setColor(Color.RED);
        builderX.line(-10f, 0f, 0f, 10f, 0f, 0f);
        builderX.triangle(new Vector3(10f, 0.3f, 0f), new Vector3(10f, -0.3f, 0f), new Vector3(10.5f, 0f, 0f));
        xAxis = new ModelInstance(modelBuilder.end());

        // Y-axis (Green)
        modelBuilder.begin();
        Material greenMaterial = new Material(ColorAttribute.createDiffuse(0, 1, 0, 1));
        MeshPartBuilder builderY = modelBuilder.part("y-axis", GL20.GL_LINES, VertexAttributes.Usage.Position, greenMaterial);
        builderY.setColor(Color.GREEN);
        builderY.line(0f, -10f, 0f, 0f, 10f, 0f);
        builderY.triangle(new Vector3(0.3f, 10f, 0f), new Vector3(-0.3f, 10f, 0f), new Vector3(0f, 10.5f, 0f));
        yAxis = new ModelInstance(modelBuilder.end());

        // Z-axis (Blue)
        modelBuilder.begin();
        Material blueMaterial = new Material(ColorAttribute.createDiffuse(0, 0, 1, 1));
        MeshPartBuilder builderZ = modelBuilder.part("z-axis", GL20.GL_LINES, VertexAttributes.Usage.Position, blueMaterial);
        builderZ.setColor(Color.BLUE);
        builderZ.line(0f, 0f, -10f, 0f, 0f, 10f);
        builderZ.triangle(new Vector3(0f, 0.3f, 10f), new Vector3(0f, -0.3f, 10f), new Vector3(0f, 0f, 10.5f));
        zAxis = new ModelInstance(modelBuilder.end());

        batch = new SpriteBatch();
        font = new BitmapFont();
    }

    @Override
    public void render() {
        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT | GL20.GL_DEPTH_BUFFER_BIT);
        
        if (Gdx.input.isTouched()) {  
            float sensitivity = 2.0f;

            // Independent quaternion rotations for each axis
            Quaternion qX = new Quaternion(Vector3.X, -Gdx.input.getDeltaY() * 0.1f * sensitivity);
            Quaternion qY = new Quaternion(Vector3.Y, -Gdx.input.getDeltaX() * 0.1f * sensitivity);

            // Apply independent rotations in the correct order
            rotation = new Quaternion().set(qY).mul(qX).nor();
            //rotation.mul(qX).mul(qY).nor();  // ✅ Apply gradual rotation instead of resetting
            //rotation.mul(qX).nor();
            cam.direction.set(Vector3.Z).mul(rotation).nor(); // Only affect orientation  
            
            //rotation.mul(qY).nor();
            //cam.direction.set(Vector3.Z).mul(rotation).nor(); // Only affect orientation
            
            cam.position.set(1f, 1f, 20f).mul(rotation);
            cam.lookAt(0f, 0f, 0f);
            cam.update();
        }
        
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