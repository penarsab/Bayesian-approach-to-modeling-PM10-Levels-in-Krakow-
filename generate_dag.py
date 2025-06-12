from daft import PGM
import matplotlib.pyplot as plt

# Tworzymy DAG
pgm = PGM()

# Węzły objaśniające
pgm.add_node("temp", "Temperature", 0, 2)
pgm.add_node("hum", "Humidity", 1, 2)
pgm.add_node("wind", "Wind Speed", 2, 2)
pgm.add_node("press", "Pressure", 3, 2)
pgm.add_node("season", "Season", 1.5, 1)
pgm.add_node("pm10", "PM10", 1.5, 0)

# Krawędzie (wpływy)
pgm.add_edge("temp", "pm10")
pgm.add_edge("hum", "pm10")
pgm.add_edge("wind", "pm10")
pgm.add_edge("press", "pm10")
pgm.add_edge("season", "pm10")

# Styl
pgm.render()
plt.tight_layout()
plt.savefig("dag_pm10.png")
plt.show()