# rules for building objects, libraries and executables

BASE_OBJDIR = vs$(VSVER)\$(CFG)\$(PLAT)

$(BASE_OBJDIR)\pkg-config\config.h: config.h.win32
$(BASE_OBJDIR)\glib\config.h: ..\glib\config.h.win32
$(BASE_OBJDIR)\glib\glib\glibconfig.h: ..\glib\glib\glibconfig.h.win32

$(BASE_OBJDIR)\pkg-config\config.h	\
$(BASE_OBJDIR)\glib\config.h	\
$(BASE_OBJDIR)\glib\glib\glibconfig.h:
	@echo Copying $** to $@
	@if not exist $(@D)\ md $(@D)
	@-copy $** $@

!include objs-targets-vs$(VSVER)-$(PLAT)-$(CFG).mak

!if [del /f/q objs-targets-vs$(VSVER)-$(PLAT)-$(CFG).mak]
!endif

{..\}.c{$(BASE_OBJDIR)\pkg-config\}.obj::
	$(CC) $(pkg_config_CFLAGS) $(INCLUDES_PKGCONFIG) /Fo$(BASE_OBJDIR)\pkg-config\ /Fd$(BASE_OBJDIR)\pkg-config\ /c @<<
$<
<<

{..\glib\glib\}.c{$(BASE_OBJDIR)\glib\}.obj::
	$(CC) $(glib_CFLAGS) $(INCLUDES_GLIB) /Fo$(BASE_OBJDIR)\glib\ /Fd$(BASE_OBJDIR)\glib\ /c @<<
$<
<<

{..\glib\glib\deprecated\}.c{$(BASE_OBJDIR)\glib\}.obj::
	$(CC) $(glib_CFLAGS) $(INCLUDES_GLIB) /Fo$(BASE_OBJDIR)\glib\ /Fd$(BASE_OBJDIR)\glib\ /c @<<
$<
<<

{..\glib\glib\gnulib\}.c{$(BASE_OBJDIR)\glib\}.obj::
	$(CC) $(glib_CFLAGS) $(INCLUDES_GLIB) /Fo$(BASE_OBJDIR)\glib\ /Fd$(BASE_OBJDIR)\glib\ /c @<<
$<
<<

{..\glib\glib\libcharset\}.c{$(BASE_OBJDIR)\glib\}.obj::
	$(CC) /DLIBDIR=\"blah\" $(glib_CFLAGS) $(INCLUDES_GLIB) /Fo$(BASE_OBJDIR)\glib\ /Fd$(BASE_OBJDIR)\glib\ /c @<<
$<
<<

{.\dirent\}.c{$(BASE_OBJDIR)\glib\}.obj::
	$(CC) $(CFLAGS) /Fo$(BASE_OBJDIR)\glib\ /Fd$(BASE_OBJDIR)\glib\ /c @<<
$<
<<

$(BASE_OBJDIR)\pkg-config-glib.lib: $(glib_OBJS)
	link $(LDFLAGS) /DLL /out:$(@R).dll $(glib_dep_libs) @<<
$**
<<

$(BASE_OBJDIR)\pkg-config.exe: $(pkg_config_OBJS) $(pkg_config_build_deps)
	link $(LDFLAGS) $(pkg_config_LIBS) -out:$@ @<<
$(pkg_config_OBJS)
<<
	@-if exist $@.manifest mt /manifest $@.manifest /outputresource:$@;1

clean:
	@-del /f /q $(BASE_OBJDIR)\*.exe.manifest
	@-del /f /q $(BASE_OBJDIR)\*.exe
	@-del /f /q $(BASE_OBJDIR)\*.dll.manifest
	@-del /f /q $(BASE_OBJDIR)\*.dll
	@-del /f /q $(BASE_OBJDIR)\*.exp
	@-del /f /q $(BASE_OBJDIR)\*.pdb
	@-del /f /q $(BASE_OBJDIR)\pkg-config-glib.lib
	@-del /f /q $(BASE_OBJDIR)\*.ilk
	@-del /f /q $(BASE_OBJDIR)\pkg-config\*.obj
	@-del /f /q $(BASE_OBJDIR)\pkg-config\vc$(PDBVER).pdb
	@-del /f /q $(BASE_OBJDIR)\pkg-config\config.h
	@-del /f /q $(BASE_OBJDIR)\glib\*.obj
	@-del /f /q $(BASE_OBJDIR)\glib\vc$(PDBVER).pdb
	@-del /f /q $(BASE_OBJDIR)\glib\glib\glibconfig.h
	@-del /f /q $(BASE_OBJDIR)\glib\config.h
	@-rd $(BASE_OBJDIR)\pkg-config
	@-rd $(BASE_OBJDIR)\glib\glib
	@-rd $(BASE_OBJDIR)\glib
