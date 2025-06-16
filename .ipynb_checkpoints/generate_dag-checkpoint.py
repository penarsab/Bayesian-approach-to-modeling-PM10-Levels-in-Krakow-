from graphviz import Digraph

dot = Digraph(comment='Bayesian PM10 DAG')

# Obserwowalne zmienne wejściowe
dot.node('T', 'Temperature')
dot.node('H', 'Humidity')
dot.node('P', 'Pressure')
dot.node('W', 'Wind Speed')
dot.node('S', 'Season')

# Zmienna latentna
dot.node('I', 'Inversion Risk', style='dashed')

# Zmienna zależna
dot.node('Y', 'PM10', shape='doublecircle')

# Krawędzie przyczynowe
dot.edge('T', 'I')
dot.edge('H', 'I')
dot.edge('P', 'I')
dot.edge('I', 'Y')

dot.edge('W', 'Y')
dot.edge('T', 'Y')
dot.edge('H', 'Y')
dot.edge('P', 'Y')
dot.edge('S', 'Y')

# Eksport i otwarcie
dot.render('dag_pm10_advanced', format='png', cleanup=True)
dot.view()
