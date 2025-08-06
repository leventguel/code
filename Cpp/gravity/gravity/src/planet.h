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
#ifndef PLANET_H
#define PLANET_H

#include "cart3.h"
#include <string>
#include <vector>

using namespace std;

class Cart3;

/**
	@author Paul Lutus <lutusp@pl-alpha>
*/
class Planet{
public:
    Planet(string name, double radius, Cart3 pos, Cart3 Vel, double mass);

    ~Planet();

bool operator!=(Planet v);
    string show();

string name;
double radius;
Cart3 pos;
Cart3 vel;
double mass;

};

#endif
