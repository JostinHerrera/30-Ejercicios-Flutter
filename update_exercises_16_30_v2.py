from pathlib import Path

base = Path(r"c:\Users\Usuario\Documents\proyectosflutter\ejerciciosflutter\lib\exercises")

descriptions = {
    16: 'Este programa registra personas en deportes y muestra conteos hasta 400 registros.',
    17: 'Este programa calcula y muestra el total según edad y tipo de ciudadano.',
    18: 'Este programa genera ID y opciones para una votación electrónica simulada.',
    19: 'Este programa ordena y evalúa conjuntos de números ingresados.',
    20: 'Este programa resuelve ecuaciones cuadráticas con coeficientes a, b y c.',
    21: 'Este programa calcula la suma de números pares entre los valores ingresados.',
    22: 'Este programa calcula totales y descuentos para ventas de productos.',
    23: 'Este programa evalúa el promedio y clasifica el resultado académico.',
    24: 'Este programa calcula las estadísticas y porcentajes de una clase.',
    25: 'Este programa calcula el mayor, menor y promedio de 10 números.',
    26: 'Este programa trabaja con vectores para hallar pares e impares.',
    27: 'Este programa calcula finanzas en una nómina como bruto, neto e impuestos.',
    28: 'Este programa cuenta y describe los caracteres de una palabra ingresada.',
    29: 'Este programa determina si un número es primo y otros resultados.',
    30: 'Este programa realiza un juego de adivinar un número aleatorio.'
}

for i in range(16, 31):
    path = base / f"exercise_{i}.dart"
    if not path.exists():
        print(f"No existe {path}")
        continue

    lines = path.read_text(encoding='utf-8').splitlines()
    new_lines = []
    inserted = False

    # Encontrar segunda cabecera const Text con fontSize 20 ó 22
    header_index = None
    for idx, line in enumerate(lines):
        if line.strip() == 'const Text(':
            # check next lines for style size and content heading
            if idx + 2 < len(lines) and 'style: TextStyle' in lines[idx+2] and ('fontSize: 20' in lines[idx+2] or 'fontSize: 22' in lines[idx+2]):
                # skip first generic program text: comprobamos si el texto no es el inicial
                if idx + 1 < len(lines) and "'Este programa" in lines[idx+1]:
                    continue
                # primer (o segundo) header encontrado
                header_index = idx
                break

    if header_index is None:
        print(f"No encontré cabecera en ejercicio {i}")
        continue

    # Si ya existe texto explicativo justo después del SizedBox, saltar
    # Encontrar el índice con SizedBox después de la cabecera
    idx = header_index
    while idx < len(lines) and 'const SizedBox(height: 20)' not in lines[idx]:
        idx += 1

    if idx + 1 < len(lines) and "Este programa" in lines[idx+1]:
        print(f"Ya existe texto explicativo en ejercicio {i}")
        continue

    # Insertar después de esta línea
    lines.insert(idx + 1, '            const SizedBox(height: 10),')
    lines.insert(idx + 2, '            const Text(')
    lines.insert(idx + 3, f"              '{descriptions.get(i, 'Este programa realiza el ejercicio indicado.')}')")
    lines.insert(idx + 4, '              style: TextStyle(fontSize: 16),')
    lines.insert(idx + 5, '              textAlign: TextAlign.center,')
    lines.insert(idx + 6, '            ),')
    lines.insert(idx + 7, '            const SizedBox(height: 20),')

    path.write_text('\n'.join(lines), encoding='utf-8')
    print(f"Actualizado ejercicio {i}")

print("Terminado v2")
