class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :artwork

  def subtotal
    unit_price * (quantity || 1)
  end
end
