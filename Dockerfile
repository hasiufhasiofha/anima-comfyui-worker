FROM runpod/worker-comfyui:5.8.5-base

# Install huggingface_hub for downloading models
RUN pip install --no-cache-dir huggingface_hub

# Download Anima model files from HuggingFace
# diffusion model
RUN python3 -c "\
from huggingface_hub import hf_hub_download; \
hf_hub_download(\
    repo_id='circlestone-labs/Anima', \
    filename='split_files/diffusion_models/anima-base-v1.0.safetensors', \
    local_dir='/tmp/hf', \
    repo_type='model' \
); \
import shutil, os; \
os.makedirs('/comfyui/models/diffusion_models', exist_ok=True); \
shutil.move('/tmp/hf/split_files/diffusion_models/anima-base-v1.0.safetensors', \
            '/comfyui/models/diffusion_models/anima-base-v1.0.safetensors') \
"

# text encoder
RUN python3 -c "\
from huggingface_hub import hf_hub_download; \
hf_hub_download(\
    repo_id='circlestone-labs/Anima', \
    filename='split_files/text_encoders/qwen_3_06b_base.safetensors', \
    local_dir='/tmp/hf', \
    repo_type='model' \
); \
import shutil, os; \
os.makedirs('/comfyui/models/text_encoders', exist_ok=True); \
shutil.move('/tmp/hf/split_files/text_encoders/qwen_3_06b_base.safetensors', \
            '/comfyui/models/text_encoders/qwen_3_06b_base.safetensors') \
"

# VAE
RUN python3 -c "\
from huggingface_hub import hf_hub_download; \
hf_hub_download(\
    repo_id='circlestone-labs/Anima', \
    filename='split_files/vae/qwen_image_vae.safetensors', \
    local_dir='/tmp/hf', \
    repo_type='model' \
); \
import shutil, os; \
os.makedirs('/comfyui/models/vae', exist_ok=True); \
shutil.move('/tmp/hf/split_files/vae/qwen_image_vae.safetensors', \
            '/comfyui/models/vae/qwen_image_vae.safetensors') \
"

RUN rm -rf /tmp/hf
