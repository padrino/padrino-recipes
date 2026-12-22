##
# This is an extension for ActiveRecord where if you add +has_locale+ to
# your model:
#
#   class Post < ActiveRecord::Base
#     has_locale
#   end
#
# and set per-locale columns:
#
#   post.description_ru = "I'm Russian"
#   post.description_en = "I'm English"
#   post.description_it = "I'm Italian"
#
# then with:
#
#   I18n.locale = :it
#
# calling directly:
#
#   post.description
#
# returns:
#
#   post.description_it => "I'm Italian"
#
# prereqs:
# sudo gem install padrino-contrib
#
require_contrib('orm/active_record/translate')
