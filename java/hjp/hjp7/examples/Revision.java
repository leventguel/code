import java.lang.annotation.Target;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

// Diese Annotation ist auf Klassen und Methoden beschränkt
@Target({ElementType.TYPE, ElementType.METHOD})

// Die Information soll auch zur Laufzeit zur Verfügung stehen
@Retention(RetentionPolicy.RUNTIME)
public @interface Revision
{
  int id();
  String name();
  String vorname();
  String notizen() default "";
}