##
# This module extends ActiveRecord.
#
# Add a +permalink_<lang>+ column to your model for each language
# (for example +permalink_en+, +permalink_fr+, +permalink_de+) alongside
# the source columns (+title_en+, +title_fr+, +title_de+), then use
# +has_i18n_permalink+:
#
#   class Page < ActiveRecord::Base
#     has_i18n_permalink :title, :langs => [:en, :fr, :de]
#   end
#
# prereqs:
# sudo gem install padrino-contrib
#
require_contrib('orm/active_record/permalink_i18n')
