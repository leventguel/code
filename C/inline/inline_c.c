// run `gcc -S` on this file to generate assembly file, will have extension *.s

int
main (int argc, char **argv)
{
  int r;
__asm__ ("; random comment in the assembly file\n" "movl %1, %%ecx\n" "movl %%ecx, %0\n":"=r" (r)
				// output: compiler will use that register for variable r
:	   "D" (argc)		// input: we want to have argv in rdi register
:	   "rcx"		// tell compiler we messed up rcx
    );
  return (r);
}
