int s1 = 0, s2 = 0, s3 = 0, s4 = 0, s5 = 0, s6 = 0;
int virusJugador = 10;

boolean turnoEnCurso = false;
boolean colapso = false;
boolean primerTurno = true;

int dado = 0;
int capacidad = 0;
String mensaje = "";


void conteniendo_virus() {

  fill(0, 0, 0, 140);
  rect(0, 0, width, height);

  fill(0, 60, 0);
  int x = 0;

  while (x < width) {
    int i = 0;
    while (i < letrasPorColumna) {
      int y = (frameCount * vel + i * 30 + x * 3) % height;
      char letra = char(int(random(33, 126)));
      text(letra, x, y);
      i++;
    }
    x += distancia;
  }

  // Imagen principal del modo
  image(conteniendoVirus, 250, 0);

  fill(255);
  rect(30, 30, 120, 40, 10);
  fill(0);
  textSize(18);
  textAlign(CENTER, CENTER);
  text("MENÚ", 30 + 60, 30 + 20);

  fill(255);
  rect(width - 170, 30, 140, 40, 10);

  fill(0);
  textSize(18);
  text("VOLVER", width - 170 + 70, 30 + 20);

  if (primerTurno == true) {
    mensaje = "Presiona ESPACIO para comenzar tu turno.";
    primerTurno = false;
  }

  fill(255);
  textSize(20);
  textAlign(LEFT, TOP);

  text("Virus del jugador: " + virusJugador, 40, 120);

  text("Servidor 1: " + s1 + "/1", 40, 160);
  text("Servidor 2: " + s2 + "/2", 40, 190);
  text("Servidor 3: " + s3 + "/3", 40, 220);
  text("Servidor 4: " + s4 + "/4", 40, 250);
  text("Servidor 5: " + s5 + "/5", 40, 280);
  text("Servidor 6: " + s6 + " (∞)", 40, 310);

  text("Último mensaje:", 40, 360);
  text(mensaje, 40, 390);

  if (turnoEnCurso == true) {

    do {
      dado = int(random(1, 7));
      mensaje = "Sacaste un " + dado + ". ";

      colapso = false;

      switch(dado) {

        case 1:
          capacidad = 1;
          if (s1 < capacidad) {
            s1++;
            virusJugador--;
            mensaje += "Colocaste un virus en servidor 1.";
          } else {
            virusJugador += s1;
            s1 = 0;
            colapso = true;
            mensaje += "¡Servidor 1 colapsó!";
          }
        break;

        case 2:
          capacidad = 2;
          if (s2 < capacidad) {
            s2++;
            virusJugador--;
            mensaje += "Colocaste un virus en servidor 2.";
          } else {
            virusJugador += s2;
            s2 = 0;
            colapso = true;
            mensaje += "¡Servidor 2 colapsó!";
          }
        break;

        case 3:
          capacidad = 3;
          if (s3 < capacidad) {
            s3++;
            virusJugador--;
            mensaje += "Colocaste un virus en servidor 3.";
          } else {
            virusJugador += s3;
            s3 = 0;
            colapso = true;
            mensaje += "¡Servidor 3 colapsó!";
          }
        break;

        case 4:
          capacidad = 4;
          if (s4 < capacidad) {
            s4++;
            virusJugador--;
            mensaje += "Colocaste un virus en servidor 4.";
          } else {
            virusJugador += s4;
            s4 = 0;
            colapso = true;
            mensaje += "¡Servidor 4 colapsó!";
          }
        break;

        case 5:
          capacidad = 5;
          if (s5 < capacidad) {
            s5++;
            virusJugador--;
            mensaje += "Colocaste un virus en servidor 5.";
          } else {
            virusJugador += s5;
            s5 = 0;
            colapso = true;
            mensaje += "¡Servidor 5 colapsó!";
          }
        break;

        case 6:
          s6++;
          virusJugador--;
          mensaje += "Servidor 6 nunca colapsa.";
        break;
      }

      if (virusJugador <= 0) colapso = true;

    } while (colapso == false);

    turnoEnCurso = false;
    mensaje += " Turno terminado. Presiona ESPACIO para jugar de nuevo.";
  }
}
