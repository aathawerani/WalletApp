FROM node:20-bullseye

RUN apt-get update && apt-get install -y openjdk-11-jdk wget unzip && apt-get clean

ENV ANDROID_SDK_ROOT=/opt/android-sdk
RUN mkdir -p $ANDROID_SDK_ROOT

# Download commandline tools safely into a temp folder
RUN wget https://dl.google.com/android/repository/commandlinetools-linux-8512546_latest.zip -O /tmp/sdk.zip && \
    mkdir -p $ANDROID_SDK_ROOT/cmdline-tools && \
    unzip /tmp/sdk.zip -d $ANDROID_SDK_ROOT/cmdline-tools/tmp && \
    rm /tmp/sdk.zip

# Support ALL Google folder structures
RUN mkdir -p $ANDROID_SDK_ROOT/cmdline-tools/latest && \
    if [ -d "$ANDROID_SDK_ROOT/cmdline-tools/tmp/cmdline-tools" ]; then \
        mv $ANDROID_SDK_ROOT/cmdline-tools/tmp/cmdline-tools/* $ANDROID_SDK_ROOT/cmdline-tools/latest/; \
    else \
        mv $ANDROID_SDK_ROOT/cmdline-tools/tmp/* $ANDROID_SDK_ROOT/cmdline-tools/latest/; \
    fi && \
    rm -rf $ANDROID_SDK_ROOT/cmdline-tools/tmp

# Accept licenses
RUN yes | $ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager --licenses

# Install required SDK packages
RUN $ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager \
    "platform-tools" \
    "platforms;android-34" \
    "build-tools;34.0.0"

# Install React Native CLI globally
#RUN npm install -g react-native-cli

# Set app directory
WORKDIR /app
