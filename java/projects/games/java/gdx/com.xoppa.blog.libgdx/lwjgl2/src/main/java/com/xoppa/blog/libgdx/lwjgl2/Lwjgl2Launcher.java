package com.xoppa.blog.libgdx.lwjgl2;

import com.badlogic.gdx.Files.FileType;
import com.badlogic.gdx.backends.lwjgl.LwjglApplication;
import com.badlogic.gdx.backends.lwjgl.LwjglApplicationConfiguration;
import com.xoppa.blog.libgdx.Main;
import com.xoppa.blog.libgdx.GameWindow;

/** Launches the desktop (LWJGL2) application. */
public class Lwjgl2Launcher {
    public static void main(String[] args) {
		createApplication(); // Runs LibGDX application
    }
    
    // This starts the LibGDX window
    //private static LwjglApplication createApplication() {
        //return new LwjglApplication(new Main(), getDefaultConfiguration());
    //}

    // This starts our Swing window
    private static GameWindow createApplication() {
      return new GameWindow();
    }
    
    private static LwjglApplicationConfiguration getDefaultConfiguration() {
        LwjglApplicationConfiguration configuration = new LwjglApplicationConfiguration();
        configuration.title = "com.xoppa.blog";
        configuration.width = 640;
        configuration.height = 480;
        
        //// This prevents a confusing error that would appear after exiting normally.
        configuration.forceExit = false;

        for (int size : new int[] { 128, 64, 32, 16 }) {
            configuration.addIcon("libgdx" + size + ".png", FileType.Internal);
        }
        return configuration;
    }
}