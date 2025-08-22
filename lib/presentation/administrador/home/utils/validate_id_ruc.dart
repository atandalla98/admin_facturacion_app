// Valida una cédula o RUC según el algoritmo proporcionado
bool verificaCedula(List<int> cedula) {
  if (cedula.length < 10) return false;

  int par = 0, impar = 0;

  // Sumar posiciones pares multiplicadas por 2
  for (int i = 0; i < 9; i += 2) {
    int aux = 2 * cedula[i];
    if (aux > 9) aux -= 9;
    par += aux;
  }

  // Sumar posiciones impares
  for (int i = 1; i < 9; i += 2) {
    impar += cedula[i];
  }

  // Calcular el dígito verificador
  int suma = par + impar;
  int verifi = suma % 10 != 0 ? 10 - (suma % 10) : 0;

  return verifi == cedula[9];
}

bool verificaPersonaJuridica(List<int> cedula) {
  int aux = 0, prod, veri;

  // Sumar las posiciones 10 a 12
  veri = cedula[10] + cedula[11] + cedula[12];

  if (veri > 0) {
    // Coeficientes para persona jurídica
    List<int> coeficiente = [4, 3, 2, 7, 6, 5, 4, 3, 2];

    // Cálculo del producto acumulado
    for (int i = 0; i < 9; i++) {
      prod = cedula[i] * coeficiente[i];
      aux += prod;
    }

    // Cálculo del dígito verificador
    if (aux % 11 == 0) {
      veri = 0;
    } else if (aux % 11 == 1) {
      return false;
    } else {
      aux = aux % 11;
      veri = 11 - aux;
    }

    // Verificar que el dígito verificador coincida con el noveno dígito
    return veri == cedula[9];
  } else {
    return false;
  }
}

bool verificaSectorPublico(List<int> cedula) {
  int aux = 0, prod, veri;

  // Sumar las posiciones 9 a 12
  veri = cedula[9] + cedula[10] + cedula[11] + cedula[12];

  if (veri > 0) {
    // Coeficientes para sector público
    List<int> coeficiente = [3, 2, 7, 6, 5, 4, 3, 2];

    // Cálculo del producto acumulado
    for (int i = 0; i < 8; i++) {
      prod = cedula[i] * coeficiente[i];
      aux += prod;
    }

    // Cálculo del dígito verificador
    if (aux % 11 == 0) {
      veri = 0;
    } else if (aux % 11 == 1) {
      return false;
    } else {
      aux = aux % 11;
      veri = 11 - aux;
    }

    // Verificar que el dígito verificador coincida con el octavo dígito
    return veri == cedula[8];
  } else {
    return false;
  }
}


bool verificaIdentificacion(String identificacion) {
  // if (identificacion.length != 13) return false;

  // Convertir a lista de enteros
  List<int> cedula = identificacion.split('').map(int.parse).toList();

  // Validar código de provincia
  int provincia = int.parse(identificacion.substring(0, 2));
  if (provincia < 1 || provincia > 24) return false;

    // Verificar si el RUC termina en '002'
  if (identificacion.endsWith('002')) {
    return false; // Invalida el RUC si termina en '002'
  }

  // Determinar el tipo de RUC o cédula según el tercer dígito
  int tercerDigito = cedula[2];
  if (tercerDigito < 6) {
    // Cédula o RUC de persona natural
    return verificaCedula(cedula);
  } else if (tercerDigito == 6) {
    // RUC del sector público
    return verificaSectorPublico(cedula);
  } else if (tercerDigito == 9) {
    // RUC de persona jurídica
    return verificaPersonaJuridica(cedula);
  }

  return false;
}

