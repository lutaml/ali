# frozen_string_literal: true

require "lutaml/lml"
require_relative "ali/version"

module Ali
  class Error < StandardError; end

  # The ALI model set is declared in LML (ali.lml); the loader compiles
  # it into this namespace: Ali::Container, Ali::FreeToRead,
  # Ali::LicenseRef, and Ali::Namespace.
  Lutaml::Lml.load(File.expand_path("ali/ali.lml", __dir__), namespace: self)

  autoload :Version, "ali/version"
end
