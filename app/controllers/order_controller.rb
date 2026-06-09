class OrderController < ApplicationController
  before_action :authenticate_order, except: [ :new ]

  def authenticate_order
    puts "Checking user against order owner..."
    @authenticated &= session_user == find_order.user
    puts "@authenticated = #{@authenticated}"
    unless @authenticated
      head 403
    end
  end

  def new
    @order = Order.new
    @attachment = Attachment.new
    @attachment.save
    @order.attachment = @attachment
    @order.material = Material.all.first
    puts "Searching for valid user in session..."
    @order.user = session_user
    puts "Order validity: #{@order.valid?}"
    @order.save
    redirect_to @order
    # show the user the print forms
  end

  def show
    @order = find_order
    @attachment = get_attachment
    @files = get_files
    if @order.ready || @order.archived
      render "order/submit"
    end
  end

  def submit
    @order = find_order
    @order.update permit_order_params
    @order.ready = true
    begin
      puts "Submitting order, valid is #{@order.valid?}"
      @order.save
    rescue ActiveRecord::RecordInvalid => invalid
      puts invalid.record.errors
    end
    redirect_to @order
  end

  private

  def find_order
    Order.find(params[:id])
  end

  def order_params
    params.expect(order: [ :material_id, :color, :payment, :comments, models: [ [] ] ])
  end

  def permit_order_params
    params.expect(order: [ :material_id, :color, :payment, :comments, models: [ [] ] ])
  end

  def get_attachment
    @order.attachment
  end

  def get_files
    @order.sliced_files
  end
end
