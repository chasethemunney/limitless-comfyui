FROM runpod/worker-comfyui:5.8.6-base

# Fix worker-comfyui version-skew bug: modern ComfyUI loaders read models under
# the "text_encoders" and "diffusion_models" folder keys, but the stock image's
# extra_model_paths.yaml only maps the legacy "clip"/"unet" keys from the network
# volume. This overwrites it with a config that maps the modern keys too, so
# multi-file models like Chroma (separate UNET + T5 encoder + VAE) load correctly.
COPY extra_model_paths.yaml /comfyui/extra_model_paths.yaml
