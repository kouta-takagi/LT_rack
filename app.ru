# class App
#   def call(env)
#     [
#       200,
#       {"content-type" => "text/plain"},
#       ["hello"],
#     ]
#   end
# end

# run App.new

# class App
#   def call(env)
#     method = env["REQUEST_METHOD"]
#     path = env["PATH_INFO"]

#     case [method, path]
#     when ["GET", "/hello"]
#       [200, {}, ["hello"]]
#     when ["GET", "/hellohello"]
#       [200, {}, ["hellohello"]]
#     else
#       [200, {}, ["none"]]
#     end
#   end
# end
# run App.new

# require "rack/request"
# require "rack/response"

# class App
#   def call(env)
#     request = Rack::Request.new(env)

#     case [request.request_method, request.path_info]
#     in ["GET", "/hello"]
#       Rack::Response.new("hello", 200).finish
#     in ["GET", "/hellohello"]
#       Rack::Response.new("hellohello", 200).finish
#     end
#   end
# end

# run App.new

require "action_controller/railtie"

class App < Rails::Application
  config.secret_key_base = "secret_key_base"
  config.logger = Logger.new($stdout)
  Rails.logger  = config.logger

  routes.draw do
    root "apps#index"
    resources :apps, only: :show, path: "hello"
  end
end

class AppsController < ActionController::Base
  def index
    render plain: "hello"
  end

  def show
    render plain: "Hello #{params[:id]}!"
  end
end

run Rails.application