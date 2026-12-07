AC_INIT([greet], [1.0])
AM_INIT_AUTOMAKE([foreign])
AC_PROG_CC
AC_ARG_ENABLE([loud], [AS_HELP_STRING([--enable-loud], [shout])])
AS_IF([test "x$enable_loud" = xyes], [AC_DEFINE([LOUD], [1], [Shout])])
AC_CONFIG_HEADERS([config.h])
AC_CONFIG_FILES([Makefile])
AC_OUTPUT
