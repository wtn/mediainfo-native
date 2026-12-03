#ifndef MEDIAINFO_NATIVE_BASESTREAM_H
#define MEDIAINFO_NATIVE_BASESTREAM_H

#include <ruby.h>

namespace MediaInfoNative
{

enum StreamType
{
  GENERAL,
  VIDEO,
  AUDIO,
  TEXT,
  OTHER,
  IMAGE,
  MENU,
  STREAM_TYPE_MAX
};

class MediaInfoWrapper;

class BaseStream
{
public:
  BaseStream(StreamType _type, unsigned int _idx, MediaInfoWrapper* _wrapper, VALUE _owner);

  VALUE wrap();
  void  mark() const;
  VALUE lookup(VALUE key) const;

private:
  const StreamType type;
  const unsigned int idx;
  MediaInfoWrapper* wrapper;
  VALUE owner;
};

void Init_BaseStream(VALUE mMediaInfoNative);

} /* namespace MediaInfoNative */

#endif /* MEDIAINFO_NATIVE_BASESTREAM_H */
