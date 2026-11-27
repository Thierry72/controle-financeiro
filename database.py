import os
import mysql.connector
from dotenv import load_dotenv

load_dotenv()

def conectar():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME"),
    )

def listar_categorias(tipo):
    conexao = conectar()
    cursor = conexao.cursor()
    try:
        sql = """
            SELECT id, nome FROM categorias
            WHERE tipo = %s
            ORDER BY id
        """
        cursor.execute(sql, (tipo,))
        return cursor.fetchall()
    finally:
        cursor.close()
        conexao.close()

def inserir_transacao(tipo, descricao, valor, data, categoria_id):
    conexao = conectar()
    cursor = conexao.cursor()
    try:
        sql = """
            INSERT INTO transacoes (tipo, descricao, valor, data, categoria_id)
            VALUES (%s, %s, %s, %s, %s)
        """
        cursor.execute(sql, (tipo, descricao, valor, data, categoria_id))
        conexao.commit()
    finally:
        cursor.close()
        conexao.close()

def listar_transacoes():
    conexao = conectar()
    cursor = conexao.cursor(dictionary=True)
    try:
        sql = """
            SELECT t.id AS `Id`, t.tipo AS `Tipo`, t.descricao AS `Descrição`,
                   t.valor AS `Valor`, c.nome AS `Categoria`, t.data AS `Data`
            FROM transacoes t
            JOIN categorias c ON c.id = t.categoria_id
            ORDER BY t.data, t.valor
        """
        cursor.execute(sql)
        return cursor.fetchall()
    finally:
        cursor.close()
        conexao.close()

def excluir_transacao(id_transacao):
    conexao = conectar()
    cursor = conexao.cursor()
    try:
        cursor.execute("DELETE FROM transacoes WHERE id = %s", (id_transacao,))
        conexao.commit()
    finally:
        cursor.close()
        conexao.close()