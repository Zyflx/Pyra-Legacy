package error;

/**
 * Class which keeps track of the lexers current position in the code.
 * This information is also used in error outputs.
 */
class Position {
    /**
     * The current line in the file.
     */
    public var line: Int;

    /**
     * The current position in the file.
     */
    public var index: Int;

    /**
     * Creates a new position object.
     */
    public function new():Void {}

    /**
     * Increments the position and line number (if able to).
     * @param char
     */
    public function increment(char: String):Void {
        // Only increment the line number if the character is a "\n"
        if(char == '\n') line++;
        index++;
    }
}