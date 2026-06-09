class MaterialController < SecurePageController
  def all
    @materials = Material.all
  end

  def show
    @material = Material.find(params[:id])
  end

  def update
    @material = Material.find(params[:id])
    puts params[:material]
    @material.update permit_material_params
    @material.printer = Printer.find_by(id: @material.printer_id)
    puts @material
    unless @material.valid?
      puts "========== MATERIAL INVALID =========="
    end
    @material.save
    redirect_to @material
  end

  def delete
    @material = Material.find(params[:id])
    @material.delete
    redirect_to "/material"
  end

  def new
    @material = Material.new
  end

  def create
    @material = Material.new material_params
    @material.printer = Printer.find_by(id: @material.printer_id)
    @material.save
    redirect_to @material
  end

  def permit_material_params
    params.require(:material).permit(:name, :price, :colors, :hidden, :printer_id)
  end

  def material_params
    params.expect(material: [ :name, :price, :colors, :hidden, :printer_id ])
  end
end
