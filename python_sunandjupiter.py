#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Tue Dec 15 23:29:30 2026

@author: vakiia
"""

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.animation import FuncAnimation

##Constants
N=2 ##Number of objects
steps=1200 ##Number of steps ==> steps / k

#Let's open the data (check the name of the file)
data = np.loadtxt("outputdata.txt")

#Save data
x = data[:, 0].reshape(N, steps)
y = data[:, 1].reshape(N, steps)
z = data[:, 2].reshape(N, steps)


#PLOT
plt.figure()
for i in range(N):
    if i == 0:
        name = "Sun"
    if i == 1:
        name = "Jupiter"

    plt.plot(x[i,:], y[i,:], "-", label=name)
plt.grid()
plt.axis("equal")
plt.legend()
plt.show()  


##ANIMATION

#Figure
fig, ax = plt.subplots(figsize=(8, 8))

#Ax limits:
ax.set_xlim(-6, 6)
ax.set_ylim(-6, 6)
ax.set_aspect("equal")
ax.grid()


#Moving data points:
points = []

for i in range(N):
        if i == 0:
            name = "Sun"
        if i == 1:
            name = "Jupiter"
        point, = ax.plot([], [], 'o', label=name)
        points.append(point)

ax.legend()

#Data points update
def update(frame):
    for i in range(N):
        points[i].set_data([x[i,frame]], [y[i,frame]])

    return points

#Animation:
ani = FuncAnimation(
    fig,
    update,
    frames=range(steps),
    interval=50,
    blit=True
)

plt.show()

#Save animation:
ani.save("animation_jupiter.gif", fps=1000)

