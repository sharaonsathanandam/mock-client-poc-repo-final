resource "google_datastream_stream" "biz-line-datastream"  {
    display_name = "biz-line-datastream"
    location     = "us-east4"
    stream_id    = "biz-line-datastream"
    desired_state = "RUNNING"
    project = var.project

    source_config {
        source_connection_profile = google_datastream_connection_profile.source.id
        postgresql_source_config {
            max_concurrent_backfill_tasks = 12
            publication      = "report_data"
            replication_slot = "report_data_slot"
            include_objects {
                postgresql_schemas {
                    schema = "public"
                    postgresql_tables {
                        table = "table1"
                    }
                    postgresql_tables {
                        table = "table2"
                    }
                }
            }
        }
    }

    destination_config {
        destination_connection_profile = google_datastream_connection_profile.destination.id
        bigquery_destination_config {
      data_freshness = "900s"
      single_target_dataset {
        dataset_id = "mock-data-platform-dev:biz-line"
        }
      }
    }
    backfill_none {}
  }