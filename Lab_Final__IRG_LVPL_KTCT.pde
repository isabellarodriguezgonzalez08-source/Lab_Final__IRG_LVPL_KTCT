int menu;

PImage fondo1, fondo2, fondo3, fondo4, fondo5, fondopuntoYFama, conteniendoVirus, fondoMRUSA, fondoNum, fondoTay, fondoPI,fondoHex, fondoMar;

// Punto y Fama
int d1, d2, d3, d4, g1, g2, g3, g4, famas, puntos, contIntentos;
int intentoLen = 0; // longitud actual de la String intento
int inputLen = 0;   
String intento, mensajeError = ""; 
boolean juegoIniciado, juegoTerminado;

// Fondo conteniendo virus
int vel = 10, columnas = 70, letrasPorColumna = 25, distancia = 15;  

void setup(){
  size(1000, 620);
  fondo1 = loadImage("fondo1.png");
  fondo2 = loadImage("fondo2.png");
  fondo3 = loadImage("fondo3.png");
  fondo4 = loadImage("fondo4.png");
  fondo5 = loadImage("fondo5.png");
  fondopuntoYFama = loadImage("fondopuntoYFama.png");
  fondoMRUSA = loadImage("fondoMRUSA.png");
  fondoNum = loadImage("fondoNum.png");
  fondoTay = loadImage("fondoTay.png");
  fondoPI = loadImage("fondoPI.png");
  fondoHex = loadImage("fondoHex.png");
  fondoMar = loadImage("fondoMar.png");
  conteniendoVirus = loadImage("conteniendoVirus.png");
  
  menu = 0;
  juegoIniciado = false;
  juegoTerminado = false;
  intento = "";

  // Inicializar pétalos
  
}

void draw(){
  if (menu == 0){
    background(fondo1);
  } else if (menu == 1){
    background(fondo2);
  } else if (menu == 2){
    background(fondo3);
  } else if (menu == 3){
    background(fondo4);
  } else if (menu == 4){
    background(fondo5);
  } else if (menu == 5) {
    puntoYFama();
  } else if (menu == 6){
    conteniendo_virus();
  }else if (menu ==7 ){
    margarita();
    
  } else if (menu == 8){
      MRusa();
  }else if (menu == 9){
    ClaveNum();
  } else if ( menu == 10){
    Taylor();
  } else if ( menu == 11){
    AproxPI();
  } else if (menu ==12){
    SistemasNUM();
  }
  
}

void mouseClicked(){
  
  if (menu == 0){
    menu = 1;
  }
  else if (menu == 1){
    if (mouseX > 269 && mouseX < 731 && mouseY > 133 && mouseY < 231){
      menu = 2;
    }
    if (mouseX > 269 && mouseX < 731 && mouseY > 261 && mouseY < 359){
      menu = 3;
    }
    if (mouseX > 269 && mouseX < 731 && mouseY > 388 && mouseY < 485){
      menu = 4;
    }
  }
  else if (menu == 2){
    if (mouseX > 28 && mouseX < 153 && mouseY > 50 && mouseY < 147){
      menu = 1;
    }
    if (mouseX > 269 && mouseX < 730 && mouseY > 133 && mouseY < 230){ 
      menu = 6; // Conteniendo Virus
    }
    if (mouseX > 269 && mouseX < 730 && mouseY > 261 && mouseY < 358){
      menu = 5;
      juegoIniciado = false;
      juegoTerminado = false;
    }
       if (mouseX > 269 && mouseX < 730 && mouseY > 389 && mouseY < 486){ 
         menu = 7;
      // Margarita

  } }
  else if (menu == 3){
    if (mouseX > 30 && mouseX < 150 && mouseY > 30 && mouseY < 100){
      menu = 1;
    }
    if (mouseX > 230 && mouseX < 850 && mouseY > 30 && mouseY < 140){
      menu = 8;
    }
    if (mouseX > 230 && mouseX < 850 && mouseY > 150 && mouseY < 210){
      menu = 9;
    }
    if (mouseX > 230 && mouseX < 850 && mouseY > 270 && mouseY < 360){
      menu = 10;
    }
    if (mouseX > 230 && mouseX < 850 && mouseY > 390 && mouseY < 470){
      menu = 11;
    }
    if (mouseX > 230 && mouseX < 850 && mouseY > 510 && mouseY < 590){
      menu = 12;
    }
  }else if (menu == 5){
    if (mouseX > 30 && mouseX < 150 && mouseY > 30 && mouseY < 70){
      menu = 2;
      juegoIniciado = false;
      juegoTerminado = false;
    }
  }
  else if (menu == 7){
     if(estado==2){
    p1=p2=p3=p4=p5=p6=p7=p8=p9=1;
    turno=1; ganador=false; estado=1; input=""; menu = 2;
  }
  } else if(menu == 8){
    if (estado == 3) {
    menu = 3;   
    estado = 1;
  }
  }else if (menu == 9){
     if (estado == 2) {
    menu = 3;   
    estado = 1;
  }
  } else if (menu == 10){
    if (estado == 4){
      menu = 3;
      estado = 1;
    }
  } else if (menu == 11){
        if (estado == 1) {
        estado = 2;
      }
    
      // AL TERMINAR → VOLVER AL MENÚ
      else if (estado == 3) {
    
        // AQUÍ VA TU VUELTA AL MENÚ PRINCIPAL:
        // estado = 0;  // ← descomenta esta línea cuando lo metas en tu menú
        menu = 1;
        input = "";
        estado = 1;
      }
    } else if(menu == 6){
        // Botón VOLVER (regresa a tu menú principal)
      if (mouseX > width - 170 && mouseX < width - 170 + 140 &&
          mouseY > 30         && mouseY < 30 + 40) {
        menu = 0;   // ← cambia esto si tu menú usa otro valor
      }
    
      // Botón MENÚ (si quieres que haga lo mismo)
      if (mouseX > 30 && mouseX < 150 &&
          mouseY > 30 && mouseY < 70) {
        menu = 0;
  }
    }
  
}


