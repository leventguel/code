# $Id: Makefile.in,v 1.9 2021/07/03 15:45:33 tom Exp $
##############################################################################
# Copyright 2019-2020,2021 Thomas E. Dickey                                  #
# Copyright 2011-2015,2018 Free Software Foundation, Inc.                    #
#                                                                            #
# Permission is hereby granted, free of charge, to any person obtaining a    #
# copy of this software and associated documentation files (the "Software"), #
# to deal in the Software without restriction, including without limitation  #
# the rights to use, copy, modify, merge, publish, distribute, distribute    #
# with modifications, sublicense, and/or sell copies of the Software, and to #
# permit persons to whom the Software is furnished to do so, subject to the  #
# following conditions:                                                      #
#                                                                            #
# The above copyright notice and this permission notice shall be included in #
# all copies or substantial portions of the Software.                        #
#                                                                            #
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR #
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,   #
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL    #
# THE ABOVE COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER      #
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING    #
# FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER        #
# DEALINGS IN THE SOFTWARE.                                                  #
#                                                                            #
# Except as contained in this notice, the name(s) of the above copyright     #
# holders shall not be used in advertising or otherwise to promote the sale, #
# use or other dealings in this Software without prior written               #
# authorization.                                                             #
##############################################################################
#
# Author: Thomas E. Dickey
#
# Makefile for AdaCurses manual pages.

SHELL		= /bin/sh


DESTDIR		= 
srcdir		= .
prefix		= /usr
exec_prefix	= ${prefix}
datarootdir	= ${prefix}/share
datadir		= ${datarootdir}
mandir		= ${datarootdir}/man

INSTALL		= /bin/install -c 
INSTALL_DATA	= ${INSTALL} -m 644

DFT_ARG_SUFFIX	= 

THIS		= AdaCurses
DOCDIR		= $(DESTDIR)$(datadir)/doc/$(THIS)
MANDIR		= $(DESTDIR)$(mandir)/man1

################################################################################

.PHONY :	all
.PHONY :	check
.PHONY :	clean
.PHONY :	distclean
.PHONY :	install
.PHONY :	install.html
.PHONY :	install.man
.PHONY :	libs
.PHONY :	lint
.PHONY :	mostlyclean
.PHONY :	realclean
.PHONY :	sources
.PHONY :	uninstall
.PHONY :	uninstall.html
.PHONY :	uninstall.man

all \
sources \
tags :

$(DOCDIR) \
$(MANDIR) :
	mkdir -p $@

install install.man : $(MANDIR)
	$(INSTALL_DATA) adacurses${DFT_ARG_SUFFIX}-config.1 $(MANDIR)

uninstall uninstall.man :
	-rm -f $(MANDIR)/adacurses${DFT_ARG_SUFFIX}-config.1

# HTML documentation is optional, usually in a separate package.
install.html : $(DOCDIR)
	( cd $(srcdir) && tar -cf - *.htm* ada | tar -C $(DOCDIR) -xf - )

uninstall.html :
	-rm -rf $(DOCDIR)

mostlyclean :
	-rm -f core tags TAGS *~ *.bak *.ln *.atac trace

clean:	mostlyclean

distclean realclean: clean
	-rm -f Makefile *-config.1
