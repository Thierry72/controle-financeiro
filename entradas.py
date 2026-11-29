import math
from datetime import datetime, date
import mysql.connector
import database

def ler_descricao(mensagem):
    texto = ""
    while texto == "":
        try:
            texto = input(mensagem).strip().capitalize()
        except (EOFError, KeyboardInterrupt):
            print("\nEntrada Cancelada.\n")
            return None
        
        if texto == "":
            print("O campo não pode ficar vazio.\n")
        elif not any(letra.isalpha() for letra in texto):
            print("O texto precisa ter pelo menos uma letra.\n")
            texto = ""
    return texto

def ler_categoria(mensagem, tipo):
    try:
        categorias = database.listar_categorias(tipo)
    except mysql.connector.Error:
        print("\nErro ao ler as categorias no banco de dados.\n")
        return None

    print(mensagem)
    print()
    for contagem, categoria in enumerate(categorias, start = 1):
        print(f"{contagem}) {categoria[1]}")
    print()
    numero = ler_inteiro("Categoria: ", 1, len(categorias))
    if numero is None:
        return None

    return categorias[numero - 1][0]

def ler_valor(mensagem):
    numero = None
    while numero is None:
        try:
            texto = input(mensagem).strip().replace(",",".")
            numero = float(texto)
        except ValueError:
            print("Valor Inválido. Digite só números, ex: 120,50\n")
        except (EOFError, KeyboardInterrupt):
            print ("\nEntrada cancelada.\n")
            return None

        if numero is not None:
            if not math.isfinite(numero):
                print("Valor inválido. Digite um número normal, ex: 120,50\n")
                numero = None
            elif numero <= 0:
                    print("O valor precisa ser maior que zero.\n")
                    numero = None
            elif numero > 99999999.99:
                    print("Valor alto demais.\n")
                    numero = None
    return round(numero, 2)

def ler_data(mensagem):
    data = None
    while data is None:
        try:
            texto = input(mensagem).strip()
            data = datetime.strptime(texto, "%d/%m/%Y").date()
        except ValueError:
            print("Data inválida. Use dd/mm/aaaa, ex: 01/01/2000\n")
        except (EOFError, KeyboardInterrupt):
            print("\nEntrada Cancelada.\n")
            return None

        if data is not None and data > date.today():
            print("A data não pode ser futura.\n")
            data = None
    return data

def ler_inteiro(mensagem, minimo, maximo):
    numero = None
    while numero is None:
        try:
            texto = input(mensagem).strip()
            numero = int(texto)
        except ValueError:
            print("Valor Inválido. Digite só números inteiros.\n")
        except (EOFError, KeyboardInterrupt):
            print ("\nEntrada cancelada.\n")
            return None
    
        if numero is not None:
            if numero < minimo or numero > maximo:
                    print(f"O número precisa estar entre {minimo} e {maximo}.\n")
                    numero = None
    return numero

def ler_confirmacao(mensagem):
    resposta = ""
    while resposta not in ("s", "n"):
        try:
            resposta = input(mensagem).strip().lower()
        except (EOFError, KeyboardInterrupt):
            print("\nEntrada cancelada.")
            return None
        
        if resposta not in ("s", "n"):
            print("Responda com 's' para sim ou 'n' para não.")
    return resposta == "s"

def ler_tipo(mensagem):
    print(mensagem)
    print("\n1) Receita")
    print("2) Despesa\n")

    opcao = ler_inteiro("Tipo: ", 1, 2)
    if opcao is None:
        return None

    if opcao == 1:
        return "Receita"
    else:
        return "Despesa"