# Applied to the FLTK source after it is fetched (see CMakeLists.txt).
#
# FLTK 1.4.5's FL/math.h defines copysign() for MSVC, which recent MSVC
# rejects because copysign is an intrinsic (error C2169). Skip the definition
# on MSVC 2013 and later, as upstream FLTK commit a4b9c2975a does. Remove this
# patch when moving to an FLTK release that includes that fix.

set(file "FL/math.h")
set(old "#  if (defined(_WIN32) || defined(CRAY)) && !defined(__MINGW32__)\n")
set(new "#  if (defined(_WIN32) || defined(CRAY)) && !defined(__MINGW32__) && (!defined(_MSC_VER) || _MSC_VER < 1800)\n")

file(READ "${file}" text)
string(FIND "${text}" "${new}" done)
if(done EQUAL -1)
  string(FIND "${text}" "${old}" found)
  if(found EQUAL -1)
    message(FATAL_ERROR "patch-fltk: expected line not found in ${file}")
  endif()
  string(REPLACE "${old}" "${new}" text "${text}")
  file(WRITE "${file}" "${text}")
endif()
