from graphviz import Digraph

dot = Digraph(comment='Bayesian PM10 DAG (simplified)')

# Nodes
dot.node('S', 'Season')
dot.node('T', 'Temperature')
dot.node('H', 'Humidity')
dot.node('P', 'Pressure')
dot.node('W', 'Wind Speed')
dot.node('Y', 'PM10', shape='doublecircle')

# Edges
dot.edge('S', 'T')
dot.edge('S', 'H')
dot.edge('S', 'P')
dot.edge('S', 'W')

dot.edge('T', 'Y')
dot.edge('H', 'Y')
dot.edge('P', 'Y')
dot.edge('W', 'Y')
dot.edge('S', 'Y')  # direct seasonal effect (only in model 2)

# Render
dot.render('dag_pm10_advanced', format='png', cleanup=True)
dot.view()
