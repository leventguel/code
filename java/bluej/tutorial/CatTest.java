
import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * Die Test-Klasse CatTest.
 *
 * @author  (Ihr Name)
 * @version (eine Versionsnummer oder ein Datum)
 */
public class CatTest
{
  /**
   * Konstruktor fuer die Test-Klasse CatTest
   */
  public CatTest()
  {
  }

  /**
   *  Setzt das Testgerüst fuer den Test.
   *
   * Wird vor jeder Testfall-Methode aufgerufen.
   */
  @BeforeEach
  public void setUp()
  {
  }

  /**
   * Gibt das Testgerüst wieder frei.
   *
   * Wird nach jeder Testfall-Methode aufgerufen.
   */
  @AfterEach
  public void tearDown()
  {
  }

  @Test
  public void isHappy()
  {
    Cat cat1 = new Cat();
    assertEquals(false, cat1.isHappy());
    cat1.feed();
    assertEquals(true, cat1.isHappy());
  }
}

