import sys
import numpy as np
import configparser

# Pobranie ścieżki do pliku config.ini z argumentów
if len(sys.argv) < 3:
    print("Brak sciezki do pliku config.ini. Uzycie: python skrypt.py [ściezka_do_config.ini]")
    sys.exit(1)

config_path = sys.argv[1]

config = configparser.ConfigParser()
config.sections()
config.read(config_path)

#Create initial Matrix F values
x=float(config["EQ"]["x"])
y=float(config["EQ"]["y"])
h=e=0.000001

# Pobranie ścieżki do pliku output.txt z argumentów
file_path = sys.argv[2]
file = open(file_path, "w")

#Normal functions for X and Y values
def fn1(x,y):
    value_string= config["EQ"]["function1"]
    f1 = eval(value_string)
    return f1

def fn2(x,y):
    value_string= config["EQ"]["function2"]
    f2= eval(value_string)
    return f2

#Functions for derivative
#X functions
def fn_D1X(x,y,e):
    value_string= config["EQ"]["function1Dx"]
    f1 = eval(value_string)
    return f1

def fn_D2X(x,y,e):
    value_string= config["EQ"]["function2Dx"]
    f2= eval(value_string)
    return f2

#Y functions
def fn_D1Y(x,y,e):
    value_string= config["EQ"]["function1Dy"]
    f1 = eval(value_string)
    return f1

def fn_D2Y(x,y,e):
    value_string= config["EQ"]["function2Dy"]
    f2= eval(value_string)
    return f2

#Derivative function 
def D(fx,fxh,h):
    derivative = (fxh-fx)/h
    return derivative

#Initial values
xs=x+2*e
ys=y+2*e
Xs = np.array([[xs],[ys]])

xn=x
yn=y
Xn = np.array([[xn],[yn]])
counter = 0

#Newton Method
while np.max(np.abs(Xn - Xs)) > e and counter<10:
    Xs=Xn
    xn, yn = Xn.flatten()
#Jacobian Values
    j00=D(fn1(xn,yn),fn_D1X(xn,yn,e),h)
    j10=D(fn2(xn,yn),fn_D2X(xn,yn,e),h)
    j01=D(fn1(xn,yn),fn_D1Y(xn,yn,e),h)
    j11=D(fn2(xn,yn),fn_D2Y(xn,yn,e),h)
   
    
    F_matrix = np.array([[fn1(xn,yn)],[fn2(xn,yn)]])
    Jacobian_matrix = np.array([[j00,j01],[j10,j11]])
    P=np.linalg.inv(Jacobian_matrix)
    PF=np.dot(P,F_matrix)
    Xn=np.subtract(Xs,PF)
    counter += 1
    xa,ya = Xn.flatten()
    file.write(f"Rozwiazanie {counter}: x={round(xa,3)}, y={round(ya,3)} \n" )

file.close() 
print("Rozwiazanie w pliku")
  
    
