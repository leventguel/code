
/**
 * Write a description of class TossCoin here.
 *
 * Toss a coin 100 times and tabulate the
 * number of heads and the number of tails.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Random;

public class TossCoin
{
  public static void main(String args){
   int heads = 0;
   System.out.print("\n100 tosses: ");
   Random g = new Random();
   
   for (int i = 0; i < 100; i++){
     if(g.nextBoolean()) 
       heads++;
   System.out.println("\nHeads: " + heads
                      + "\nTails: " + (100-heads));
    }
  }
}