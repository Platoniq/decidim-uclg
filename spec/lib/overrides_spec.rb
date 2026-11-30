# frozen_string_literal: true

require "rails_helper"

# We make sure that the checksum of the file overriden is the same
# as the expected. If this test fails, it means that the overriden
# file should be updated to match any change/bug fix introduced in the core
checksums = [
  {
    package: "decidim-core",
    files: {
      "/app/views/layouts/decidim/_logo.html.erb" => "e6e7c1e8c1fb3954760c768b9f051b3b",
      "/app/views/layouts/decidim/_mailer_logo.html.erb" => "98957c2c401b304e5408973e22bf08f3",
      "/app/views/layouts/decidim/mailer.html.erb" => "6a08103c75e5db737a38cd365428a177"
    }
  }, {
    package: "decidim-conferences",
    files: {
      "/app/views/decidim/conferences/conference_program/show.html.erb" => "53f31ea229b5534013c47c700dcda29b",
      "/app/views/decidim/conferences/conferences/show.html.erb" => "d8244b43d93c792962b2114f6e488b09",
      "/app/views/decidim/conferences/conferences/_conference_hero.html.erb" => "c49e3bfd348285ea3fcd6abcd00cf350"
    }
  }, {
    package: "decidim-debates",
    files: {
      "/app/presenters/decidim/debates/official_author_presenter.rb" => "f47ad586da31ff30ad853e170c3b773f"
    }
  }, {
    package: "decidim-direct_verifications",
    files: {
      # The only change for controllers is the full namespace for the parent class as it didn't resolved it well when it
      # was just ApplicationController
      "/app/controllers/decidim/direct_verifications/verification/admin/authorizations_controller.rb" => "0df842e7a83484415c4e212455319295",
      "/app/controllers/decidim/direct_verifications/verification/admin/direct_verifications_controller.rb" => "84cfe6c174fa96805cb210c6c4509e77",
      "/app/controllers/decidim/direct_verifications/verification/admin/imports_controller.rb" => "43852a21a6aca14404c2959bb70bdb19",
      "/app/controllers/decidim/direct_verifications/verification/admin/stats_controller.rb" => "a0c4ae48b1372ea5d37aae0112c9c826",
      "/app/controllers/decidim/direct_verifications/verification/admin/user_authorizations_controller.rb" => "074e4596611ff90799f4ac82f0538e73"
    }
  }
]

describe "Overridden files", type: :view do
  checksums.each do |item|
    # rubocop:disable RSpec/LeakyLocalVariable
    spec = Gem::Specification.find_by_name(item[:package])

    item[:files].each do |file, signature|
      next unless spec

      it "#{spec.gem_dir}#{file} matches checksum" do
        expect(md5("#{spec.gem_dir}#{file}")).to eq(signature)
      end
    end
    # rubocop:enable RSpec/LeakyLocalVariable
  end

  private

  def md5(file)
    Digest::MD5.hexdigest(File.read(file))
  end
end
