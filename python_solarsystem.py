#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Thu Dec 17 16:37:51 2026

@author: vakiia
"""

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.animation import FuncAnimation

##Constants
N=9
steps=1200

#Let's open the data
data = np.loadtxt("outputdata_solarsystem.txt")

#Save data
x = data[:, 0].reshape(N, steps)
y = data[:, 1].reshape(N, steps)
z = data[:, 2].reshape(N, steps)

#Plotting:
plt.figure()
for i in range(N):
    if i == 0:
        name = "Sun"
    if i == 1:
        name = "Mercury"
    if i == 2:
        name = "Venus"
    if i == 3:
        name = "Earth"
    if i == 4:
        name ="Mars"
    if i == 5:
        name = "Jupiter"
    if i == 6:
        name = "Saturn"
    if i == 7:
        name = "Uranus"
    if i == 8:
        name = "Neptune"
    plt.plot(x[i,:], y[i,:], "-", label=name)
    
    
plt.grid()
plt.axis("equal")
plt.legend()
plt.show()  

##ANIMATION

#Figure:
fig, ax = plt.subplots(figsize=(8, 8))

#Limits 
ax.set_xlim(-31, 31)
ax.set_ylim(-31, 31)
ax.set_aspect("equal")
ax.grid()


#SAve the data points
points = []

for i in range(N):
        if i == 0:
            name = "Sun"
        if i == 1:
            name = "Mercury"
        if i == 2:
            name = "Venus"
        if i == 3:
            name = "Earth"
        if i == 4:
            name ="Mars"
        if i == 5:
            name = "Jupiter"
        if i == 6:
            name = "Saturn"
        if i == 7:
            name = "Uranus"
        if i == 8:
            name = "Neptune"
        point, = ax.plot([], [], 'o', label=name)
        points.append(point)

ax.legend()

#Frame update
def update(frame):
    for i in range(N):
        points[i].set_data([x[i,frame]], [y[i,frame]])

    return points

#Animation
ani = FuncAnimation(
    fig,
    update,
    frames=range(steps),
    interval=500,
    blit=True
)

plt.show()

#Save
ani.save("animation_sunandjupiter.gif", fps=1000)
