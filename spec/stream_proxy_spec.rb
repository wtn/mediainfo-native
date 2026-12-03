require 'spec_helper'

describe MediaInfoNative::StreamProxy do
  let(:stream) { Struct.new(:width).new(640) }

  context 'with one stream' do
    subject { MediaInfoNative::StreamProxy.new([stream]) }

    it 'responds to the methods of the stream' do
      expect(subject.respond_to?(:width)).to be(true)
      expect(subject.respond_to?(:count)).to be(true)
      expect(subject.respond_to?(:nonexist)).to be(false)
    end
  end

  context 'with two streams' do
    subject { MediaInfoNative::StreamProxy.new([stream, stream]) }

    it 'responds to its own methods only' do
      expect(subject.respond_to?(:count)).to be(true)
      expect(subject.respond_to?(:width)).to be(false)
    end

    it 'can be flattened' do
      expect([subject].flatten).to eq([subject])
    end

    it 'raises an error for the methods of a stream' do
      expect { subject.width }.to raise_error(MediaInfoNative::StreamProxy::SingleStreamAPIError)
    end
  end

  context 'without streams' do
    subject { MediaInfoNative::StreamProxy.new([]) }

    it 'responds to its own methods only' do
      expect(subject.respond_to?(:count)).to be(true)
      expect(subject.respond_to?(:width)).to be(false)
    end
  end
end
