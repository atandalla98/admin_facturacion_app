int calcularDigitoVerificadorClaveAcceso(String claveAcceso) {
  // Pesos cíclicos del módulo 11 (2 a 7)
  final List<int> pesos = [2, 3, 4, 5, 6, 7];
  int suma = 0;
  int pesoIndex = 0;

  // Recorrer la clave de acceso de derecha a izquierda
  for (int i = claveAcceso.length - 1; i >= 0; i--) {
    // Obtener el dígito como entero
    int digito = int.parse(claveAcceso[i]);
    // Multiplicar el dígito por el peso correspondiente
    suma += digito * pesos[pesoIndex];
    // Avanzar al siguiente peso, reiniciar si supera el índice
    pesoIndex = (pesoIndex + 1) % pesos.length;
  }

  // Calcular el residuo de la suma con módulo 11
  int residuo = suma % 11;
  // Calcular el dígito verificador
  int digitoVerificador = 11 - residuo;

  // Reglas especiales para el dígito verificador
  if (digitoVerificador == 11) {
    return 0;
  } else if (digitoVerificador == 10) {
    return 1;
  }

  return digitoVerificador;
}
