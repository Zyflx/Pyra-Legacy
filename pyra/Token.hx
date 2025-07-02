package;

/**
 * Enum which denotes the different type of tokens.
 */
enum TokenType {
	EOF;
	VAR;
	IDENTIFIER;
	OPERATOR(op: String);
	FUNCTION;
	EQUALS;
	NUMBER;
	L_PAREN;
	R_PAREN;
}

/**
 * A "token" is an object which represents a piece of code.
 * For example, 34 would be a number token.
 */
class Token {
	/**
	 * The type of this token.
	 */
	public var type: TokenType;

	/**
	 * The value of this token.
	 */
	public var value: String;

	/**
	 * Creates a new token.
	 * @param type 
	 * @param value 
	 */
	public function new(type: TokenType, value: String = ''):Void {
		this.type = type;
		this.value = value;
	}

	/**
	 * Formats the info of this token into a neat string for printing.
	 * @return String
	 */
	inline public function toString():String {
		return 'Token(Type: $type${value != '' ? ', Value: $value' : ''})';
	}
}