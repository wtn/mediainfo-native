require 'mkmf'

if (mediainfo_cfg = pkg_config('libmediainfo'))

  unless have_library('mediainfo')
    abort 'Failed to test-link against libmediainfo.'
  end

  rpath_dirs = mediainfo_cfg.join(' ').scan(/-L(\S+)/).flatten
  unless rpath_dirs.empty?
    rpath_dirs.each { |dir| $LDFLAGS << " -Wl,-rpath,#{dir}" }
    message "embedding path(s) to library into mediainfo_native: #{rpath_dirs.join(' ')}\n"
  end

  with_cppflags("#{(mediainfo_cfg.detect { |flag| flag =~ /^-I/ })}") do
    create_makefile('mediainfo_native')
  end
else
  unless have_library('mediainfo')
    abort 'Failed to test-link against libmediainfo.'
  end

  with_cppflags("-lmediainfo") do
    create_makefile('mediainfo_native')
  end
end

