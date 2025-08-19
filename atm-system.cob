       IDENTIFICATION DIVISION.
       PROGRAM-ID. ATM-SYSTEM.
       AUTHOR. K.L.N.C.I.T.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT LOGIN-TABLE1 ASSIGN TO DISK
               ORGANIZATION IS INDEXED
               ACCESS IS DYNAMIC
               RECORD KEY IS LPASSWD
               FILE STATUS IS F1.
           SELECT MAIN-TABLE1 ASSIGN TO DISK
               ORGANIZATION IS INDEXED
               ACCESS IS DYNAMIC
               RECORD KEY IS PASSWD
               FILE STATUS IS F2.
           SELECT MAIN3 ASSIGN TO DISK
               ORGANIZATION IS SEQUENTIAL
               ACCESS IS SEQUENTIAL
               FILE STATUS IS F3.
           SELECT PRINTFILE ASSIGN TO DISK
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT PRINT2FILE ASSIGN TO DISK
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD LOGIN-TABLE1.
       01 LOGIN-RECORD.
           05 LPASSWD    PIC X(04).
           05 LNAME      PIC X(10).
           05 LAGE       PIC X(02).
       FD MAIN-TABLE1.
       01 MAIN-RECORD.
           05 PASSWD     PIC X(04).
           05 TOTAL      PIC S9(10)V9(2).
       FD MAIN3.
       01 MAIN-REC2.
           05 M2-PASSWD  PIC X(04).
           05 M2-DT      PIC X(10).
           05 M2-TIM     PIC X(08).
           05 M2-SAV     PIC S9(10)V9(2).
           05 M2-WITH    PIC S9(10)V9(2).
           05 M2-TOTAL   PIC S9(10)V9(2).
       FD PRINTFILE.
       01 PRINT-REC     PIC X(80).
       FD PRINT2FILE.
       01 PRINT2-REC    PIC X(80).

       WORKING-STORAGE SECTION.
       01 WS-DATE.
           05 WS-YEAR  PIC 9(4).
           05 WS-MONTH PIC 9(2).
           05 WS-DAY   PIC 9(2).
       01 WS-TIME.
           05 WS-HOUR  PIC 9(2).
           05 WS-MIN   PIC 9(2).
           05 WS-SEC   PIC 9(2).
       01 CHOICE        PIC 9.
       01 L-CHOICE      PIC 9.
       01 TEM-PASS      PIC X(04).
       01 TEM-NAME      PIC X(10).
       01 TEM-AGE       PIC X(02).
       01 REG-PASS      PIC X(04).
       01 REG-NAME      PIC X(10).
       01 REG-AGE       PIC X(02).
       01 AMT-S         PIC 9(6).
       01 AMT-W         PIC 9(6).
       01 MIN-BAL       PIC 9(6) VALUE 1000.

       PROCEDURE DIVISION.
       PROGRAM-BEGIN.
           DISPLAY "Welcome to COBOL ATM System".
           STOP RUN.
