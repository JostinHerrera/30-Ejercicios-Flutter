import re
from pathlib import Path

base = Path(r"c:\Users\Usuario\Documents\proyectosflutter\ejerciciosflutter\lib\exercises")

for i in range(16, 31):
    path = base / f"exercise_{i}.dart"
    if not path.exists():
        print(f"No existe {path}")
        continue

    text = path.read_text(encoding="utf-8")

    # Evitar duplicar si ya se insertó descripción específica bajo el título.
    if "Este programa" in text[text.find("const Text(", text.find("const Text(")+1):]:
        # Si segunda block ya tiene texto contextual, saltar.
        match = re.search(r"const Text\(\n\s*'Este programa.*?", text)
        if match:
            # si esta frase aparece después de 2a const Text?, quizás ya está hecho. Verificar
            idxSecondText = [m.start() for m in re.finditer(r"const Text\(", text)]
            if len(idxSecondText) >= 2 and text.find("Este programa", idxSecondText[1], idxSecondText[1] + 300) != -1:
                print(f"Ya tiene descripción específica: {path.name}")
                continue

    # Ubicar la segunda const Text (título) y la sizebox siguiente
    positions = [m.start() for m in re.finditer(r"const Text\\(", text)]
    if len(positions) < 2:
        print(f"No hay segundo titulo en {path.name}")
        continue

    second_pos = positions[1]
    after_second = text[second_pos:]

    # Encuentra el bloque terminador del segundo Text
    close_block = after_second.find("const SizedBox(height: 20),")
    if close_block == -1:
        print(f"No se encontró el SizedBox luego del segundo texto en {path.name}")
        continue

    insert_after = second_pos + close_block + len("const SizedBox(height: 20),")

    # insert description solo si no está aun
    snippet_after = text[insert_after: insert_after + 300]
    if "Este programa" in snippet_after:
        print(f"Ya insertado en {path.name}")
        continue

    # Generar texto según el archivo (para mejor contexto)
    filename = path.name
    description = {
        16: 'Este programa registra personas en deportes y muestra conteos hasta 400 registros.',
        17: 'Este programa calcula y muestra el total según edad y tipo de ciudadano.',
        18: 'Este programa genera id y opciones para una votación electrónica simulada.',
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
    }.get(i, 'Este programa realiza el ejercicio específico.').strip()

    insertion = f"\n            const SizedBox(height: 10),\n            const Text(\n              '{description}',\n              style: TextStyle(fontSize: 16),\n              textAlign: TextAlign.center,\n            ),\n            const SizedBox(height: 20),"

    new_text = text[:insert_after] + insertion + text[insert_after:]
    path.write_text(new_text, encoding="utf-8")
    print(f"Actualizado {path.name}")

print("Terminado")
