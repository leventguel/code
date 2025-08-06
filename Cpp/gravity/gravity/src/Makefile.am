bin_PROGRAMS = gravity

gravity_SOURCES = Matcher.cpp Pattern.cpp cart3.cpp gravity.cc \
	gravity_class.cpp orbitalphysics.cpp planet.cpp rotationmatrix.cpp solarsystem.cpp

noinst_HEADERS = GladeSpec.h Matcher.h Pattern.h cart3.h gravity_class.h \
	orbitalphysics.h planet.h rotationmatrix.h solarsystem.h

AM_CXXFLAGS = @CXXFLAGS@ @GTKMM_CFLAGS@ 

gravity_LDADD = @LIBS@ @GTKMM_LIBS@ 
