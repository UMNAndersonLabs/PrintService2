module MaterialHelper
  def visible_materials
    Material.where(hidden: false)
  end
end
