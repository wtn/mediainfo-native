#include <ruby.h>
#include <ruby/encoding.h>
#include <cstring>
#include "unicode.h"

static rb_encoding* wchar_encoding()
{
  const int one = 1;
  bool little_endian = *((const char*) &one) == 1;

  if(sizeof(wchar_t) == 2)
    return rb_enc_find(little_endian ? "UTF-16LE" : "UTF-16BE");
  else
    return rb_enc_find(little_endian ? "UTF-32LE" : "UTF-32BE");
}

MediaInfoDLL::String value_to_mediainfo_string(VALUE s)
{
  StringValueCStr(s);

  // Binary strings are taken as UTF-8, as file names usually are.
  if(rb_enc_get(s) == rb_ascii8bit_encoding())
    s = rb_enc_associate(rb_str_dup(s), rb_utf8_encoding());

  VALUE wide = rb_str_encode(s, rb_enc_from_encoding(wchar_encoding()), 0, Qnil);

  MediaInfoDLL::String result(RSTRING_LEN(wide) / sizeof(wchar_t), L'\0');
  memcpy(&result[0], RSTRING_PTR(wide), result.length() * sizeof(wchar_t));
  RB_GC_GUARD(wide);

  return result;
}

VALUE mediainfo_string_to_value(MediaInfoDLL::String s)
{
  VALUE wide = rb_enc_str_new((const char*) s.data(), s.length() * sizeof(wchar_t), wchar_encoding());

  return rb_str_encode(wide, rb_enc_from_encoding(rb_utf8_encoding()), ECONV_INVALID_REPLACE | ECONV_UNDEF_REPLACE, Qnil);
}
