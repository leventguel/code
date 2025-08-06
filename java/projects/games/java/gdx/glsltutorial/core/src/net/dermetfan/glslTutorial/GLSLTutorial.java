package net.dermetfan.glslTutorial;

import net.dermetfan.glslTutorial.screens.GameScreen;

import com.badlogic.gdx.Game;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.Input.Keys;

public class GLSLTutorial extends Game {

	@Override
	public void render() {
		super.render();
		if(Gdx.input.isKeyPressed(Keys.R)) {
			getScreen().show();
			getScreen().resize(Gdx.graphics.getWidth(), Gdx.graphics.getHeight());
		}
	}

	@Override
	public void create() {
		setScreen(new GameScreen());
	}

	@Override
	public void resize(int width, int height) {
		super.resize(width, height);
	}

	@Override
	public void pause() {
		super.pause();
	}

	@Override
	public void resume() {
		super.resume();
	}

	@Override
	public void dispose() {
		super.dispose();
	}

}
