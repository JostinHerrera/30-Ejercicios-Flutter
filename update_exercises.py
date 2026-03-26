from pathlib import Path

files = [f'lib/exercises/exercise_{i}.dart' for i in range(9, 16)]

for fpath in files:
    path = Path(fpath)
    if not path.exists():
        print('missing', fpath)
        continue

    text = path.read_text(encoding='utf-8')

    # remove generic interim block if present
    generic_block = (
        "            const SizedBox(height: 10),\n"
        "            const Text(\n"
        "              'Este programa realiza el ejercicio indicado: ingrese los datos requeridos y presione el botón para ver el resultado.',\n"
        "              style: TextStyle(fontSize: 16),\n"
        "              textAlign: TextAlign.center,\n"
        "            ),\n"
        "            const SizedBox(height: 20),\n"
    )
    if generic_block in text:
        text = text.replace(generic_block, '')

    # avoid applying again
    if 'Este programa procesa el valor ingresado' in text:
        print('already updated', fpath)
        path.write_text(text, encoding='utf-8')
        continue

    lines = text.splitlines(True)

    ingreso_index = None
    for i in range(len(lines) - 1):
        if 'const Text(' in lines[i] and "'Ingrese" in lines[i + 1]:
            ingreso_index = i
            break

    if ingreso_index is None:
        print('no ingreso', fpath)
        continue

    sized_index = None
    for j in range(ingreso_index, len(lines)):
        if 'const SizedBox(height: 20),' in lines[j]:
            sized_index = j
            break

    if sized_index is None:
        print('no sized', fpath)
        continue

    insertion = [
        '            const SizedBox(height: 10),\n',
        '            const Text(\n',
        "              'Este programa procesa el valor ingresado y muestra el resultado del ejercicio.',\n",
        '              style: TextStyle(fontSize: 16),\n',
        '              textAlign: TextAlign.center,\n',
        '            ),\n',
        '            const SizedBox(height: 20),\n',
    ]

    lines = lines[:sized_index + 1] + ['\n'] + insertion + lines[sized_index + 1:]

    path.write_text(''.join(lines), encoding='utf-8')
    print('updated', fpath)
