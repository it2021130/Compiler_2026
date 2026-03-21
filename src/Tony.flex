package tony.lexer;
import java_cup.runtime.*;

%%

%class Lexer
%unicode
%line
%column
%cup

%{
  private int commentLevel = 0;
%}
//regular expressions
Identifier = [a-zA-Z][a-zA-Z0-0_?]*
Integer    = [0-9]+
Whitespace = [ \t\r\n]+

%state COMMENT

%%








<YYINITIAL> {
  /// ta Keywords
  "def"      { return new Symbol(sym.DEF); }
  "int"      { return new Symbol(sym.INT); }
  "ref"      { return new Symbol(sym.REF); }
  "if"       { return new Symbol(sym.IF); }

        /// Τελεστές

        "+"        { return new Symbol(sym.PLUS); }
        "-"        { return new Symbol(sym.MINUS); }
        "*"        { return new Symbol(sym.TIMES); }
        "/"        { return new Symbol(sym.DIVIDE); }
        "#"        { return new Symbol(sym.HASH); }
        "="        { return new Symbol(sym.EQ); }
        "<>"       { return new Symbol(sym.NEQ); }
        "<"        { return new Symbol(sym.LT); }
        ">"        { return new Symbol(sym.GT); }
        "<="       { return new Symbol(sym.LEQ); }
        ">="       { return new Symbol(sym.GEQ); }

        /* Διαχωριστές (Separators) */
        "("        { return new Symbol(sym.LPAREN); }
        ")"        { return new Symbol(sym.RPAREN); }
        "["        { return new Symbol(sym.LBRACKET); }
        "]"        { return new Symbol(sym.RBRACKET); }
        ","        { return new Symbol(sym.COMMA); }
        ";"        { return new Symbol(sym.SEMICOLON); }
        ":"        { return new Symbol(sym.COLON); }
        ":="       { return new Symbol(sym.ASSIGN); }




  ///// Identifiers & Constants
  {Identifier} { return new Symbol(sym.ID, yytext()); }
  {Integer}    { return new Symbol(sym.INT_CONST, Integer.parseInt(yytext())); }

  "%"[^\r\n]* { /* Ignore */ }
  "<*"         { commentLevel = 1; yybegin(COMMENT); }

  {Whitespace} { /* Ignore */ }
}

<COMMENT> {
  "<*"         { commentLevel++; }
  "*>"         { if (--commentLevel == 0) yybegin(YYINITIAL); }
  [^*<]+       { /* Ignore */ }
  "*"          { /* Ignore */ }
  "<"          { /* Ignore */ }
  <<EOF>>      { throw new Error("Unclosed comment at end of file"); }
}

[^]            { throw new Error("Illegal character <"+yytext()+">"); }