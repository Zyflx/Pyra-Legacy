package;

import error.Error;
import error.Position;
import Token.TokenType;

/**
 * The lexer is an object which takes a string of code and breaks it down into tokens.
 */
class Lexer {
	/**
	 * Map containing reserved keywords.
	 */
	private static final KEYWORDS: Map<String, TokenType> = [
		'var' => TokenType.VAR,
		'func' => TokenType.FUNCTION
	];

	/**
	 * Regex which signifies any number between 0 and 9.
	 * Also supports hex codes, binary, and leading + or -
	 */
	private static final NUMBER_REGEX: EReg = ~/^[+-]?(?:0x[0-9a-fA-F]+|0b[01]+|\d+|\d*\.\d+)$/;

	/**
	 * Regex which signifies the letters of the alphabet.
	 */
	private static final LETTER_REGEX: EReg = ~/^[a-zA-Z]$/;

	/**
	 * Creates a new lexer.
	 */
	public function new():Void {}

	/**
	 * Takes a string of code and breaks it down into tokens.
	 * @param code 
	 * @return Array<Token>
	 */
	public function tokenize(code: String):Array<Token> {
		final tokens: Array<Token> = [];
		final characters: Array<String> = code.split('');

		// Stop the tokenization process if there are no characters.
		if(characters.length == 0) return tokens;

		final pos: Position = new Position();
		var character: String = characters[pos.index];

		/**
		 * Advances to the next character.
		 */
		function next():Void {
			pos.increment(character);
			character = characters[pos.index];
		}

		/**
		 * Tokenizes a character and then moves to the next character (if specified).
		 * @param type 
		 * @param value 
		 * @param advance 
		 */
		function tokenizeCharacter(type: TokenType, value: String = '', advance: Bool = true):Void {
			tokens.push(new Token(type, value));
			if(advance) next();
		}

		// make sure the position doesnt exceed the characters list size
		while(pos.index < characters.length) {
			switch(character) {
				case '+', '-', '*', '/', '%': // Operators
					tokenizeCharacter(TokenType.OPERATOR(character), character);
				case '(': // Left parenthesis
					tokenizeCharacter(TokenType.L_PAREN, character);
				case ')': // Right parenthesis
					tokenizeCharacter(TokenType.R_PAREN, character);
				default:
					if(whitespace(character)) { // Skip whitespace characters
						next();
					} else if (number(character)) { // Numbers
						var num: String = '';

						// Make sure the character is still a number for the duration of the loop
						while(number(character)) {
							num += character;
							next();
						}

						// There is no need to move to the next character after tokenization here
						// as we've already reached the end of the number
						tokenizeCharacter(TokenType.NUMBER, num, false);
					} else { // Could not tokenize character, it is invalid.
						throw new Error(ErrorType.INVALID_CHARACTER_ERROR, {file: 'file', line: pos.line, pos: pos.index, text: 'Invalid Character \'$character\''});
						break;
					}
			}
		}

		// We've reached the end of the code which is known as "End of File" or EOF for short.
		tokens.push(new Token(TokenType.EOF));
		return tokens;
	}

	/**
	 * Checks if a character string is whitespace.
	 * @param str 
	 * @return Bool
	 */
	inline private function whitespace(str: String):Bool {
		return str == ' ' || str == '\n' || str == '\t';
	}

	/**
	 * Checks if a character string is a number.
	 * @param str 
	 * @return Bool
	 */
	inline private function number(str: String):Bool {
		return NUMBER_REGEX.match(str);
	}
}