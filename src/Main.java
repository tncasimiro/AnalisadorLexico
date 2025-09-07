import java.io.FileReader;
import java.io.IOException;
import java_cup.runtime.Symbol;

public class Main {
    public static void main(String[] args) throws IOException {
        try (FileReader fr = new FileReader("entrada.txt")) {
            Scanner scanner = new Scanner(fr);
            Symbol token;

            while (true) {
                token = scanner.next_token();
                if (token.sym == Tokens.EOF) {
                    System.out.println("Fim do arquivo.");
                    break;
                }
                System.out.println("Token: " + token.sym + " Valor: " + token.value);
            }
        }
    }
}