void keyPressed() {
  // --- MENU 5: punto y fama (intento) ---
  if (menu == 5 && !juegoTerminado) {
    if (key >= '0' && key <= '9') {

      // contar intento (equivalente a intentoLen)
      int contador = 0;
      int i = 0;
      while (i < intentoLen) {
        contador = contador + 1;
        i = i + 1;
      }

      if (contador < 4) {
        intento = intento + key;
        intentoLen = intentoLen + 1;
      }

    } else if (key == BACKSPACE) {

      if (intentoLen > 0) {
        String nuevoIntento = "";
        int i = 0;
        int limite = intentoLen - 1;
        while (i < limite) {
          nuevoIntento = nuevoIntento + intento.charAt(i);
          i = i + 1;
        }
        intento = nuevoIntento;
        intentoLen = intentoLen - 1;
      }

    } else if (key == ENTER) {

      int contador = 0;
      int i = 0;
      while (i < intentoLen) {
        contador = contador + 1;
        i = i + 1;
      }

      if (contador == 4) {
        validarIntento();
      } else {
        mensajeError = "Debes ingresar exactamente 4 dígitos";
      }
    }

  // --- MENU 8: MRusa ---
  } else if (menu == 8) {

    if (key >= '0' && key <= '9') {
      input = input + key;
      inputLen = inputLen + 1;
    }

    // borrar sin .length()
    if (keyCode == BACKSPACE) {
      if (inputLen > 0) {
        String nuevo = "";
        int j = 0;
        int limite = inputLen - 1;
        while (j < limite) {
          nuevo = nuevo + input.charAt(j);
          j = j + 1;
        }
        input = nuevo;
        inputLen = inputLen - 1;
      }
    }

    // confirmar con ENTER
    if (keyCode == ENTER || keyCode == RETURN) {
      if (estado == 1) {
        if (inputLen > 0) m = int(input);
        else m = 0;
        input = "";
        inputLen = 0;
        estado = 2;
      } else if (estado == 2) {
        if (inputLen > 0) n = int(input);
        else n = 0;
        input = "";
        inputLen = 0;
        estado = 3;
      }
    }

  // --- MENU 9: ClaveNum ---
  } else if (menu == 9) {

    if (key == BACKSPACE) {
      if (inputLen > 0) {
        String nuevo = "";
        int j = 0;
        int limite = inputLen - 1;
        while (j < limite) {
          nuevo = nuevo + input.charAt(j);
          j = j + 1;
        }
        input = nuevo;
        inputLen = inputLen - 1;
      }
    }

    if (key == ENTER || key == RETURN) {
      if (estado == 1) {
        if (inputLen > 0) numero = int(input);
        else numero = 0;
        estado = 2;
        input = "";
        inputLen = 0;
      }
    }

    // permitir números o guion
    if ((key >= '0' && key <= '9') || key == '-') {
      input = input + key;
      inputLen = inputLen + 1;
    }

  // --- MENU 10: Taylor ---
  } else if (menu == 10) {

    // borrar sin .length()
    if (key == BACKSPACE) {
      if (inputLen > 0) {
        String nuevo = "";
        int j = 0;
        int limite = inputLen - 1;
        while (j < limite) {
          nuevo = nuevo + input.charAt(j);
          j = j + 1;
        }
        input = nuevo;
        inputLen = inputLen - 1;
      }
    }

    if (key == ENTER || key == RETURN) {

      if (estado == 1) {
        if (inputLen > 0) opcion = int(input);
        else opcion = 0;
        if (opcion >= 1 && opcion <= 3) {
          estado = 2;
        }
        input = "";
        inputLen = 0;
      } else if (estado == 2) {
        if (inputLen > 0) x = float(input);
        else x = 0;
        estado = 3;
        input = "";
        inputLen = 0;
      } else if (estado == 3) {
        if (inputLen > 0) term = int(input);
        else term = 0;
        if (term >= 1) estado = 4;
        input = "";
        inputLen = 0;
      }
    }

    // permitir chars válidos
    if ((key >= '0' && key <= '9') || key == '-' || key == '.') {
      input = input + key;
      inputLen = inputLen + 1;
    }

  // --- MENU 12: SistemasNUM (hex -> dec) ---
  } else if (menu == 12) {

    if (estado == 1) {
      char c = Character.toLowerCase(key);
      if ((c >= '0' && c <= '9') || (c >= 'a' && c <= 'f')) {
        input = input + c;
        inputLen = inputLen + 1;
      }

      // borrar sin .length()
      if (key == BACKSPACE) {
        if (inputLen > 0) {
          String nuevo = "";
          int j = 0;
          int limite = inputLen - 1;
          while (j < limite) {
            nuevo = nuevo + input.charAt(j);
            j = j + 1;
          }
          input = nuevo;
          inputLen = inputLen - 1;
        }
      }

      // ENTER — convertir hex manualmente usando inputLen
      if (key == ENTER || key == RETURN) {

        int len = 0;
        int ii = 0;
        while (ii < inputLen) {
          len = len + 1;
          ii = ii + 1;
        }

        decimal = 0;
        valido = true;

        int pos = 0;
        while (pos < len) {
          char ch = input.charAt(pos);
          int valor = 0;
          if (ch >= '0' && ch <= '9') valor = ch - '0';
          else if (ch >= 'a' && ch <= 'f') valor = 10 + (ch - 'a');
          else valido = false;

          long pot = 1;
          int k = 0;
          int objetivo = len - 1 - pos;
          while (k < objetivo) {
            pot = pot * 16;
            k = k + 1;
          }

          decimal = decimal + valor * pot;
          pos = pos + 1;
        }

        estado = 2;
      }

    } else if (estado == 2) {
      if (key == 'm' || key == 'M') {
        menu = 3;
        estado = 1;
        input = "";
        inputLen = 0;
        decimal = 0;
        valido = true;
      }
    }

  // --- MENU 6: conteniendo_virus ---
  } else if (menu == 6) {

    if (key == ' ') {
      if (virusJugador > 0) {
        turnoEnCurso = true;
      } else {
        mensaje = "No tienes más virus. El juego ha terminado.";
        virusJugador = 10;
        menu = 2;
      }
    }

  // --- MENU 7: La margarita (selección 1 o 2 fichas) ---
  } else if (menu == 7) {

    // entrada de cantidad (1 o 2)
    if (esperandoCantidad) {
      if (key == '1' || key == '2') {
        input = "" + key;
        inputLen = 1;
      }
    } else {
      // ingreso de fichas
      if ((key >= '1' && key <= '9') || key == ',') {
        input = input + key;
        inputLen = inputLen + 1;
      }
    }

    // borrar sin .length()
    if (key == BACKSPACE) {
      if (inputLen > 0) {
        String nuevo = "";
        int j = 0;
        int limite = inputLen - 1;
        while (j < limite) {
          nuevo = nuevo + input.charAt(j);
          j = j + 1;
        }
        input = nuevo;
        inputLen = inputLen - 1;
      }
    }

    if (key == ENTER || key == RETURN) {

      if (esperandoCantidad && inputLen > 0) {

        int val = 0;
        if (inputLen >= 1) {
          char ch0 = input.charAt(0);
          if (ch0 >= '0' && ch0 <= '9') val = ch0 - '0';
        }
        numFichasTurno = val;
        if (numFichasTurno < 1) numFichasTurno = 1;
        if (numFichasTurno > 2) numFichasTurno = 2;
        input = "";
        inputLen = 0;
        esperandoCantidad = false;

      } else if (!esperandoCantidad && inputLen > 0) {

        // separar fichas sin usar length
        char f1 = ' ';
        char f2 = ' ';
        int contador = 0;
        int i = 0;
        while (contador < numFichasTurno && i < inputLen) {
          char c = input.charAt(i);
          if (c >= '1' && c <= '9') {
            if (contador == 0) f1 = c;
            else f2 = c;
            contador = contador + 1;
          }
          i = i + 1;
        }

        // validar adyacencia
        boolean adyacentes = true;
        if (numFichasTurno == 2) {
          adyacentes = false;
          if ((f1=='1'&&(f2=='9'||f2=='2'))||(f1=='2'&&(f2=='1'||f2=='3'))||
              (f1=='3'&&(f2=='2'||f2=='4'||f2=='7'))||(f1=='4'&&(f2=='3'||f2=='5'||f2=='6'))||
              (f1=='5'&&(f2=='4'||f2=='6'))||(f1=='6'&&(f2=='4'||f2=='5'||f2=='7'))||
              (f1=='7'&&(f2=='3'||f2=='6'||f2=='8'))||(f1=='8'&&(f2=='7'||f2=='9'))||
              (f1=='9'&&(f2=='1'||f2=='8'))) {
            adyacentes = true;
          }
          if (!adyacentes) {
            input = "";
            inputLen = 0;
            esperandoCantidad = true;
            // limpiamos y volvemos a pedir cantidad
          }
        }

        // eliminar fichas (si f1/f2 válidas)
        if (f1=='1') p1=0; if (f1=='2') p2=0; if (f1=='3') p3=0;
        if (f1=='4') p4=0; if (f1=='5') p5=0; if (f1=='6') p6=0;
        if (f1=='7') p7=0; if (f1=='8') p8=0; if (f1=='9') p9=0;

        if (numFichasTurno == 2) {
          if (f2=='1') p1=0; if (f2=='2') p2=0; if (f2=='3') p3=0;
          if (f2=='4') p4=0; if (f2=='5') p5=0; if (f2=='6') p6=0;
          if (f2=='7') p7=0; if (f2=='8') p8=0; if (f2=='9') p9=0;
        }

        input = "";
        inputLen = 0;
        esperandoCantidad = true;
        turno = (turno == 1) ? 2 : 1;
      }
    }
  }else if (menu == 11) {

  // -------------------------
  // ESTADO 1 → RECIBIR INPUT
  // -------------------------
  if (estado == 1) {

    // INGRESAR NÚMEROS
    if (key >= '0' && key <= '9') {
      input = input + key;
      inputLen = inputLen + 1;
    }

    // BORRAR SIN .length()
    if (key == BACKSPACE) {
      if (inputLen > 0) {
        String nuevo = "";
        int j = 0;
        int limite = inputLen - 1;
        while (j < limite) {
          nuevo = nuevo + input.charAt(j);
          j = j + 1;
        }
        input = nuevo;
        inputLen = inputLen - 1;
      }
    }

    // AVANZAR AL CÁLCULO
    if (key == ENTER || key == RETURN) {

      // convertir input → entero N sin .length()
      n = 0;
      int k = 0;
      while (k < inputLen) {
        int dig = input.charAt(k) - '0';
        n = n * 10 + dig;
        k = k + 1;
      }

      estado = 2;
    }
  }

  // -------------------------
  // ESTADO 3 → VOLVER AL MENÚ
  // -------------------------
  else if (estado == 3) {

    // cualquier tecla vuelve al menú
    if (key != 0) {

      menu = 3;      // <- referencia a tu menú principal
      estado = 1;
      input = "";
      inputLen = 0;
      texto = "";
    }
  }
}
}



  
  
