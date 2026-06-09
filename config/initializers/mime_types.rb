# frozen_string_literal: true

Marcel::MimeType.extend "model/objfileformat", extensions: %w[obj], parents: "model/x.stl-binary" # Registering obj files

Marcel::MimeType.extend "model/stepformat", extensions: %w[step], parents: "model/x.stl-binary" # Registering step files
