export PATH=$PATH:/opt/android-sdk/tools/bin
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
export PATH=$PATH:$JAVA_HOME/bin

/opt/android-sdk/tools/bin/sdkmanager --licenses << EOF
y
y
y
y
y
y
y
EOF
