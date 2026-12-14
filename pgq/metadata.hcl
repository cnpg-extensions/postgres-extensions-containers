# SPDX-FileCopyrightText: Copyright © contributors to CNPG Extensions.
# SPDX-License-Identifier: Apache-2.0
metadata = {
  name                     = "pgq"
  sql_name                 = "pgq"
  image_name               = "pgq"
  licenses                 = ["ISC"]
  shared_preload_libraries = []
  postgresql_parameters    = {
  }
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
        // renovate: suite=bookworm-pgdg depName=postgresql-18-pgq3
        package = "3.5.3-1.pgdg12+1"
        // renovate: suite=bookworm-pgdg depName=postgresql-18-pgq3 extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "3.5.3"
      }
      "19" = {
        // renovate: suite=bookworm-pgdg depName=postgresql-19-pgq3
        package = "3.5.3-1.pgdg12+1"
        // renovate: suite=bookworm-pgdg depName=postgresql-19-pgq3 extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "3.5.3"
      }
    }
    trixie = {
      "18" = {
        // renovate: suite=trixie-pgdg depName=postgresql-18-pgq3
        package = "3.5.3-1.pgdg13+1"
        // renovate: suite=trixie-pgdg depName=postgresql-18-pgq3 extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "3.5.3"
      }
      "19" = {
        // renovate: suite=trixie-pgdg depName=postgresql-19-pgq3
        package = "3.5.3-1.pgdg13+1"
        // renovate: suite=trixie-pgdg depName=postgresql-19-pgq3 extractVersion=^(?<version>\d+\.\d+\.\d+)
        sql     = "3.5.3"
      }
    }
  }
}
