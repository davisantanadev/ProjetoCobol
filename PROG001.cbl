       IDENTIFICATION DIVISION.
       PROGRAM-ID.  PROG001.
       AUTHOR.      HERC01.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-REGISTRO-FUNCIONARIO.
           05  WS-NOME             PIC X(30) VALUE SPACES.
           05  WS-SALARIO-BASE     PIC 9(05)V99 VALUE ZERO.
           05  WS-TEMPO-EMPRESA    PIC 9(02) VALUE ZERO.
           05  WS-VALOR-BONUS      PIC 9(05)V99 VALUE ZERO.
           05  WS-PERCENTUAL-BONUS PIC 9(02) VALUE ZERO.
           05  WS-SALARIO-FINAL    PIC 9(06)V99 VALUE ZERO.
       
       01  WS-EDICAO-TELA.
           05  WS-SALARIO-BASE-ED  PIC ZZZ99.99.
           05  WS-VALOR-BONUS-ED   PIC ZZZ99.99.
           05  WS-SALARIO-FINAL-ED PIC ZZZZZ99.99.
           
       01  WS-CONTROLE-SISTEMA.
           05  WS-MENU-OPCAO       PIC X(01) VALUE SPACES.
           05  WS-DADOS-VALIDOS    PIC X(01) VALUE 'S'.

       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
           PERFORM UNTIL WS-MENU-OPCAO = '2'
               DISPLAY '===================================='
               DISPLAY '   MENU PRINCIPAL - CALCULADORA     '
               DISPLAY '===================================='
               DISPLAY '1 - CALCULAR SALARIO E BONUS'
               DISPLAY '2 - SAIR'
               DISPLAY '------------------------------------'
               DISPLAY 'DIGITE A OPCAO DESEJADA: '
               ACCEPT WS-MENU-OPCAO
               
               IF WS-MENU-OPCAO = '1'
                   MOVE 'S' TO WS-DADOS-VALIDOS
                   PERFORM ENTRADA-DADOS
                   PERFORM VALIDA-DADOS
                   
                   IF WS-DADOS-VALIDOS = 'S'
                       PERFORM CALCULA-BONUS
                       PERFORM CALCULA-SALARIO
                       PERFORM EXIBE-RESULTADO
                   ELSE
                       DISPLAY '>>>> ERRO: DADOS INVALIDOS! <<<<'
                   END-IF
               ELSE
                   IF WS-MENU-OPCAO NOT = '2'
                       DISPLAY 'OPCAO INVALIDA! TENTE NOVAMENTE.'
                   END-IF
               END-IF
           END-PERFORM.
           
           DISPLAY 'PROGRAMA ENCERRADO COM SUCESSO.'
           STOP RUN.

       ENTRADA-DADOS.
           DISPLAY 'DIGITE O NOME DO FUNCIONARIO: '.
           ACCEPT WS-NOME.
           DISPLAY 'DIGITE O SALARIO BASE (APENAS NUMEROS): '.
           ACCEPT WS-SALARIO-BASE.
           DISPLAY 'DIGITE O TEMPO DE EMPRESA (EM ANOS): '.
           ACCEPT WS-TEMPO-EMPRESA.

       VALIDA-DADOS.
           IF WS-SALARIO-BASE LESS THAN OR EQUAL TO ZERO
               MOVE 'N' TO WS-DADOS-VALIDOS
           END-IF.
           IF WS-NOME = SPACES
               MOVE 'N' TO WS-DADOS-VALIDOS
           END-IF.

       CALCULA-BONUS.
           IF WS-TEMPO-EMPRESA LESS THAN OR EQUAL TO 1
                MOVE 5 TO WS-PERCENTUAL-BONUS
           END-IF.
           IF WS-TEMPO-EMPRESA GREATER THAN 1 
              AND WS-TEMPO-EMPRESA LESS THAN OR EQUAL TO 5
                MOVE 10 TO WS-PERCENTUAL-BONUS
           END-IF.
           IF WS-TEMPO-EMPRESA GREATER THAN 5
                MOVE 15 TO WS-PERCENTUAL-BONUS
           END-IF.
           
           COMPUTE WS-VALOR-BONUS = 
               (WS-SALARIO-BASE * WS-PERCENTUAL-BONUS) / 100.

       CALCULA-SALARIO.
           COMPUTE WS-SALARIO-FINAL = WS-SALARIO-BASE + WS-VALOR-BONUS.

       EXIBE-RESULTADO.
           MOVE WS-SALARIO-BASE TO WS-SALARIO-BASE-ED.
           MOVE WS-VALOR-BONUS  TO WS-VALOR-BONUS-ED.
           MOVE WS-SALARIO-FINAL TO WS-SALARIO-FINAL-ED.
           
           DISPLAY '===================================='
           DISPLAY '       RESULTADO DO CALCULO         '
           DISPLAY '===================================='
           DISPLAY 'FUNCIONARIO : ' WS-NOME
           DISPLAY 'SALARIO BASE: R$ ' WS-SALARIO-BASE-ED
           DISPLAY 'TEMPO       : ' WS-TEMPO-EMPRESA ' ANOS'
           DISPLAY 'BONUS       : R$ ' WS-VALOR-BONUS-ED 
                   ' (' WS-PERCENTUAL-BONUS '%)'
           DISPLAY 'SALARIO FIN : R$ ' WS-SALARIO-FINAL-ED
           DISPLAY '===================================='
           DISPLAY 'Pressione Enter para continuar...'.
           ACCEPT WS-MENU-OPCAO.
           MOVE '1' TO WS-MENU-OPCAO.
