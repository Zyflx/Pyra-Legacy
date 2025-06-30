package;

class Main {
    public static function main():Void {
        final lexer: Lexer = new Lexer();

        Sys.print('pyra > ');
        final code: String = Sys.stdin().readLine().toString();

        for(token in lexer.tokenize(code)) {
            Sys.println(token.toString());
        }

        Sys.exit(0);
    }
}