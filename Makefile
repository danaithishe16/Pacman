dfs-autograde:
	python autograder.py -q q1

bfs-aurograde:
	python autograder.py -q q2

ucs-autograde:
	python autograder.py -q q3

astar-manhattan-autograde:
	python autograder.py -q q4 

astar-corner-aurograde:
	python autograder.py -q q6

astar-food-autograde:
	python autograder.py -q q7

########################################################

run-dfs-tiny-maze:
	python pacman.py -l tinyMaze -p SearchAgent --frameTime 0.3

run-dfs-medium-maze:
	python pacman.py -l mediumMaze -p SearchAgent --frameTime 0.3

run-dfs-big-maze:
	python pacman.py -l bigMaze -z .5 -p SearchAgent --frameTime 0.3

run-bfs-tiny-maze:
	python pacman.py -l tinyMaze -p SearchAgent -a fn=bfs --frameTime 0.3

run-bfs-medium-maze:
	python pacman.py -l mediumMaze -p SearchAgent -a fn=bfs --frameTime 0.3

run-bfs-big-maze:
	python pacman.py -l bigMaze -p SearchAgent -a fn=bfs -z .5 --frameTime 0.3

run-ucs-tiny-maze:
	python pacman.py -l tinyMaze -p SearchAgent -a fn=ucs --frameTime 0.3

run-ucs-medium-maze:
	python pacman.py -l mediumMaze -p SearchAgent -a fn=ucs --frameTime 0.3

run-ucs-medium-dotted-maze:
	python pacman.py -l mediumDottedMaze -p StayEastSearchAgent --frameTime 0.3

run-ucs-medium-scary-maze:
	python pacman.py -l mediumScaryMaze -p StayWestSearchAgent --frameTime 0.3

########################################################################
# A star

run-astar-bigmaze-manhattan:
	python pacman.py -l bigMaze -z .5 -p SearchAgent -a fn=astar,heuristic=manhattanHeuristic --frameTime 0.3

run-astar-bigmaze-euclidean:
	python pacman.py -l bigMaze -z .5 -p SearchAgent -a fn=astar,heuristic=euclideanHeuristic --frameTime 0.3

run-astar:
	python pacman.py -l bigMaze -z .5 -p SearchAgent -a fn=astar --frameTime 0.3

run-astar-medium-manhattan:
	python pacman.py -l mediumMaze -z .5 -p SearchAgent -a fn=astar,heuristic=manhattanHeuristic --frameTime 0.3

run-astar-medium-euclidean:
	python pacman.py -l mediumMaze -z .5 -p SearchAgent -a fn=astar,heuristic=euclideanHeuristic --frameTime 0.3

run-astar-medium:
	python pacman.py -l mediumMaze -z .5 -p SearchAgent -a fn=astar --frameTime 0.3

run-ghost:
	python pacman.py