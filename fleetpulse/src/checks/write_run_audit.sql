-- Section 15.3. Companion addition: the book describes this task but does not print it.
INSERT INTO IDENTIFIER(:catalog || '.ops.job_run_audit')
VALUES (:job_name, :run_id, :trigger_type,
        :ingest_result, :transform_result, :reconcile_result, current_timestamp());
