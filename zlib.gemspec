# frozen_string_literal: true

source_version = ["", "ext/zlib/"].find do |dir|
  begin
    break File.open(File.join(__dir__, "#{dir}zlib.c")) {|f|
      f.gets("\n#define RUBY_ZLIB_VERSION ")
      f.gets[/\s*"(.+)"/, 1]
    }
  rescue Errno::ENOENT
  end
end

Gem::Specification.new do |spec|
  spec.name          = "zlib"
  spec.version       = source_version
  spec.authors       = ["Yukihiro Matsumoto", "UENO Katsuhiro"]
  spec.email         = ["matz@ruby-lang.org"]

  spec.summary       = %q{Ruby interface for the zlib compression/decompression library}
  spec.description   = %q{Ruby interface for the zlib compression/decompression library}
  spec.homepage      = "https://github.com/ruby/#{spec.name}"
  spec.licenses      = ["Ruby", "BSD-2-Clause"]

  spec.metadata = {
    "bug_tracker_uri"   => "#{spec.homepage}/issues",
    "changelog_uri"     => "#{spec.homepage}/releases",
    "documentation_uri" => "https://docs.ruby-lang.org/en/master/Zlib.html",
    "source_code_uri"   => spec.homepage,
  }

  spec.files         = ["COPYING", "BSDL", "README.md", "ext/zlib/extconf.rb", "ext/zlib/zlib.c", "zlib.gemspec"]
  spec.require_paths = ["lib"]
  spec.extensions    = ["ext/zlib/extconf.rb"]
  spec.required_ruby_version = ">= 2.7.0"
end
