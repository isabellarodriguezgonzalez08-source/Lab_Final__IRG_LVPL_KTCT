int turno = 1;
int p1=1,p2=1,p3=1,p4=1,p5=1,p6=1,p7=1,p8=1,p9=1;
boolean ganador = false;
boolean esperandoCantidad = true;
int numFichasTurno = 1;


void margarita(){
  background(fondoMar); // Fondo del juego
    fill(0);
     textSize(22);
    textAlign(CENTER, CENTER);
      if(p1==1){ fill(0,0,255); } else { fill(255); } text("1", 300, 50);
  if(p2==1){ fill(0,0,255); } else { fill(255); } text("2", 500, 120);
  if(p3==1){ fill(0,0,255); } else { fill(255); } text("3", 520, 300);
  if(p4==1){ fill(0,0,255); } else { fill(255); } text("4", 450, 450);
  if(p5==1){ fill(0,0,255); } else { fill(255); } text("5", 350, 520);
  if(p6==1){ fill(0,0,255); } else { fill(255); } text("6", 250, 450);
  if(p7==1){ fill(0,0,255); } else { fill(255); } text("7", 150, 300);
  if(p8==1){ fill(0,0,255); } else { fill(255); } text("8", 180, 180);
  if(p9==1){ fill(0,0,255); } else { fill(255); } text("9", 300, 120);

fill(255);
  text("Turno jugador: " + turno, 100, 20);

  if (esperandoCantidad) {
    text("¿Desea retirar 1 o 2 fichas? " + input, 150, 500);
  } else {
    text("Ingrese las posiciones de las fichas: " + input, 200, 500);
  }
}
