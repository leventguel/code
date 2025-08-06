#include <stdio.h>
#include <ctype.h>
#define crBegin static int state=0; switch(state) { case 0:
/* #define crReturn(i,x) do { state=i; return x; case i:; } while (0) */
#define crReturn(x) \
	do { state=__LINE__; return x; \
	case __LINE__:; } while (0)
#define crFinish }
int
function (void)
{
  static int i;
  crBegin;
  for (i = 0; i < 10; i++)
    crReturn (i);
  crFinish;
}

int
decompressor (void)
{
  static int c, len;
  crBegin;
  while (1)
    {
      c = getchar ();
      if (c == EOF)
	break;
      if (c == 0xFF)
	{
	  len = getchar ();
	  c = getchar ();
	  while (len--)
	    crReturn (c);
	}
      else
	crReturn (c);
    }
  crReturn (EOF);
  crFinish;
}

void
parser (int c)
{
  crBegin;
  while (1)
    {
      /* first char already in c */
      if (c == EOF)
	break;
      if (isalpha (c))
	{
	  do
	    {
	      add_to_token (c);
	      crReturn ();
	    }
	  while (isalpha (c));
	  got_token (WORD);
	}
      add_to_token (c);
      got_token (PUNCT);
      crReturn ();
    }
  crFinish;
}
