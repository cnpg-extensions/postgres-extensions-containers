# SPDX-FileCopyrightText: Copyright © contributors to CNPG Extensions.
# SPDX-License-Identifier: Apache-2.0
metadata = {
  name                     = "pointcloud"
  sql_name                 = "pointcloud"
  image_name               = "pointcloud"
  licenses                 = ["BSD-3-Clause"]
  shared_preload_libraries = []
  postgresql_parameters    = {}
  extension_control_path   = []
  dynamic_library_path     = []
  ld_library_path          = []
  bin_path                 = []
  env                      = {}
  auto_update_os_libs      = false
  required_extensions      = []
  create_extension         = true

  versions = {
    bookworm = {
      "18" = {
        // renovate: suite=bookworm-pgdg depName=postgresql-18-pointcloud
        package = "1.2.5-5.pgdg12+1"
        // renovate: suite=bookworm-pgdg depName=postgresql-18-pointcloud extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "1.2.5"
      }
      "19" = {
        // renovate: suite=bookworm-pgdg depName=postgresql-19-pointcloud
        package = "1.2.5-5.pgdg12+1"
        // renovate: suite=bookworm-pgdg depName=postgresql-19-pointcloud extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "1.2.5"
      }
    }
    trixie = {
      "18" = {
        // renovate: suite=trixie-pgdg depName=postgresql-18-pointcloud
        package = "1.2.5-5.pgdg13+1"
        // renovate: suite=trixie-pgdg depName=postgresql-18-pointcloud extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "1.2.5"
      }
      "19" = {
        // renovate: suite=trixie-pgdg depName=postgresql-19-pointcloud
        package = "1.2.5-5.pgdg13+1"
        // renovate: suite=trixie-pgdg depName=postgresql-19-pointcloud extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "1.2.5"
      }
    }
  }
}
