/***************************************************************************
 *   Copyright (C) 2008 by Paul Lutus   *
 *   lutusp@pl-alpha   *
 *                                                                         *
 *   This program is free software; you can redistribute it and/or modify  *
 *   it under the terms of the GNU General Public License as published by  *
 *   the Free Software Foundation; either version 2 of the License, or     *
 *   (at your option) any later version.                                   *
 *                                                                         *
 *   This program is distributed in the hope that it will be useful,       *
 *   but WITHOUT ANY WARRANTY; without even the implied warranty of        *
 *   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the         *
 *   GNU General Public License for more details.                          *
 *                                                                         *
 *   You should have received a copy of the GNU General Public License     *
 *   along with this program; if not, write to the                         *
 *   Free Software Foundation, Inc.,                                       *
 *   59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.             *
 ***************************************************************************/
#include "solarsystem.h"

const string SolarSystem::data = (string) \
  "Name,OrbitRad,BodyRad,Mass,OrbitVel\n" \
+ "Sun,0,695000000,1.989E+030,0\n" \
+ "Mercury,57900000000,2440000,3.33E+023,47900\n" \
+ "Venus,108000000000,6050000,4.869E+024,35000\n" \
+ "Earth,150000000000,6378140,5.976E+024,29800\n" \
+ "Mars,227940000000,3397200,6.421E+023,24100\n" \
+ "Jupiter,778330000000,71492000,1.9E+027,13100\n" \
+ "Saturn,1429400000000,60268000,5.688E+026,9640\n" \
+ "Uranus,2870990000000,25559000,8.686E+025,6810\n" \
+ "Neptune,4504300000000,24746000,1.024E+026,5430\n" \
+ "Pluto,5913520000000,1137000,1.27E+022,4740\n";

SolarSystem::SolarSystem()
{
}


SolarSystem::~SolarSystem()
{
}

