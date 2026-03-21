import tony.lexer.Lexer;
import tony.parser.sym;
import java_cup.runtime.Symbol;
import java.io.FileReader;

public class Main {
    public static void main(String[] args) {
        try {
            // Δοκιμάζουμε τον Lexer με ένα αρχείο εισόδου
            Lexer lexer = new Lexer(new FileReader("test.tony"));
            Symbol s;
            do {
                s = lexer.next_token();
                System.out.println("Token: " + s.sym + " Value: " + s.value);
            } while (s.sym != sym.EOF);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}