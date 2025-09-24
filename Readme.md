# Queijaria da Serra – Sistema de Gestão de Base de Dados

Sistema de gestão para a **Queijaria da Serra**, desenvolvido para organizar e automatizar processos relacionados com encomendas, clientes, estafetas, colaboradores, queijos e ingredientes. O projeto permite gerir informações de forma eficiente e realizar operações automáticas de stock, entregas e cálculo de preços.

---

## Funcionalidades Principais

- Gestão de **clientes**, incluindo dados pessoais e zona de entrega.  
- Gestão de **colaboradores**, com função e contacto.  
- Gestão de **estafetas** e atribuição de zonas (máx. 3 estafetas por zona).  
- Gestão de **zonas**, com código postal, distrito e área.  
- Gestão de **queijos**, incluindo produção, validade, peso e preço.  
- Gestão de **ingredientes** usados na produção de queijos.  
- Registo de **encomendas**, associando clientes, colaboradores, estafetas, queijos e zonas.  
- Gestão de **entregas**, incluindo datas e estafetas responsáveis.  
- Relações muitos-para-muitos:  
  - Queijo ↔ Ingrediente  
  - Encomenda ↔ Queijo  

---

## Estrutura da Base de Dados

**Tabelas Principais**:  
- `Cliente`  
- `Colaborador`  
- `Estafeta`  
- `Zona`  
- `Queijo`  
- `Ingrediente`  
- `Encomenda`  
- `Entrega`  

**Tabelas Auxiliares para Relações Muitos-para-Muitos**:  
- `Encomenda_Queijo`  
- `Estafeta_Zona`  
- `Queijo_Ingredientes`  

**Relações Implementadas**:  
- Chaves primárias e estrangeiras para manter integridade referencial.  
- Relações muitos-para-muitos geridas com tabelas auxiliares.  

---

## Procedimentos Armazenados (Stored Procedures)

Procedures para operações **CRUD (Create, Read, Update, Delete)** e consultas avançadas:  

- `gerenciarZonas` – gerir zonas da queijaria.  
- `gerenciarEstafetas` – gerir estafetas e zonas atribuídas.  
- `gerenciarClientes` – gerir clientes.  
- `gerenciarColaborador` – gerir colaboradores.  
- `gerenciarQueijo` – gerir queijos disponíveis.  
- `gerenciarIngredientes` – gerir stock de ingredientes.  
- `gerenciarEncomenda` – registar e atualizar encomendas.  
- `gerenciarEntrega` – gerir entregas realizadas.  
- `gerenciarEncomenda_Queijo` – gerir relação entre encomendas e queijos.  
- `gerenciarQueijo_Ingredientes` – gerir relação entre queijos e ingredientes.  

**Exemplo de execução de procedure**:  
```sql
EXEC gerenciarZonas 'Inserir', NULL, 'Baixo Chiado', '3321-101', 'Lisboa', 14.4;
EXEC gerenciarEncomenda 'LER', 1, NULL, NULL, NULL, NULL;