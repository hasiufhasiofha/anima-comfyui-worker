# anima-comfyui-worker

RunPod serverless worker for ComfyUI with the Anima image generation model.

Built on `runpod/worker-comfyui:5.8.5-base` with the following model files baked in:

- `models/diffusion_models/anima-base-v1.0.safetensors`
- `models/text_encoders/qwen_3_06b_base.safetensors`
- `models/vae/qwen_image_vae.safetensors`
