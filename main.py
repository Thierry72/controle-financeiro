from entradas import ler_inteiro
from telas import (cadastrar_transacao, mostrar_transacoes, mostrar_resumo, filtrar_por_mes, excluir_transacao)

opcao = 0

while opcao != 6:
    print("=== Controle Financeiro ===\n")
    print("1) Cadastrar transação")
    print("2) Listar transações")
    print("3) Resumo")
    print("4) Filtrar por mês")
    print("5) Excluir transação")
    print("6) Sair")

    opcao = ler_inteiro("\nEscolha: ", 1, 6)
    if opcao is None:
        opcao = 6

    if opcao == 1:
        cadastrar_transacao()
    elif opcao == 2:
        mostrar_transacoes()
    elif opcao == 3:
        mostrar_resumo()
    elif opcao == 4:
        filtrar_por_mes()
    elif opcao == 5:
        excluir_transacao()

print("\nSaindo...")