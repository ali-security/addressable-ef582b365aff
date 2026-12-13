# frozen_string_literal: true

# Seal: loaded only on the truffleruby-22.x legs (SPEC_OPTS in test.yml).
# TruffleRuby 22's regexp engine picks different captures than Onigmo for
# 2.9.0's lazy nested quantifiers, so the "compared with 2.9.0" oracle in
# template_match_spec.rb captures differently there; the patched matcher
# captures the same values as on CRuby. Not packed into the gem.
RSpec.configure do |config|
  config.filter_run_excluding(
    full_description: /compared with 2\.9\.0 captures the same values as 2\.9\.0 for /
  )
end
