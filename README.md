# Projeto Calculadora

Projeto desenvolvido como atividade prática do curso da EBAC. O repositório contém duas versões de uma calculadora simples: uma em Python e outra em Shell Script (Bash).

## Arquivos

- **`calculadora.py`** — versão em Python.
- **`calculadora.sh`** — versão em Bash para sistemas Linux e macOS (ou ambientes compatíveis, como WSL/Git Bash).

As duas versões realizam adição, subtração, multiplicação e divisão. Também validam entradas numéricas, verificam operações inválidas e impedem divisão por zero.

## Como executar o programa Python

É necessário ter o Python 3 instalado.

1. Abra o terminal na pasta do projeto.
2. Execute:

```bash
python3 calculadora.py
```

No Windows, caso `python3` não esteja disponível, tente:

```powershell
python calculadora.py
```

Digite os dois números solicitados e escolha uma operação: `+`, `-`, `*` ou `/`.

## Como executar o arquivo Shell Script

O script foi escrito para Bash e utiliza `awk` para realizar os cálculos numéricos. Em Linux/macOS, abra o terminal na pasta em que o arquivo foi salvo.

1. Conceda permissão de execução:

```bash
chmod 744 calculadora.sh
```

2. Confira as permissões (opcional):

```bash
ls -l calculadora.sh
```

O modo **744** significa: o proprietário pode ler, escrever e executar (`rwx`); grupo e outros usuários podem apenas ler (`r--`).

3. Execute o script:

```bash
./calculadora.sh
```

Também é possível executá-lo diretamente pelo Bash, sem alterar a permissão:

```bash
bash calculadora.sh
```

No Windows, utilize WSL ou Git Bash com Bash e `awk` disponíveis.

## Explicação do código Python

1. **Função `calculadora()`:** organiza a lógica do programa em uma função.
2. **Entrada de dados:** `input()` recebe os valores digitados; `float()` converte os textos em números que podem conter casas decimais. A substituição de vírgula por ponto permite digitar decimais no formato brasileiro.
3. **Tratamento de erros:** `try/except` captura entradas que não podem ser convertidas em números.
4. **Seleção da operação:** a estrutura `if/elif/else` identifica a operação escolhida e calcula o resultado.
5. **Divisão por zero:** antes de dividir, o programa verifica se o segundo número é zero.
6. **Exibição:** uma f-string apresenta o resultado ao usuário.
7. **Execução principal:** `if __name__ == "__main__":` chama a função quando o arquivo é executado diretamente.

## Explicação do código Shell Script

1. **Entrada:** `read -r` captura os dois números e a operação escolhida.
2. **Validação:** uma expressão regular verifica se os valores digitados são números inteiros ou decimais.
3. **Estrutura `case`:** direciona o cálculo de acordo com o operador informado.
4. **Cálculos:** o comando `awk` realiza as operações e formata o resultado.
5. **Prevenção de erro:** o script verifica a divisão por zero e encerra com mensagem quando a operação ou os valores são inválidos.
6. **Permissão:** `chmod 744` permite que o proprietário execute o arquivo.

## Tecnologias utilizadas

- Python 3
- Bash / Shell Script
- awk
- Git e GitHub
