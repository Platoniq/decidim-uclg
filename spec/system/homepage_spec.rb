# frozen_string_literal: true

require "rails_helper"

describe "Visit the home page", :perform_enqueued do
  let(:organization) { create(:organization, available_locales: %w(en es fr ca)) }

  before do
    switch_to_host(organization.host)
    visit decidim.root_path
  end

  it "renders the home page" do
    expect(page).to have_content(translated(organization.name))
  end

  it "has matomo tracker" do
    expect(page.execute_script("return typeof window._paq")).not_to eq("undefined")
    expect(page.execute_script("return typeof window._paq")).to eq("object")
  end
end
