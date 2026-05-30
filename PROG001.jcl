//PROG001C JOB (COBOL),'COMPILA PROG001',
//             CLASS=A,MSGCLASS=A,MSGLEVEL=(1,1),NOTIFY=HERC01
//*
//*****************************************************************
//* COMPILACAO E EXECUCAO DO PROGRAMA COBOL (PROG001)             *
//*****************************************************************
//COMPILE  EXEC PGM=IKFCBL00,
//             PARM='LOAD,SUPMAP,LIST,LET,NONUM,SOURCE'
//SYSLIN   DD  DSN=&&LOADSET,DISP=(MOD,PASS),
//             UNIT=SYSDA,SPACE=(TRK,(3,3)),
//             DCB=(RECFM=FB,LRECL=80,BLKSIZE=3200)
//SYSPRINT DD  SYSOUT=*
//SYSUT1   DD  UNIT=SYSDA,SPACE=(TRK,(5,5))
//SYSUT2   DD  UNIT=SYSDA,SPACE=(TRK,(5,5))
//SYSUT3   DD  UNIT=SYSDA,SPACE=(TRK,(5,5))
//SYSUT4   DD  UNIT=SYSDA,SPACE=(TRK,(5,5))
//SYSIN    DD  DSN=HERC01.LIBS.COBOL(PROG001),DISP=SHR
//*
//*****************************************************************
//* LINK-EDIT: GERA O EXECUTAVEL NO COMPONENT MVS                  *
//*****************************************************************
//LKED     EXEC PGM=IEWL,PARM='LIST,XREF,LET,MAP',COND=(5,LT,COMPILE)
//SYSLIN   DD  DSN=&&LOADSET,DISP=(OLD,DELETE)
//         DD  DDNAME=SYSIN
//SYSLMOD  DD  DSN=HERC01.LIBS.LOAD(PROG001),DISP=SHR
//SYSUT1   DD  UNIT=SYSDA,SPACE=(TRK,(3,3))
//SYSPRINT DD  SYSOUT=*
//*
//*****************************************************************
//* EXECUCAO DO PROGRAMA COMPILADO                                *
//*****************************************************************
//RUN      EXEC PGM=PROG001,COND=((5,LT,COMPILE),(5,LT,LKED))
//STEPLIB  DD  DSN=HERC01.LIBS.LOAD,DISP=SHR
//SYSPRINT DD  SYSOUT=*
//SYSOUT   DD  SYSOUT=*
//SYSIN    DD  *
1
CARLOS ALBERTO
0250000
04
1
MARIA APARECIDA
0420000
07
2
/*
//