# -----------------------------------------------------------------------------
# Cuda image with cuDNN dev version libraries, required to compile darknet
# Building Darknet-cuda-cudnn image
# -----------------------------------------------------------------------------
FROM nvcr.io/nvidia/cuda:11.4.3-cudnn8-devel-ubuntu20.04 as darknet_builder
ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt install -y ca-certificates build-essential gcc g++ cmake git
WORKDIR /
# Lock darknet version for reproducibility
RUN git clone https://github.com/AlexeyAB/darknet && cd darknet && git checkout 59c86222c5387bffd9108a21885f80e980ece234
# compile GPU version
RUN cd darknet \
  && sed -i 's/GPU=0/GPU=1/' Makefile \
  && sed -i 's/CUDNN=0/CUDNN=1/' Makefile \
  && sed -i 's/CUDNN_HALF=0/CUDNN_HALF=1/' Makefile \
  && sed -i 's/LIBSO=0/LIBSO=1/' Makefile \
  && make -j 4 && mv libdarknet.so libdarknet_gpu.so
# compile CPU version
RUN cd darknet \
  && sed -i 's/GPU=1/GPU=0/' Makefile \
  && sed -i 's/CUDNN=1/CUDNN=0/' Makefile \
  && sed -i 's/CUDNN_HALF=1/CUDNN_HALF=0/' Makefile \
  && make -j 4 && mv libdarknet.so libdarknet_cpu.so
# -----------------------------------------------------------------------------
# Cuda image with cuDNN runtime (smaller) without dev packages
# Output: GPU + CPU image
# -----------------------------------------------------------------------------

# Use Python 3.11 with Slim base image
FROM python:3.11-slim-bookworm

COPY --from=darknet_builder /darknet /darknet

# Set working directory
WORKDIR /usr/src/app

# Copy the application code into the image
COPY ./conf /conf

# Install libgl1 for OpenCV and weget for downloading the model
RUN apt-get update && apt-get install -y libgl1 libgl1-mesa-glx libglib2.0-0 wget

# Download the ONXX machine learning model
# RUN wget https://tsd-pub-static.s3.amazonaws.com/ml-models/model-weights-5a6b1be1fa.onnx -O /conf/model/model-weights-5a6b1be1fa.onnx

# Download the Darknet YOLO machine learning model
# RUN wget https://tsd-pub-static.s3.us-east-1.amazonaws.com/ml-models/model-weights-ef79dacfd0051ab526f3002d5f5f9912.darknet -O /conf/model/model-weights-ef79dacfd0051ab526f3002d5f5f9912.darknet

# Upgrade pip
RUN pip install --upgrade pip

# Install the required Python packages
RUN pip3 install numpy==1.26.4 opencv-python==4.10.0.84 appdaemon==4.4.2 onnxruntime==1.19.2 pyyaml

# Start the AppDaemon service
CMD ["appdaemon", "-c", "/conf"]
