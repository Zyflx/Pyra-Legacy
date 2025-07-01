package error;

/**
 * Enum which denotes error types.
 */
enum ErrorType {
    INVALID_CHARACTER_ERROR;
    SYNTAX_ERROR;
}

/**
 * Typedef which contains info on a error.
 */
typedef ErrorDetails = {
    file: String,
    line: Int,
    pos: Int,
    text: String
}

/**
 * The Error class is responsible for handling problems within a script.
 */
class Error {
    /**
     * The type of the error.
     */
    public var type: ErrorType;

    /**
     * The details of the error.
     */
    public var details: ErrorDetails;

    /**
     * Creates an error exception.
     */
    public function new(type: ErrorType, details: ErrorDetails = null):Void {
        this.type = type;
        this.details = details;
    }
    
    /**
     * Formats the error into a neat string for printing.
     * @return String
     */
    inline private function toString():String {
        return '[${details.file}.pyra | Line ${details.line} | Position ${details.pos}]: $type: ${details.text}';
    }
}