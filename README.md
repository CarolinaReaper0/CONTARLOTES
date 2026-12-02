# CONTARLOTES

Rotina AutoLISP para AutoCAD e Civil 3D que contabiliza automaticamente a quantidade de lotes contidos dentro de cada bacia e insere o resultado diretamente no desenho.

## Visão Geral

O comando `CONTARLOTES` foi desenvolvido para automatizar a contagem de lotes dentro de áreas delimitadas por polilinhas.

A rotina percorre todas as bacias existentes na layer `Divisão-bacia`, identifica os lotes presentes na layer `Drw-Lote`, verifica quais lotes pertencem a cada bacia e insere uma anotação com a quantidade encontrada.

Essa ferramenta é especialmente útil em estudos hidrológicos, drenagem urbana, parcelamentos e análises de densidade de ocupação.

## Funcionalidades

- Conta automaticamente os lotes dentro de cada bacia.
- Analisa todas as bacias da layer `Divisão-bacia`.
- Analisa todos os lotes da layer `Drw-Lote`.
- Insere o resultado diretamente no desenho.
- Cria uma anotação centralizada para cada bacia.
- Exibe o resultado também na linha de comando.
- Processa todas as bacias em uma única execução.

## Requisitos

A rotina espera a seguinte organização de layers:

### Bacias

```text
Divisão-bacia
```

Todas as bacias devem estar representadas por polilinhas fechadas.

### Lotes

```text
Drw-Lote
```

Todos os lotes devem estar desenhados nessa layer.

## Instalação

### Método 1 - APPLOAD

1. Baixe o arquivo `CONTARLOTES.lsp`
2. Execute:

```text
APPLOAD
```

3. Carregue o arquivo.
4. Execute o comando `CONTARLOTES`.

### Método 2 - Startup Suite

Para carregamento automático:

1. Execute:

```text
APPLOAD
```

2. Clique em **Contents...**
3. Adicione o arquivo `CONTARLOTES.lsp`

## Utilização

Execute:

```text
CONTARLOTES
```

A rotina irá:

1. Localizar todas as bacias na layer `Divisão-bacia`.
2. Localizar todos os lotes na layer `Drw-Lote`.
3. Calcular o centróide de cada lote.
4. Verificar em qual bacia o lote está contido.
5. Realizar a contagem.
6. Inserir um texto com o resultado no centro da bacia.

## Exemplo

### Entrada

```text
Divisão-bacia
├── Bacia 01
├── Bacia 02

Drw-Lote
├── Lote 01
├── Lote 02
├── Lote 03
├── Lote 04
```

### Saída

```text
Bacia 01
Lotes: 3

Bacia 02
Lotes: 1
```

## Aplicações

- Estudos hidrológicos.
- Delimitação de bacias urbanas.
- Planejamento de drenagem.
- Parcelamentos urbanos.
- Estudos de ocupação.
- Levantamento de densidade habitacional.
- Análises preliminares para dimensionamento de infraestrutura.

## Observações

O cálculo é realizado utilizando o centróide dos lotes.

Para que um lote seja considerado pertencente a uma bacia, o seu centróide deve estar localizado dentro do limite da bacia.

## Limitações

- As bacias devem ser polilinhas fechadas.
- Os lotes devem estar corretamente desenhados na layer `Drw-Lote`.
- Geometrias muito complexas podem demandar ajustes no método de determinação do centróide.
- Segmentos curvos podem apresentar limitações dependendo da geometria utilizada.

## Licença

Este projeto está licenciado sob a licença MIT.

Consulte o arquivo `LICENSE` para mais informações.
