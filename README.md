# Zlib

The `zlib` gem provides `Zlib`, the Ruby interface to the [zlib compression library](https://zlib.net). It compresses and decompresses data in memory, and reads and writes gzip (`.gz`) files through an interface like `IO`.

It handles the zlib and gzip formats:

| Format | Classes | Specification |
|---|---|---|
| zlib | `Zlib::Deflate`, `Zlib::Inflate` | [RFC 1950](https://www.rfc-editor.org/rfc/rfc1950) |
| gzip | `Zlib::GzipWriter`, `Zlib::GzipReader` | [RFC 1952](https://www.rfc-editor.org/rfc/rfc1952) |

The zlib format has a smaller header and trailer than gzip, and suits data in memory or on a network connection. The gzip format suits files: its header stores a file name and modification time, and it uses a CRC-32 checksum where the zlib format uses Adler-32.

## Installation

The `zlib` gem is a [default gem](https://docs.ruby-lang.org/en/master/standard_library_md.html): it ships with Ruby, so `require "zlib"` works without installing anything.

To use a newer version than the one that ships with your Ruby, add it to your Gemfile:

```ruby
gem "zlib"
```

Then run `bundle install`. To install it outside Bundler, run `gem install zlib`.

### Requirements

To install a newer version with Bundler or `gem install`, you need:

- Ruby 2.7 or later.
- The zlib library and its headers. Installing the gem compiles a C extension against them. On Debian and Ubuntu the package is `zlib1g-dev`; on other systems, install the zlib development package.

If zlib is installed somewhere the compiler doesn't search, pass its location:

```sh
gem install zlib -- --with-zlib-dir=/opt/zlib
```

## Usage

### Compress and decompress a string

```ruby
require "zlib"

data = "hello " * 1000
compressed = Zlib::Deflate.deflate(data)
compressed.bytesize                       #=> 41
Zlib::Inflate.inflate(compressed) == data #=> true
```

### Write and read a gzip file

```ruby
require "zlib"

Zlib::GzipWriter.open("notes.txt.gz") do |gz|
  gz.write("first line\n")
  gz.write("second line\n")
end

Zlib::GzipReader.open("notes.txt.gz") do |gz|
  gz.each_line { |line| puts line }
end
```

Close a `Zlib::GzipWriter` when you finish writing. The block form above closes it for you. If a writer is never closed, its file is incomplete and gzip tools reject it.

### Compress data in chunks

```ruby
require "zlib"

deflate = Zlib::Deflate.new
File.open("large.log.zlib", "wb") do |out|
  File.open("large.log", "rb") do |file|
    while (chunk = file.read(64 * 1024))
      out << deflate.deflate(chunk)
    end
  end
  out << deflate.finish
end
```

This writes the zlib format, which `gunzip` does not read. Use `Zlib::GzipWriter` to write a `.gz` file. To read the `.zlib` file back, pass each chunk to `Zlib::Inflate#inflate` the same way, or call `Zlib::Inflate.inflate(File.binread("large.log.zlib"))` if the file fits in memory.

## Documentation

The API documentation is at https://docs.ruby-lang.org/en/master/Zlib.html.

## Development

After checking out the repository, run `bin/setup` to install dependencies. Then run `rake compile test` to build the extension and run the tests. Run `bin/console` for an interactive prompt.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update `RUBY_ZLIB_VERSION` in `ext/zlib/zlib.c`, commit it, and push a tag named `v` followed by the version, such as `v3.3.4`. A GitHub Actions workflow then publishes the gem to [rubygems.org](https://rubygems.org/gems/zlib) and creates a GitHub release.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/ruby/zlib.

## Security

Report security issues privately to the Ruby security team, as described at https://www.ruby-lang.org/en/security/. Use GitHub issues for other bugs.

## License

The gem is available as open source under the terms of either the [Ruby License](https://github.com/ruby/zlib/blob/master/COPYING) or the [2-Clause BSD License](https://github.com/ruby/zlib/blob/master/BSDL).
