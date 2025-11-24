int estado = 1;

String input = "", texto = "";  
int m, n, numero = 0, clave = 0, term= 0, opcion = 0, i , denominador, signo;
double x = 0, seno = 0, coseno = 0, tang = 0, cot = 0, sec = 0, csc = 0, pi , termino, suma;
long decimal = 0;
boolean valido = true, mostrarResultado = false;
void MRusa(){
   background(fondoMRUSA);
    textSize(28);


  if (estado == 1) {
    text("Digite m (entero positivo):", 100, 150);
    text(input, 100, 200);
  }

  else if (estado == 2) {
    text("Digite n (entero positivo):", 100, 150);
    text(input, 100, 200);
  }

  else if (estado == 3) {

    int a = m;
    int b = n;
    int suma = 0;
    // Multiplicación rusa
    while (a >= 1) {
      if (a % 2 != 0) {
        suma = suma + b;
      }
      a = a / 2;
      b = b * 2;
    }
    text("Resultado = " + suma, 100, 150);
  }
}

void ClaveNum(){
    background(fondoNum);
    textSize(28);


    if (estado == 1) {
      text("Ingrese un número:", 50, 120);
      text(input, 50, 160);
    } 
    else if (estado == 2) {
      text("Número = " + numero, 50, 140);
      text("Clave = " + clave, 50, 180);
      text("Click para regresar...", 50, 240);
    } 
    if (estado == 1) {
      text("Ingrese un número:", 50, 120);
      text(input, 50, 160);
    } 
    else if (estado == 2) {
  
 
      int n = abs(numero);  
  
      while (n >= 10) {
        int suma = 0;
        int temp = n;
        while (temp > 0) {
          suma += temp % 10;
          temp /= 10;
        }
        n = suma;
      }
  
      clave = n;
      
  
      text("Número = " + numero, 50, 140);
      text("Clave = " + clave, 50, 180);
      text("Click para continuar...", 50, 240);
    } 
}

void Taylor(){
     background(fondoTay);
     textSize(28);
   if (estado == 1) {
    text("1. Calcular seno(x)", 50, 120);
    text("2. Calcular coseno(x)", 50, 160);
    text("3. Calcular todas (sen, cos, tan, cot, sec, csc)", 50, 200);
    text("Ingrese opción:", 50, 250);
    text(input, 50, 290);
  }


  // ESTADO 2 — INGRESAR x

  else if (estado == 2) {
    text("Ingrese x en radianes:", 50, 150);
    text(input, 50, 190);
  }


  // ESTADO 3 — INGRESAR # DE TÉRMINOS

  else if (estado == 3) {
    text("Ingrese número de términos (>=1):", 50, 150);
    text(input, 50, 190);
  }

  // ESTADO 4 — MOSTRAR RESULTADOS
 
  else if (estado == 4) {
    // --- SENO ---
    seno = 0;
    for (int k = 0; k < term; k++) {

      int exp = 2 * k + 1;

      double pot = 1;
      for (int p = 1; p <= exp; p++) {
        pot = pot * x;
      }

      double fact = 1;
      for (int f = 1; f <= exp; f++) {
        fact = fact * f;
      }

      double signo;
      if (k % 2 == 0) {
        signo = 1;
      } else {
        signo = -1;
      }

      double termino = signo * (pot / fact);
      seno += termino;
    }

    // --- COSENO ---
    coseno = 0;
    for (int k = 0; k < term; k++) {

      int exp = 2 * k;

      double pot = 1;
      for (int p = 1; p <= exp; p++) {
        pot = pot * x;
      }

      double fact = 1;
      for (int f = 1; f <= exp; f++) {
        fact = fact * f;
      }

      double signo;
      if (k % 2 == 0) {
        signo = 1;
      } else {
        signo = -1;
      }

      double termino;

      if (exp == 0) {
        termino = signo * 1;
      } else {
        termino = signo * (pot / fact);
      }

      coseno += termino;
    }


    if (opcion == 3) {

      // tangente
      if (coseno != 0) {
        tang = seno / coseno;
      } else {
        tang = Double.NaN;
      }

      // secante
      if (coseno != 0) {
        sec = 1.0 / coseno;
      } else {
        sec = Double.NaN;
      }

      // cotangente
      if (seno != 0) {
        cot = coseno / seno;
      } else {
        cot = Double.NaN;
      }

      // cosecante
      if (seno != 0) {
        csc = 1.0 / seno;
      } else {
        csc = Double.NaN;
      }
    }


    // MOSTRAR RESULTADOS
   
    text("x = " + x, 50, 120);
    text("Términos = " + term, 50, 160);

    if (opcion == 1 || opcion == 3) text("sen(x) ≈ " + seno, 50, 220);
    if (opcion == 2 || opcion == 3) text("cos(x) ≈ " + coseno, 50, 260);

    if (opcion == 3) {
      text("tan(x) ≈ " + tang, 50, 300);
      text("cot(x) ≈ " + cot, 50, 330);
      text("sec(x) ≈ " + sec, 300, 300);
      text("csc(x) ≈ " + csc, 300, 330);
    }

    text("Click para continuar...", 50, 390);
  }

}

void AproxPI(){
  background(fondoPI);
  textSize(28);
  if (estado == 1) {
      
      text("Ingrese la cantidad de términos:", 20, 160);
      text(input, 20, 200);
      
      text("Dale click para avanzar..", 20, 240);
    }
  
    // --------------------------
    // ESTADO 2 → CÁLCULO
    // --------------------------
    else if (estado == 2) {
  
      n = int(input);
  
      suma = 0;
      denominador = 1;
      signo = 1;
      i = 1;
  
      //texto = "Cálculo de los términos:\n\n";
  
      while (i <= n) {
  
        termino = signo * (1.0 / denominador);
        suma = suma + termino;
  
        if (signo == 1) {
          //texto += "Término " + i + ": + 1/" + denominador + " = " + termino + "\n";
        } else {
          //texto += "Término " + i + ": - 1/" + denominador + " = " + termino + "\n";
        }
  
        denominador = denominador + 2;
  
        if (signo == 1) {
          signo = -1;
        } else {
          signo = 1;
        }
  
        i = i + 1;
      }
  
      pi = 4 * suma;
  
      texto += "\n=== RESULTADOS ===\n";
      texto += "Suma de términos: " + suma + "\n";
      texto += "Aproximación de PI: " + pi + "\n";
      texto += "Valor real de PI: " + Math.PI + "\n";
      texto += "Error: " + Math.abs(Math.PI - pi)*100 + "%"+"\n";
      texto += "\n(Haz click para volver al menú)\n";
  
      estado = 3;  
    }
  
    // --------------------------
    // ESTADO 3 → MOSTRAR RESULTADOS
    // --------------------------
    else if (estado == 3) {
      text(texto, 20, 100);
    }
  }
  
void SistemasNUM(){
  background(fondoHex);
  fill(255);
  textSize(40);
  if (estado == 1) {
    text("Ingrese un número hexadecimal:", 50, 200);
    text(input, 50, 250);
    text("BACKSPACE para borrar, ENTER para convertir", 50, 300);
  } else if (estado == 2) {
    if (valido) text("Equivalente decimal: " + decimal, 50, 250);
    else text("Carácter inválido detectado!", 50, 250);
    text("Presiona 'M' para volver al menú", 50, 300);
  }
}
