app.setMaxShapeCount(160000) #Not necessary yet but just in case
app.draw = True
app.c = 1
Directions = Group(Rect(0,0, 400, 400, fill = 'pink'))
Directions.add(Label("Looking at the Mandelbrot Fractal:", 200, 50, size=25, font='grenze', bold = True, fill='black', align='center', visible=True), #draws the directions
                    Label("1. Press space to view the fractal.", 25, 100 , size=17, font='grenze', fill='black', align='left', visible=True), 
                    Label("2. Press s to get back to the home screen.", 25, 150 , size=17, font='grenze', fill='black', align='left', visible=True),
                    Label("3. Press the up arrow to increase resolution - 100 is the max" , 25, 200 , size=17, font='grenze', fill='black', align='left', visible=True), 
                    Label("4. Press the down arrow to decrease resolution - 10 is the min", 25, 250 , size=17, font='grenze', fill='black', align='left', visible=True),
                    Label("5. The number of squares across (resolution) is printed out", 25, 300 , size=17, font='grenze', fill='black', align='left', visible=True),
                    Label("6. The code might terminate due to a lot of shapes", 25, 350 , size=17, font='grenze', fill='black', align='left', visible=True))

app.resolution = 50
#rrange = 2 #ranges for real numbers
#irange = 2 #ranges for imaginary numbers
#rstep = rrange/app.resolution  #sets the step for the real numbers
#istep = irange/app.resolution  #sets the step for imaginary numbers

app.Mandelbrot = [] #stores rectangles that are drawn on the screen (5)
app.mandelbrotColors = [[' ' for i in range(400)] for j in range(400)] #2D list of mandelbrot colors (5)

def Color(cr, ci): #returns the color that the rectangle should be
    z = 0 + 0j
    i = 0
    #z1 = complex(cr, ci)
    while abs(z) < 2 and i < 100: #checks to see when the iterations of the function surpass 2 and thus determine the color of the Rectangle, while loop (5)
        #z1 = 
        z = (z**2)  + complex(cr, ci)
        i = i + 1
    color = rgb(256-i, 50-i/2, 150-i) #the quicker the magnitude of the number surpasses 2 the lighter it is
    return color #returned the color (5)

def drawMandelbrot():
    rrange = 2 #ranges for real numbers
    irange = 2 #ranges for imaginary numbers
    rstep = rrange/app.resolution  #sets the step for the real numbers
    istep = irange/app.resolution  #sets the step for imaginary numbers
    for i in range(app.resolution): #loops through a grid on the screen
        for j in range(app.resolution + 1):
            cr = -1.5 + rstep*i #real number part
            ci = istep*j - 1 #imaginary number part
            #if cr == 0 and ci == -1:
                #print(i,j)
            #if ci == 1:
             #   print('')
            color = Color(cr, ci) #returns the color of the rectangle
            app.mandelbrotColors[i][j] = color #stores the color
            app.Mandelbrot.append(Rect(i*400/app.resolution, j*400/app.resolution-400/app.resolution/2, 400/app.resolution, 400/app.resolution, fill = color)) #draws the rectangle and adds to the Mandelbrot group
            
def onKeyPress(key):
    if key == 'space': #makes Directions invisible and draws the fractal
        print('Number of Squares across (Resolution): ', app.resolution)
        Directions.visible = False
        if app.draw == True:
            drawMandelbrot()
            app.draw = False
    if key == 's': #shows the directions and clears the Mandelbrot
        Directions.visible = True
        Directions.toFront()
    if key == 'up' and app.resolution < 100: #increases the number of squares drawn across the screen
        app.resolution += 10
        print('Number of Squares across: ', app.resolution)
        for i in range(len(app.Mandelbrot)):
            app.group.remove(app.Mandelbrot[i])
        drawMandelbrot()
    if key == 'down' and app.resolution > 10: #decreases the number of squares drawn across the screen
        app.resolution -= 10
        print('Number of Squares across: ', app.resolution)
        for i in range(len(app.Mandelbrot)):
            app.group.remove(app.Mandelbrot[i])
        drawMandelbrot()
