# Test image sized to ~1.5GB using random (incompressible) data.
# Adjust SIZE_MB to control the final image size.
FROM ubuntu:22.04

ARG SIZE_MB=1500

# Generate a file of random bytes so the image cannot be compressed away.
# Using /dev/urandom ensures the layer doesn't dedupe or compress.
RUN dd if=/dev/urandom of=/payload.bin bs=1M count=${SIZE_MB} status=progress

CMD ["/bin/bash"]
