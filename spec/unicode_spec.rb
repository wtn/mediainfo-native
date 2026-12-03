require 'fileutils'
require 'tmpdir'
require 'spec_helper'

describe MediaInfoNative::MediaInfo do
  subject { MediaInfoNative::MediaInfo.new }

  context 'for a file with a non-ASCII name' do
    around do |example|
      Dir.mktmpdir do |dir|
        @testfile = File.join(dir, "#{name}.mov")
        FileUtils.cp(video_mov, @testfile)
        example.run
      end
    end

    let(:name) { '日本語の長い名前の動画' }

    it 'returns the whole name' do
      subject.open(@testfile) do
        expect(subject.streams.first.lookup('FileName')).to eq(name)
      end
    end

    it 'returns UTF-8 strings' do
      subject.open(@testfile) do
        expect(subject.streams.first.lookup('FileName').encoding).to be(Encoding::UTF_8)
      end
    end

    it 'opens a name given as a binary string' do
      subject.open(@testfile.b) do
        expect(subject.streams.first.lookup('FileName')).to eq(name)
      end
    end
  end
end
