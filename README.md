# Projeto 3 - COBOL

Trabalho desenvolvido para praticar lógica estruturada em COBOL e execução em ambiente Mainframe com JCL.

## Objetivo

O projeto implementa um sistema simples de cálculo salarial. O programa recebe os dados de um funcionário, calcula o bônus de acordo com o tempo de empresa e exibe o salário final.

O processamento principal é feito no programa COBOL `PROG001.cbl`, enquanto o arquivo `PROG001.jcl` é responsável por compilar, link-editar e executar o programa no ambiente Mainframe/TK5.

## Regra de negócio

O bônus é calculado sobre o salário base conforme o tempo de empresa:

- Até 1 ano: bônus de 5%.
- De 2 a 5 anos: bônus de 10%.
- Acima de 5 anos: bônus de 15%.

Após o cálculo, o salário final é obtido somando o salário base ao valor do bônus.

## Arquivos do projeto

- `PROG001.cbl`: código-fonte COBOL do sistema de cálculo salarial.
- `PROG001.jcl`: job JCL usado para compilar, gerar o executável e executar o programa.
- `README.md`: documentação resumida do projeto.

## Funcionamento do programa

O programa apresenta um menu no terminal com as opções de calcular salário ou sair. Ao escolher a opção de cálculo, são solicitados:

1. Nome do funcionário.
2. Salário base.
3. Tempo de empresa em anos.

Com esses dados, o programa valida as informações, calcula o percentual de bônus, calcula o salário final e exibe o resultado formatado.

## Execução no Mainframe

No ambiente TK5/Hercules, o código COBOL deve ser armazenado em um PDS de fontes COBOL, por exemplo:

```text
HERC01.LIBS.COBOL(PROG001)
```

O JCL deve ser armazenado em um PDS de JCL, por exemplo:

```text
HERC01.LIBS.JCL(PROG001)
```

Depois disso, basta submeter o job JCL para executar as etapas de compilação, link-edição e execução do programa.

## Resultado esperado

Ao executar corretamente, o programa deve permitir calcular o salário final de um ou mais funcionários e encerrar apenas quando a opção de saída for escolhida no menu.

Uma execução bem-sucedida do JCL deve finalizar com código de condição `0000` ou, no máximo, com warnings aceitáveis do compilador.
