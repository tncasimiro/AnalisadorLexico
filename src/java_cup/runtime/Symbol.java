package java_cup.runtime;

public class Symbol {
    public int sym;
    public Object value;
    public int left;
    public int right;

    public Symbol(int sym, Object value) {
        this.sym = sym;
        this.value = value;
    }

    public Symbol(int sym) {
        this(sym, null);
    }

    @Override
    public String toString() {
        return "Symbol(" + sym + ", " + value + ")";
    }
}
