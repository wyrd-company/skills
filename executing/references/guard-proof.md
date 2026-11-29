# Prove the guards

A passing suite can leave a broken guard undetected. A check your change relies on for correctness or safety is proved when breaking it makes a named test fail for the expected reason. Run the test with the guard intact and with it broken. Use the repository's mutation testing tool and hand over the report so the reviewer can see which assertion caught each mutation.

For a source-rewriting run, start in a disposable checkout at the revision you mean to prove. Check that the sources match that revision before running probes and after restoring them. If you reuse the checkout, repeat the check before running it again.

Use an input that exercises the guarded path in both runs. Keep the fixture and other guards from masking the outcome. Check that a probe builds and fails at the named assertion. For an intermittent failure, run the same probe against the known failing revision and the revision you intend to deliver, and report the runs and failures for each.
