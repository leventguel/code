/*
 * <primary> ::= digit | (<exp>)
 * <unary>   ::= <primary> | -<unary> | +<unary>
 * <mult>    ::= <unary> | <mult> * <unary> | <mult> / <unary> | <mult> % <unary>
 * <exp>     ::= <exp> + <mult> | <exp> - <mult> | <mult>

 * Recursive descent parser for simple C expresssions.
 * Very little error checking.
 */

#include <stdio.h>
#include <stdlib.h>

int expr(void);
int mul_exp(void);
int unary_exp(void);
int primary(void);

int main()
{
  int val = 0;

  for(;;)
    {
      printf("expression: ");
      val = expr();
      if(getchar() != '\n') /* read all input until RET, end our inputs with RET == newline */
	{
	  printf("error\n"); /* if it isn't the case error */
	  while(getchar() != '\n') /* this line matches any input other than newline */
	    ; /* NULL */ /* and discards it, since we got an error! */

	}
      else
	{
	  printf("result is %d\n", val); /* if we got a newline == RET then print the result */
	}
    }
  exit(EXIT_SUCCESS);
}

int
expr(void)
{
  int val = 0, ch_in = 0;

  val = mul_exp();
  for(;;)
    {
      switch(ch_in = getchar()) /* get input from user */
	{
	default:
	  ungetc(ch_in, stdin); /* don't consume it */
	  return(val);
	case '+':
	  val = val + mul_exp();
	  break;
	case '-':
	  val = val - mul_exp();
	  break;
	}
    }
}

int
mul_exp(void)
{
  int val = 0, ch_in = 0;

  val = unary_exp();
  for(;;)
    {
      switch(ch_in = getchar())
	{
	default:
	  ungetc(ch_in, stdin);
	  return(val);
	case '*':
	  val = val * unary_exp();
	  break;
	case '/':
	  val = val / unary_exp();
	  break;
	case '%':
	  val = val % unary_exp();
	  break;
	}
    }
}

int
unary_exp(void)
{
  int val = 0 , ch_in = 0;

  switch(ch_in = getchar())
    {
    default:
      ungetc(ch_in, stdin);
      val = primary(); /* recursion to primary */
      break;
    case '+':
      val = unary_exp();
      break;
    case '-':
      val = -unary_exp();
      break;
    }
  return(val);
}

int
primary(void)
{
  int val = 0, ch_in = 0;

  ch_in = getchar(); /* getchar returns a character read in as unsigned char, cast to an int */
  /* even tho ch_in is of type int, and getchar returns an int (it's because of EOF) it reads a character
   * a character is 1 byte, so 0-9 for digits would be '0' - '9', 
   * a value '10' is not a character it's a 2 btye character (multichar)
   * so how do we extend it to read in bigger values ?
   */
  if(ch_in >= '0' && ch_in <= '9')
    {
      val = ch_in - '0';
      goto out;
    }

  if(ch_in == '(')
    {
      val = expr(); /* recursion to top */
      getchar(); /* skip closing ')' */
      goto out;
    }
  /* if input is RET without any other input we get a LineFeed ascii character value of 10 */
  printf("error: primary read %d\n", ch_in); 
  exit(EXIT_FAILURE);
  
 out:
  return(val);
}
