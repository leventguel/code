package example;

import javafx.application.Application;
import javafx.scene.Scene;
import javafx.scene.control.*;
import javafx.scene.input.KeyCode;
import javafx.scene.layout.*;
import javafx.stage.Stage;
import java.util.List;
import jdk.jshell.*;
public class VisualJShell extends Application {

    @Override
    public void start(Stage stage) {
        JShell shell = JShell.builder().build();
        TextField input = new TextField();
        ListView<String> results = new ListView<>();

        input.setOnKeyPressed(evt -> {
            if (evt.getCode().equals(KeyCode.ENTER)) {
                List<SnippetEvent> events = shell.eval(input.getText());
                events.stream().map(VisualJShell::convert).forEach(s -> results.getItems().add(s));
            }
        });

        BorderPane pane = new BorderPane();
        pane.setTop(new VBox(input));
        pane.setCenter(results);
        Scene scene = new Scene(pane);
        stage.setTitle("VisualJShell");
        stage.setScene(scene);
        stage.show();
    }

    private static String convert(SnippetEvent e) {
        return switch (e.snippet()) {
            case ExpressionSnippet expression -> String.join(" ", expression.typeName(), expression.name(), e.value());
            case ErroneousSnippet error -> String.join(" ", error.probableKind().name());
            case StatementSnippet statement -> String.join(" ", statement.kind().name(), e.value());
            case VarSnippet var -> String.join(" ", var.typeName(), var.name(), e.value());
            case PersistentSnippet persistent -> String.join(" ", persistent.name(), e.value());
            case Snippet generic -> String.join(" ", generic.kind().name(), generic.source());
        };
    }

    public static void main(String[] args) {
        launch();
    }
}