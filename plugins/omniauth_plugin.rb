##
# Authentication Plugin via OmniAuth 2 on Padrino
#
# https://github.com/omniauth/omniauth
#
# OmniAuth 2 accepts only POST requests on /auth/:provider and validates the
# CSRF token using Padrino's built-in session[:csrf] token. Use button_to or
# form_tag(..., method: :post) for sign-in links, and add a callback route:
#
#   get :auth_callback, map: '/auth/:provider/callback' do
#     auth = request.env['omniauth.auth']
#     ...
#   end
#
# Set OmniAuth.config.allowed_hosts (or OmniAuth.config.full_host in production)
# to match your deployment hosts.
#
OMNIAUTH = <<-OMNIAUTH
    # Sign-in is refused on any other host: add your own before you deploy.
    OmniAuth.config.allowed_hosts = ['localhost', '127.0.0.1']

    app.use OmniAuth::Builder do
      provider :developer if Padrino.env == :development
      # provider :github, ENV['GITHUB_KEY'], ENV['GITHUB_SECRET']
    end
OMNIAUTH
require_dependencies 'omniauth', version: '~> 2.2'
initializer :omniauth, OMNIAUTH, skip: true
