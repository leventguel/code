/*******************************************************************************
 * Copyright 2011 See AUTHORS file.
 * 
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * 
 *   http://www.apache.org/licenses/LICENSE-2.0
 * 
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 ******************************************************************************/

package shaders;

import com.badlogic.gdx.ApplicationListener;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.Input;
import com.badlogic.gdx.graphics.Color;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.PerspectiveCamera;
import com.badlogic.gdx.graphics.VertexAttributes.Usage;
import com.badlogic.gdx.graphics.g3d.Environment;
import com.badlogic.gdx.graphics.g3d.Model;
import com.badlogic.gdx.graphics.g3d.ModelBatch;
import com.badlogic.gdx.graphics.g3d.ModelInstance;
import com.badlogic.gdx.graphics.g3d.attributes.ColorAttribute;
import com.badlogic.gdx.graphics.g3d.environment.DirectionalLight;
import com.badlogic.gdx.graphics.g3d.Material;
import com.badlogic.gdx.graphics.g3d.utils.CameraInputController;
import com.badlogic.gdx.graphics.g3d.utils.ModelBuilder;
import com.badlogic.gdx.graphics.g3d.environment.PointLight;
import com.badlogic.gdx.graphics.glutils.ShaderProgram;
import com.badlogic.gdx.files.FileHandle;
import com.badlogic.gdx.math.Vector3;

/**
 * See: http://blog.xoppa.com/basic-3d-using-libgdx-2/
 * @author Xoppa
 */
public class Basic3DTest implements ApplicationListener {
	public Environment environment;
	public PerspectiveCamera cam;
	public CameraInputController camController;
	public ModelBatch modelBatch;
	public Model model;
	public ModelInstance instance;
	public PointLight pointLight;  // Change from DirectionalLight to PointLight
	
	private float cubeX = 0;
	private float cubeY = 0;
	private float cubeZ = 0;
	private float speed = 5f; // Adjust speed if needed
	
	private ShaderProgram shader;
	
	@Override
	public void create() {
		environment = new Environment();
		environment.set(new ColorAttribute(ColorAttribute.AmbientLight, 0.4f, 0.4f, 0.4f, 1f));
		
		cam = new PerspectiveCamera(67, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
		cam.position.set(10f, 10f, 10f);
		cam.lookAt(0,0,0);
		cam.near = 1f;
		cam.far = 300f;
		cam.update();
		
        modelBatch = new ModelBatch();
        
        ModelBuilder modelBuilder = new ModelBuilder();
        model = modelBuilder.createBox(5f, 5f, 5f, 
            new Material(ColorAttribute.createDiffuse(Color.GREEN)),
            Usage.Position | Usage.Normal);        
        instance = new ModelInstance(model);
        
        // Initialize PointLight (position, color, intensity)
        pointLight = new PointLight().set(1f, 1f, 1f, 5f, 10f, 5f, 100f);
        environment.add(pointLight); // Add it to the environment
        
        camController = new CameraInputController(cam);
        Gdx.input.setInputProcessor(camController);
        
     // Initialize Shader
        shader = new ShaderProgram(
            Gdx.files.internal("shaders/vertex.glsl"),
            Gdx.files.internal("shaders/fragment.glsl")
        );

        if (!shader.isCompiled()) {
            System.out.println("Shader Compilation Failed:\n" + shader.getLog());
        }

	}

	@Override
	public void render() {
		pointLight.set(1f, 1f, 1f, 5f, 10f, 5f, 100f); // Ensure it stays fixed
		camController.update();
		
		float delta = Gdx.graphics.getDeltaTime(); // Time between frames

		// Movement logic
        if (Gdx.input.isKeyPressed(Input.Keys.LEFT)) 
        { 
        	System.out.println("Left key pressed");
        	cubeX -= speed * delta;
        }
        
        if (Gdx.input.isKeyPressed(Input.Keys.RIGHT)) 
        {
        	System.out.println("Right key pressed");
        	cubeX += speed * delta;
        }
        
        if (Gdx.input.isKeyPressed(Input.Keys.UP)) 
        {
        	System.out.println("Up key pressed");
        	cubeY += speed * delta;
        }
        
        if (Gdx.input.isKeyPressed(Input.Keys.DOWN)) 
        {
        	System.out.println("Down key pressed");
        	cubeY -= speed * delta;
        }
        
        if (Gdx.input.isKeyPressed(Input.Keys.ENTER)) 
        {
        	System.out.println("Enter key pressed, recentering cube!");
        	cubeX = 0;
        	cubeY = 0;
        	cubeZ = 0;
        }
        
        // Apply movement to the cube
        instance.transform.setToTranslation(cubeX, cubeY, cubeZ);
        instance.calculateTransforms(); // Make sure transformations update shading correctly
		
        Gdx.gl.glViewport(0, 0, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT | GL20.GL_DEPTH_BUFFER_BIT);
        
        shader.bind();
        shader.setUniformf("u_lightDirection", new Vector3(-1f, -1f, -1f));
        shader.setUniformf("u_lightColor", new Vector3(1f, 1f, 1f));
        shader.setUniformf("u_objectColor", new Vector3(0f, 1f, 0f)); // Green
        
        modelBatch.begin(cam);  
        modelBatch.render(instance, environment);
        modelBatch.end();        
	}
	
	@Override
	public void dispose() {
		modelBatch.dispose();
		model.dispose();
		shader.dispose();
	}

	@Override
	public void resize(int width, int height) {
	}

	@Override
	public void pause() {
	}

	@Override
	public void resume() {
	}
}