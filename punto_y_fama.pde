void puntoYFama() {
  background(fondopuntoYFama);
  
  if (!juegoIniciado) {
    iniciarJuego();
    juegoIniciado = true;
  }
  
  // Instrucciones
  textSize(18);
  text("Adivina el código de 4 dígitos diferentes", width/2, 150);
  text("FAMA: dígito correcto en posición correcta", width/2, 180);
  text("PUNTO: dígito correcto en posición incorrecta", width/2, 200);
  
  // Intentos realizados
  textSize(20);
  text("Intentos: " + contIntentos, width/2, 230);
  
  if (!juegoTerminado) {
    // Mostrar campo de entrada
    textSize(24);
    text("Ingresa tu intento (4 dígitos):", width/2, 360);
    
    // Mostrar el intento actual
    fill(200, 200, 255);
    rect(width/2 - 100, 270, 200, 50, 10);
    fill(0);
    textSize(32);
    text(intento, width/2, 305);
    
    // Mostrar mensaje de error si existe
    if (!mensajeError.equals("")) {
      fill(255, 0, 0);
      textSize(20);
      text(mensajeError, width/2, 340);
    }
    
    // Mostrar resultado del último intento
    if (contIntentos > 0) {
      fill(255, 255, 0);
      textSize(28);
      text("Famas: " + famas + " | Puntos: " + puntos, width/2, 390);
    }
    
    // Instrucciones
    fill(255);
    textSize(16);
    text("Escribe los números y presiona ENTER", width/2, 420);
    text("Presiona BACKSPACE para borrar", width/2, 445);
    
  } else {
    // Juego terminado
    fill(0, 255, 0);
    textSize(36);
    text("¡CÓDIGO DESCUBIERTO!", width/2, 280);
    
    textSize(28);
    fill(255);
    text("Código: " + d1 + d2 + d3 + d4, width/2, 330);
    text("Intentos totales: " + contIntentos, width/2, 370);
    
    // Mostrar nivel de seguridad
    String nivelSeguridad;
    if (contIntentos >= 1 && contIntentos <= 3) {
      nivelSeguridad = "MUY INSEGURO";
    } else if (contIntentos <= 6) {
      nivelSeguridad = "DÉBIL";
    } else if (contIntentos <= 10) {
      nivelSeguridad = "MODERADO";
    } else if (contIntentos <= 20) {
      nivelSeguridad = "SEGURO";
    } else {
      nivelSeguridad = "MUY SEGURO";
    }
    
    fill(255, 200, 0);
    textSize(24);
    text("Nivel de seguridad: " + nivelSeguridad, width/2, 420);
    
    // Botón para jugar de nuevo
    fill(100, 200, 100);
    rect(width/2 - 100, 470, 200, 50, 10);
    fill(0);
    textSize(20);
    text("JUGAR DE NUEVO", width/2, 502);
    
    // Detectar clic en botón jugar de nuevo
    if (mousePressed && mouseX > width/2 - 100 && mouseX < width/2 + 100 
        && mouseY > 470 && mouseY < 520) {
      juegoIniciado = false;
      juegoTerminado = false;
      intento = "";
    }
  }
  
  // Botón regresar al menú
  fill(200, 100, 100);
  rect(30, 30, 120, 40, 10);
  fill(255);
  textSize(18);
  textAlign(CENTER);
  text("MENÚ", 90, 55);
}

void iniciarJuego() {
  // Generar 4 dígitos distintos
  d1 = int(random(10));
  do { d2 = int(random(10)); } while (d2 == d1);
  do { d3 = int(random(10)); } while (d3 == d1 || d3 == d2);
  do { d4 = int(random(10)); } while (d4 == d1 || d4 == d2 || d4 == d3);
  
  contIntentos = 0;
  famas = 0;
  puntos = 0;
  intento = "";
  mensajeError = "";
  
  println("Código generado: " + d1 + d2 + d3 + d4);
}

void validarIntento() {
  boolean intentoValido = true;
  int numeroIntento = int(intento);
  g4 = numeroIntento % 10;
  g3 = (numeroIntento / 10) % 10;
  g2 = (numeroIntento / 100) % 10;
  g1 = (numeroIntento / 1000) % 10;
  
  if ((g1 == g2) || (g1 == g3) || (g1 == g4) || 
      (g2 == g3) || (g2 == g4) || (g3 == g4)) {
    mensajeError = "Todos los dígitos deben ser diferentes";
    intentoValido = false;
  }
  
  if (intentoValido) {
    mensajeError = "";
    famas = 0;
    puntos = 0;
    contIntentos++;
    
    if (g1 == d1) famas++;
    if (g2 == d2) famas++;
    if (g3 == d3) famas++;
    if (g4 == d4) famas++;
    
    if (g1 != d1 && (g1 == d2 || g1 == d3 || g1 == d4)) puntos++;
    if (g2 != d2 && (g2 == d1 || g2 == d3 || g2 == d4)) puntos++;
    if (g3 != d3 && (g3 == d1 || g3 == d2 || g3 == d4)) puntos++;
    if (g4 != d4 && (g4 == d1 || g4 == d2 || g4 == d3)) puntos++;
    
    if (famas == 4) juegoTerminado = true;
    
    intento = "";
  }
}
