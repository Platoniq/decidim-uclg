# frozen_string_literal: true

# Kept from the old config/initializers/decidim.rb (removed with secrets.yml in
# the 0.32 upgrade). Maps themselves are configured by Decidim from the MAPS_*
# environment variables.
Decidim.configure do |config|
  config.geocoder = {
    # geocoding service request timeout, in seconds (default 3)
    timeout: 5,
    # default units in kilometers
    units: :km
  }
end
