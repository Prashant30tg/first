# Convert the source (*.c) listing to object (.obj) listing in
# another NMake Makefile module, include it, and clean it up.

!if [echo pkg_config_OBJS = \> objs_vs$(VSVER)_$(PLAT)_$(CFG).mak]
!endif

!if [for %c in ($(pkg_config_SOURCES)) do @if "%~xc" == ".c" echo. vs^$(VSVER)\^$(CFG)\^$(PLAT)\pkg-config\%~nc.obj \>> objs_vs$(VSVER)_$(PLAT)_$(CFG).mak]
!endif

!if [echo. ^$(NULL)>> objs_vs$(VSVER)_$(PLAT)_$(CFG).mak]
!endif

!include objs_vs$(VSVER)_$(PLAT)_$(CFG).mak

!if [del /f /q objs_vs$(VSVER)_$(PLAT)_$(CFG).mak]
!endif