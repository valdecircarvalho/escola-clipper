/*
 * Sistema Escolar em Clipper/Harbour
 * Ponto de entrada da aplicacao.
 */

#include "setcurs.ch"

FUNCTION Main()
   PUBLIC gnUsuario := 0
   PUBLIC gcPerfil  := ""
   PUBLIC gcLogin   := ""
   PUBLIC gcNome    := ""

   SET DATE BRITISH
   SET CENTURY ON
   SET EPOCH TO 1950
   SET DELETED ON
   SET SAFETY OFF
   SET SCOREBOARD OFF
   SET CONFIRM ON
   SET ESCAPE ON
   SET CURSOR ON

   InitDatabase()
   OpenTables()
   SeedPerfis()
   SeedAdmin()

   DO WHILE .T.
      IF ! Login()
         EXIT
      ENDIF
      MenuPrincipal()
   ENDDO

   CloseTables()
RETURN NIL
