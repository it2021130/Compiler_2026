package tony;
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
  //Τις λέξεις κλειδιά, οι οποίες είναι οι παρακάτω:

    "def"   {return new Symbol(sym.DEF);}
    "return"   {return new Symbol(sym.RETURN);}

    "and"  {return new Symbol(sym.AND);}
    "or"  {return new Symbol(sym.OR);}
    "not"  {return new Symbol(sym.NOT);}

    "for"  {return new Symbol(sym.FOR);}
    "if"  {return new Symbol(sym.IF);}
    "else"  {return new Symbol(sym.ELSE);}
    "elsif"  {return new Symbol(sym.ELSIF);}

    "bool"  {return new Symbol(sym.BOOL);}
    "char"  {return new Symbol(sym.CHAR);}
    "int"  {return new Symbol(sym.INT);}

    "true"  {return new Symbol(sym.TRUE);}
    "false"  {return new Symbol(sym.FALSE);}

    "decl"  {return new Symbol(sym.DECL);}
    "exit"  {return new Symbol(sym.EXIT);}
    "list"  {return new Symbol(sym.LIST);}
    "mod"  {return new Symbol(sym.MOD);}
    "new"  {return new Symbol(sym.NEW);}
    "nil"  {return new Symbol(sym.NIL);}
    "nil?"  {return new Symbol(sym.NIL?);}
    "ref"  {return new Symbol(sym.REF);}
    "skip"  {return new Symbol(sym.SKIP);}
    "tail"  {return new Symbol(sym.TAIL);}
    "head"  {return new Symbol(sym.HEAD);}






        /// συμβολικούς τελεστές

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
/*
Ακολουθίες διαφυγής (escape sequences).
 */
<COMMENT> {
  "<*"         { commentLevel++; }
  "*>"         { if (--commentLevel == 0) yybegin(YYINITIAL); }
//<YYINITIAL>: Είναι η βασική "κατάσταση" του Lexer. Σημαίνει "διάβασε το πρόγραμμα κανονικά".

  [^*<]+       { /* Ignore */ }
  "*"          { /* Ignore */ }
  "<"          { /* Ignore */ }
  <<EOF>>      { throw new Error("Unclosed comment at end of file"); }
}

[^]            { throw new Error("Illegal character <"+yytext()+">"); }