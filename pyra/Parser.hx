package;

/**
 * The parser is responsible for taking the tokens created by the lexer and creating an AST or "Abstract Syntax Tree".
 */
class Parser {
    /**
     * Creates a new parser.
     */
    public function new():Void {}

    /**
     * Takes a code string to feed into the lexer to get its tokens, and then uses that to make an AST.
     * @param code 
     */
    public function parse(code: String):Void {}
}