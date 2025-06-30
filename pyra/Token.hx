package;

/**
 * Enum which denotes the different type of tokens.
 */
enum TokenType {
	VAR;
	IDENTIFIER;
	OPERATOR(op: String);
	FUNCTION;
	EQUALS;
	NUMBER;
	L_PARENTH;
	R_PARENTH;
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
	public var value: Dynamic;

	/**
	 * Creates a new token.
	 * @param type 
	 * @param value 
	 */
	public function new(type: TokenType, value: Dynamic = null):Void {
		this.type = type;
		this.value = value;
	}

	/**
	 * Formats the info of this token into a neat string for printing.
	 * @return String
	 */
	inline public function toString():String {
		return 'Token(Type: $type${value != null ? ', Value: $value' : ''})';
	}
}