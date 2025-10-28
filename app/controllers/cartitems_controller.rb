class CartItemsController < ApplicationController
  before_action :set_cart

  def new
    @product = Product.find(params[:product_id])
    @cart_item = CartItem.new
  end

  def create
    @product = Product.find(params[:product_id])
    @cart_item = @cart.cart_items.build(product: @product, qty: params[:cart_item][:qty])

    if @cart_item.save
      redirect_to cart_path(@cart), notice: "商品をカートに追加しました"
    else
      render :new
    end
  end

  def destroy
    cart_item = @cart.cart_items.find(params[:id])
    cart_item.destroy
    redirect_to cart_path(@cart), notice: "商品を削除しました"
  end

  private

  def set_cart
    @cart = Cart.find(1) 
  end
end
