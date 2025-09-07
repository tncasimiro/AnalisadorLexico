package java_cup.runtime;

import java.io.IOException;

public interface Scanner {
    public Symbol next_token() throws IOException;
}
