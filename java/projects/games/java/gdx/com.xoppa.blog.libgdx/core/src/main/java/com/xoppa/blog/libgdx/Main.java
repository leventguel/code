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

// This is an empty entry point for a LibGDX based window application.
// The LwjglLauncher is configured to only launch the GameWindow application.
// People wishing to get a second window should enable the static method in LwjglLauncher
// which is currently commented out.

package com.xoppa.blog.libgdx;

import java.awt.BorderLayout;
import java.awt.Container;
import java.awt.HeadlessException;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.KeyAdapter;
import java.awt.event.KeyEvent;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.awt.event.WindowAdapter;
import java.awt.event.WindowEvent;

import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTree;
import javax.swing.UIManager;
import javax.swing.tree.DefaultMutableTreeNode;
import javax.swing.tree.DefaultTreeSelectionModel;
import javax.swing.tree.TreeSelectionModel;

import com.badlogic.gdx.ApplicationListener;
import com.badlogic.gdx.backends.lwjgl.LwjglAWTCanvas;
import javax.swing.SwingUtilities;

public class Main implements ApplicationListener {
	
	@Override
    public void create() {
        // Initialize game resources here
    }

    @Override
    public void render() {
        // Game loop logic here
    }

    @Override
    public void dispose() {
        // Cleanup resources here
    }

    @Override
    public void resize(int width, int height) {
        // Handle resizing logic here
    }

    @Override
    public void pause() {
        // Handle pausing the game
    }

    @Override
    public void resume() {
        // Handle resuming the game
    }
}
