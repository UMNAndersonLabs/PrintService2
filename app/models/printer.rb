# == Schema Information
#
# Table name: printers
#
#  id         :integer          not null, primary key
#  name       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Printer < ApplicationRecord
  validates :name, presence: true
  # Do not allow deletions from printers!
  # Deletions from printers will mess up
  # formatting when mapping indexes to printer names.
  # This is not ideal, and is caused by the mismatch in printer names
  # and slicer names. In particular, Stratasys requiring two materials
  # is what really screws this up.
end
