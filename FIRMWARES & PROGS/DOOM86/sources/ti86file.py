"""Fichiers de la TI-86 (.86p, .86s, .86g) : en-tete **TI86**, variables, somme de controle."""
import struct

def var(type_, name, content):
    """Variable : contenu tel qu'il est range dans la calculatrice, precede de sa taille sur 2 octets."""
    data = struct.pack('<H', len(content)) + bytes(content)
    nm = name.encode('latin-1')
    assert 1 <= len(nm) <= 8
    return (type_, nm, data)

def program(name, code):
    """Programme assembleur sous forme compilee : 8Eh 28h puis le code machine (lance en D748h)."""
    return var(0x12, name, b'\x8e\x28' + bytes(code))

def string(name, content):
    return var(0x0C, name, content)

def write(path, variables, comment='Diolum'):
    d = bytearray()
    for t, nm, data in variables:
        h = struct.pack('<HB B', len(data), t, len(nm)) + nm + b' ' * (8 - len(nm))
        d += struct.pack('<H', 12) + h + struct.pack('<H', len(data)) + data
    c = comment.encode('latin-1')[:42].ljust(42, b'\0')
    out = b'**TI86**\x1a\x0a\x00' + c + struct.pack('<H', len(d)) + bytes(d) + struct.pack('<H', sum(d) & 0xFFFF)
    open(path, 'wb').write(out)
