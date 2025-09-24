# Banco de Dados — Autopeças (MySQL)

Este repositório contém o esquema relacional e exemplos de consultas para um **sistema de autopeças** (varejo/atacado), incluindo clientes, pedidos, peças, fornecedores, estoque, compatibilidade com modelos de veículos, etc.

## 🧱 Estrutura de Tabelas (DDL)

- **clients**: cadastro de clientes (CPF único).
- **vehicleModel**: catálogo de modelos veiculares (montadora, modelo, anos, motorização).
- **part**: peças (categoria, marca, código OEM, preço de venda, custo, garantia).
- **partStorage**: posições de estoque por peça e local (quantidade e mínimo).
- **supplier**: fornecedores (CNPJ único).
- **seller**: lojistas/parceiros (marketplace), com CNPJ/CPF únicos.
- **partSeller**: relação peça × seller (quantidade anunciada).
- **payments**: métodos de pagamento por cliente (com limite).
- **orders**: pedidos (cliente, data, status, frete, à vista).
- **orderItem**: itens do pedido (quantidade, preço, desconto).
- **partCompatibility**: compatibilidade peça × modelo veicular (N:N).
- **partSupplier**: peça × fornecedor (N:N) com `leadTimeDays` e `lastCost`.

> Ver o arquivo `schema.sql` com todas as `CREATE TABLE`.

## 🔗 Relacionamentos Chave

- `orders.idOrderClient → clients.idClient`
- `orderItem.idPart → part.idPart`
- `orderItem.idOrder → orders.idOrder`
- `partStorage.idPart → part.idPart`
- `partCompatibility.idPart → part.idPart`
- `partCompatibility.idModel → vehicleModel.idModel`
- `partSupplier.idPsPart → part.idPart`
- `partSupplier.idPsSupplier → supplier.idSupplier`
- `payments.idClient → clients.idClient`
- `partSeller.idSeller → seller.idSeller`
- `partSeller.idPart → part.idPart`

## ⚙️ Requisitos

- MySQL 8+ (InnoDB, `utf8mb4`).
- Usuário com permissão de criar schema/tabelas.

## ▶️ Como executar

1. Crie (opcional) o schema e selecione-o:
   ```sql
   CREATE DATABASE IF NOT EXISTS autopecas_db CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
   USE autopecas_db;
   ```