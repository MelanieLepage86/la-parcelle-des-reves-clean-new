class ApplicationController < ActionController::Base
  before_action :initialize_cart
  before_action :configure_permitted_parameters, if: :devise_controller?

  def after_sign_in_path_for(resource)
    if resource.admin?
      admin_dashboard_path
    else
      super
    end
  end

  private

  def initialize_cart
    session[:cart] ||= []
  end

  def remember_guest_order(order)
    session[:guest_order_ids] = (Array(session[:guest_order_ids]) | [order.id.to_s]).last(20)
  end

  def find_guest_order
    no_store
    id = params[:id]
    raise ActiveRecord::RecordNotFound unless Array(session[:guest_order_ids]).include?(id)

    Order.find(id)
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:nom, :autre_info])
  end
end
