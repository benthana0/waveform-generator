import math

with open("sine.mem", "w") as file:
    for i in range(256):
        y = round(127.5 * (1 + math.sin((2 * math.pi * i) / 256)))
        file.write(f"{y:02X}\n")


