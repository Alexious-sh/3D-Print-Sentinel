#!/bin/bash

OUT_DIR=$1
MODEL_DIR=$OUT_DIR/model

cp -r appdaemon/conf/model $MODEL_DIR
echo "Downloading the ONXX machine learning model..."
wget https://tsd-pub-static.s3.amazonaws.com/ml-models/model-weights-5a6b1be1fa.onnx -O $MODEL_DIR/model-weights-5a6b1be1fa.onnx
echo "Downloading the Darknet YOLO machine learning model..."
wget https://tsd-pub-static.s3.us-east-1.amazonaws.com/ml-models/model-weights-ef79dacfd0051ab526f3002d5f5f9912.darknet -O $MODEL_DIR/model-weights-ef79dacfd0051ab526f3002d5f5f9912.darknet
