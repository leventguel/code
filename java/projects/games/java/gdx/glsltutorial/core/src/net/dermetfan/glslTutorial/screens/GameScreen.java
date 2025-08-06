package net.dermetfan.glslTutorial.screens;

import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.Input;
import com.badlogic.gdx.InputAdapter;
import com.badlogic.gdx.InputProcessor;
import com.badlogic.gdx.Screen;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.OrthographicCamera;
import com.badlogic.gdx.graphics.glutils.ShaderProgram;
import com.badlogic.gdx.maps.tiled.TiledMap;
import com.badlogic.gdx.maps.tiled.TmxMapLoader;
import com.badlogic.gdx.maps.tiled.renderers.OrthogonalTiledMapRenderer;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;


public class GameScreen extends InputAdapter implements Screen {

	private OrthogonalTiledMapRenderer renderer;
	private OrthographicCamera camera;
	private ShaderProgram shader;
	private SpriteBatch batch = new SpriteBatch();

	@Override
	public void show() {
		Gdx.gl.glClearColor(0, 0, 0, 1);
		Gdx.input.setInputProcessor(this);

		TiledMap map = new TmxMapLoader().load("map.tmx");
		renderer = new OrthogonalTiledMapRenderer(map);
		camera = new OrthographicCamera();
		camera.position.set(Gdx.graphics.getWidth() / 4, Gdx.graphics.getHeight() / 4, 0);
		camera.zoom = .5f;

		ShaderProgram.pedantic = false;
		shader = new ShaderProgram(Gdx.files.internal("shaders/invert.vsh"), Gdx.files.internal("shaders/invert.fsh"));
		if(!shader.isCompiled())
			System.out.println(shader.getLog());
		renderer.getBatch().setShader(shader);
	}

	@Override
	public void render(float delta) {
		Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT);
		
		if (Gdx.input.isKeyPressed(Input.Keys.PLUS) || Gdx.input.isKeyPressed(Input.Keys.EQUALS)) {
	        camera.zoom -= 0.01f; // Zoom in
	    }
	    if (Gdx.input.isKeyPressed(Input.Keys.MINUS)) {
	        camera.zoom += 0.01f; // Zoom out
	    }
		
		System.out.println("Shader log: " + shader.getLog());
		System.out.println("Shader isCompiled(): " + shader.isCompiled());
		System.out.println("Active shader: " + batch.getShader());
		camera.update();
		
		renderer.setView(camera);
		renderer.render();
	}

	@Override
	public void resize(int width, int height) {
		camera.viewportWidth = width;
		camera.viewportHeight = height;
		shader.begin();
		shader.setUniformf("u_resolution", width, height);
		shader.end();
	}

	@Override
	public boolean touchDragged(int screenX, int screenY, int pointer) {
		camera.position.x -= Gdx.input.getDeltaX() * camera.zoom;
		camera.position.y += Gdx.input.getDeltaY() * camera.zoom;
		return true;
	}

	public boolean scrolled(int amount) {
		camera.zoom += amount / 25f;
		return true;
	}

	@Override
	public void hide() {
		dispose();
	}

	@Override
	public void pause() {}

	@Override
	public void resume() {}

	@Override
	public void dispose() {
		renderer.getMap().dispose();
		renderer.dispose();
	}

}
