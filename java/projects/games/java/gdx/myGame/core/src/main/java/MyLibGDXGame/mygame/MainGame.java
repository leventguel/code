package MyLibGDXGame.mygame;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.Input;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.Texture;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;

public class MainGame extends ApplicationAdapter {
    private SpriteBatch batch;
    private Texture img;
    private float x = 50; // Initial X position
    private float y = 50; // Initial Y position
    private float speed = 200; // Speed in pixels per second

    @Override
    public void create() {
    	Gdx.input.setInputProcessor(null);
        batch = new SpriteBatch();
        img = new Texture("libgdx.png"); // This acts as our "player"
    }

    @Override
    public void render() {
        float delta = Gdx.graphics.getDeltaTime(); // Time between frames

        // Movement logic
        if (Gdx.input.isKeyPressed(Input.Keys.LEFT)) 
        { 
        	System.out.println("Left key pressed");
        	x -= speed * delta;
        }
        
        if (Gdx.input.isKeyPressed(Input.Keys.RIGHT)) 
        {
        	System.out.println("Right key pressed");
        	x += speed * delta;
        }
        
        if (Gdx.input.isKeyPressed(Input.Keys.UP)) 
        {
        	System.out.println("Up key pressed");
        	y += speed * delta;
        }
        
        if (Gdx.input.isKeyPressed(Input.Keys.DOWN)) 
        {
        	System.out.println("Down key pressed");
        	y -= speed * delta;
        }

        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT); // Clears screen
        batch.begin();
        batch.draw(img, x, y); // Draws the moving image
        batch.end();
    }

    @Override
    public void dispose() {
        batch.dispose();
        img.dispose();
    }
}