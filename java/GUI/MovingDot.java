package GUI;

import java.awt.Graphics;

import javax.swing.JFrame;
import javax.swing.JPanel;

public class MovingDot extends JPanel {
				
    public static void main(String[] args) {
	JFrame frame = new JFrame("Moving dot");
	frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
								
	frame.setVisible(true);
								
								
    }
				
    public void paint(Graphics g) {
	g.drawRect(100, 100, 50, 50);
								
    }
				
}
