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

package Basic3DTest.Pack;

import com.badlogic.gdx.ApplicationListener;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.Input;
import com.badlogic.gdx.graphics.Color;
import com.badlogic.gdx.graphics.PerspectiveCamera;
import com.badlogic.gdx.graphics.VertexAttributes.Usage;
import com.badlogic.gdx.graphics.g3d.Environment;
import com.badlogic.gdx.graphics.g3d.Model;
import com.badlogic.gdx.graphics.g3d.ModelBatch;
import com.badlogic.gdx.graphics.g3d.ModelInstance;
import com.badlogic.gdx.graphics.g3d.attributes.ColorAttribute;
import com.badlogic.gdx.graphics.g3d.environment.DirectionalLight;
import com.badlogic.gdx.graphics.g3d.environment.PointLight;
import com.badlogic.gdx.graphics.g3d.Material;
import com.badlogic.gdx.graphics.g3d.utils.CameraInputController;
import com.badlogic.gdx.graphics.g3d.utils.ModelBuilder;

import com.badlogic.gdx.files.FileHandle;

import com.badlogic.gdx.math.Matrix4;
import com.badlogic.gdx.math.Vector3;
import com.badlogic.gdx.graphics.g3d.Shader;
import com.badlogic.gdx.graphics.g3d.shaders.DefaultShader;
import com.badlogic.gdx.graphics.g3d.shaders.DefaultShader.Config;
import com.badlogic.gdx.graphics.g3d.utils.DefaultShaderProvider;
import com.badlogic.gdx.graphics.glutils.ShaderProgram;

import com.badlogic.gdx.math.Quaternion;

import com.badlogic.gdx.graphics.g3d.model.Node;
import com.badlogic.gdx.graphics.g3d.model.NodePart;
import com.badlogic.gdx.graphics.g3d.Renderable;

/**
 * See: http://blog.xoppa.com/basic-3d-using-libgdx-2/
 * 
 * @author Xoppa
 */
public class Basic3DTest implements ApplicationListener {
	public Environment environment;
	public PerspectiveCamera cam;
	public CameraInputController camController;
	public ModelBatch modelBatch;
	public Model model;
	public ModelInstance instance;
	public PointLight pointLight; // Change from DirectionalLight to PointLight
	public DirectionalLight dirLight;
	public ShaderProgram shader;
	public Renderable renderable;

	private float cubeX = 0;
	private float cubeY = 0;
	private float cubeZ = 0;
	private float speed = 5f; // Adjust speed if needed
	
	private float time = 0; // Define outside render()

	@Override
	public void create() {
		environment = new Environment();
		environment.set(new ColorAttribute(ColorAttribute.AmbientLight, 0.4f, 0.4f, 0.4f, 1f));

		cam = new PerspectiveCamera(67, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
		cam.position.set(0f, 0f, 20f);
		cam.lookAt(0, 0, 0);
		cam.near = 1f;
		cam.far = 1000f;
		cam.update();

		//String vert = Gdx.files.internal("shaders/vertex.glsl").readString().trim();
	    //String frag = Gdx.files.internal("shaders/fragment.glsl").readString().trim();
	    //System.out.println("Vertex Shader: " + vert);
	    //System.out.println("Fragment shader: " + frag);
	    
	    //ShaderProgram shader = new ShaderProgram(vert, frag);
	    //System.out.println("Shader Program Log: " + shader.getLog());
	    
	    //DefaultShader.Config config = new DefaultShader.Config(vert, frag);
	    //config.numPointLights = 1;

		//modelBatch = new ModelBatch(new DefaultShaderProvider(config));
		
		modelBatch = new ModelBatch();

		ModelBuilder modelBuilder = new ModelBuilder();
		model = modelBuilder.createBox(5f, 5f, 5f, new Material(ColorAttribute.createDiffuse(Color.GREEN)),
				Usage.Position | Usage.Normal);
		instance = new ModelInstance(model);
		
		// Initialize PointLight (position, color, intensity)
		// Point light from right
		// x is from left to right
		//pointLight = new PointLight().set(1f, 1f, 1f, 20f, 0f, 0f, 100f);
		//environment.add(pointLight); // Add it to the environment
		
		// direction light from right
		// x is from right to left
		dirLight = new DirectionalLight().set(1f, 1f, 1f, -1f, 0f, 0f);
		environment.add(dirLight);

		camController = new CameraInputController(cam);
		Gdx.input.setInputProcessor(camController);
	}

	@Override
	public void render() {

		Gdx.gl.glViewport(0, 0, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
		Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT | GL20.GL_DEPTH_BUFFER_BIT);
		
		camController.update();
		
		//light from right shining to left
		//dirLight.set(1f, 1f, 1f, -1f, 0f, 0f); // Ensure it stays fixed

		float delta = Gdx.graphics.getDeltaTime(); // Time between frames
		
		//dirLight.set(1f, 1f, 1f, (float) Math.sin(time), -1f, (float) Math.cos(time));

	    // Update directional light
	    //dirLight.set(1f, 1f, 1f, lightPosition.x, lightPosition.y, lightPosition.z);

		// Movement logic
		if (Gdx.input.isKeyPressed(Input.Keys.LEFT)) {
			System.out.println("Left key pressed");
			cubeX -= speed * delta;
		}

		if (Gdx.input.isKeyPressed(Input.Keys.RIGHT)) {
			System.out.println("Right key pressed");
			cubeX += speed * delta;
		}

		if (Gdx.input.isKeyPressed(Input.Keys.UP)) {
			System.out.println("Up key pressed");
			cubeY += speed * delta;
		}

		if (Gdx.input.isKeyPressed(Input.Keys.DOWN)) {
			System.out.println("Down key pressed");
			cubeY -= speed * delta;
		}

		if (Gdx.input.isKeyPressed(Input.Keys.ENTER)) {
			System.out.println("Enter key pressed, recentering cube!");
			cubeX = 0;
			cubeY = 0;
			cubeZ = 0;
		}
		
		// For some flavor, lets spin our camera around the Y axis by 1 degree each time render is called

	    //cam.rotateAround(Vector3.Zero, new Vector3(0,1,0),1f);
	      
	    cam.update();

		modelBatch.begin(cam);
		modelBatch.render(instance, environment);
		modelBatch.end();
	}

	@Override
	public void dispose() {
		modelBatch.dispose();
		model.dispose();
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