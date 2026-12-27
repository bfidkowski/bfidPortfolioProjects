# Fill me in!

Cells = Group() #group of squares that are the cells
PosCells = [] #list of live cell positions (matrix)
app.play = False #if the cells are growing/dying
app.stepsPerSecond = 5
app.start = False #if you can add cells to the grid

#coding the Instruction screen - the group is called Directions
app.background = 'yellow'
Directions = Group()
for i in range(34):
    Directions.add(Star(randrange(0, 401), randrange(0,401), randrange(5, 7), randrange(5, 7), fill='gold')) #randrange times four
    
Directions.add(Line(25, 75, 375, 75, fill='black', lineWidth=2, dashes=False, opacity=100, #arrow
     visible=True, arrowStart=True, arrowEnd=True))

#Lines 20-24 give instructions for how to play the game
Directions.add(Label("How to Play John Conway's Game of Life:", 200, 50, size=25, font='grenze', bold = True, fill='black', align='center', visible=True),
                    Label("1. Click on a cell once to add and twice to remove the cell.", 25, 100 , size=17, font='grenze', fill='black', align='left', visible=True), 
                    Label("2. Press 'p' to watch the cells grow (or die).", 25, 150 , size=17, font='grenze', fill='black', align='left', visible=True),
                    Label("3. To get to the game press 'y'." , 25, 200 , size=17, font='grenze', fill='black', align='left', visible=True), 
                    Label("4. To pause the game and return to the home screen press 's'.", 25, 250 , size=17, font='grenze', fill='black', align='left', visible=True))
                    
def drawArcs(): #draws the arcs on the bottom of the instruction screen
    for i in range(5):
        ArcCenterX = 50 +100*i #helper variables times two
        ArcCenter2X = 100*i
        Directions.add(Arc(ArcCenter2X, 402, 100, 125, 270, 180, fill = 'gold', border = 'yellow', borderWidth = 2)) #arcs
        Directions.add(Arc(ArcCenterX, 402, 100, 110, 270, 180, fill='gold',border='yellow', borderWidth=2))
 
drawArcs() 
#End of adding elements to Directions
                 
#Grid is drawn for the actual game play
grid = Group()
for i in range(41):
    grid.add(Line(10*i, 400, 10*i, 0, fill = 'gold'))
for i in range(41):
    grid.add(Line(400, 10*i, 0, 10*i, fill = 'gold'))
grid.visible = False


def onMousePress(mouseX, mouseY): #adds and removes cells, whenever the grid is visible, app.start = True
    if app.start == True:
        Remove = False
        for i in Cells.children: #removes shapes from the group and points from the list
            if mouseX < i.right and mouseY < i.bottom and mouseX >= i.left and mouseY >= i.top: #
                Cells.remove(i)
                PosCells.remove([10*int(mouseX/10), 10*int(mouseY/10)]) 
                Remove = True
                break
        
        if Remove == False: #add cells to where the mouse clicks
            #color = rgb(180 + mouseX//10, 134 + mouseY//5, 162 + mouseX//10)
            color = 'black'
            Cells.add(Rect(10*(int(mouseX/10)), 10*(int(mouseY/10)), 10, 10, fill = color, border = 'gold', borderWidth = 1))
            PosCells.append([10*(int(mouseX/10)), 10*int(mouseY/10)])
  

def FindDeadCells(PosCells): #given the position of the cells this function returns a list of the dead cells that are touching the alive cells
    DeadCells = []
    for i in range(len(PosCells)): #finds the surrounding cells of each cell in PosCells - I did not loop through every cell on the screen, since it is supposed to be able to play on an infinite board, and you can notice that even if cells are not visible (off the board) they will still affect cells that are visible
        PossiblyDead = [[PosCells[i][0]-10, PosCells[i][1]], [PosCells[i][0]-10, PosCells[i][1] - 10], [PosCells[i][0]-10, PosCells[i][1]+10], [PosCells[i][0], PosCells[i][1]-10], [PosCells[i][0], PosCells[i][1]+10], [PosCells[i][0]+10, PosCells[i][1]-10], [PosCells[i][0]+10, PosCells[i][1]], [PosCells[i][0]+10, PosCells[i][1]+10]]
        deleted = 0
        for j in range(len(PossiblyDead)): #loops through the possibly dead cells to check if it is dead or alive
            skip = False
            if PossiblyDead[j-deleted] in PosCells:
                PossiblyDead.remove(PossiblyDead[j-deleted])
                deleted += 1
                skip = True
            if skip == False and PossiblyDead[j-deleted] in DeadCells:
                PossiblyDead.remove(PossiblyDead[j-deleted])
                deleted += 1
        for k in range(len(PossiblyDead)):
            DeadCells.append(PossiblyDead[k])
    return(DeadCells)  #list of Dead Cells that surround the alive PosCells
    
def NumLiveNeighbors(DeadCell, PosCells): #variable name is confusing, DeadCell can be any cell, It is now to hard to change Surrounding variable
    NumCells = 0
    Surrounding = [[DeadCell[0]-10, DeadCell[1]], [DeadCell[0]-10, DeadCell[1] - 10], [DeadCell[0]-10, DeadCell[1]+10], [DeadCell[0], DeadCell[1]-10], [DeadCell[0], DeadCell[1]+10], [DeadCell[0]+10, DeadCell[1]-10], [DeadCell[0]+10, DeadCell[1]], [DeadCell[0]+10, DeadCell[1]+10]]
    for i in range(len(Surrounding)):
        if Surrounding[i] in PosCells:
            NumCells += 1
    return NumCells
        
def onKeyPress(key):
    if key == 'p' and Directions.visible == False: #if on the game screen, the cells start growing if p is pressed
        app.play = True
    if key == 's': #pauses the game, returns to the home screen, and ensures that even if the mouse is pressed, new cells are not added
        app.play = False
        Directions.visible = True
        grid.visible = False
        Cells.visible = False
        app.start = False
    if key == 'y': #gets to the grid screen, shows the cells, and allows on the mouse press to add new cells.
        app.start = True
        Directions.visible = False
        grid.visible = True
        Cells.visible = True
        #app.play = True
        

def onStep():
    
    if app.play == True: #if p is pressed
        DeadCells = []
        DeadCells = FindDeadCells(PosCells)
        NewPosCells = []
        NewDeadCells = []
        for i in range(len(DeadCells)): #applies the rules of Conway's Game of life; checks the dead cells to see if they have enough live neighbors to come alive
            NumCells = NumLiveNeighbors(DeadCells[i], PosCells)
            if NumCells == 3:
                NewPosCells.append(DeadCells[i])
        for i in range(len(PosCells)): #checks the live cells to see if they should die on the next round
            NumCells = NumLiveNeighbors(PosCells[i], PosCells)
            if NumCells < 2 or NumCells > 3:
                NewDeadCells.append(PosCells[i])
        for i in range(len(NewDeadCells)): #The following two for loops adds or deletes cells from the PosCells lists using the above findings
            PosCells.remove(NewDeadCells[i])
        for i in range(len(NewPosCells)):
            PosCells.append(NewPosCells[i])
        Cells.clear()
        for i in range(len(PosCells)):
            #color = rgb(180 + PosCells[i][0]/10, 134 + PosCells[i][1]/5, 162 + PosCells[i][0]/10)
            color = 'black'
            Cells.add(Rect(PosCells[i][0], PosCells[i][1], 10, 10, fill = color, border = 'gold', borderWidth = 1)) #draws the new PosCells on the board.
        print('Hello', len(DeadCells), len(PosCells))
