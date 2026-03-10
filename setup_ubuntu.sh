#!/bin/bash

echo "=========================================="
echo "Oracle Load Generator - Setup Guide"
echo "Ubuntu / Debian Installation"
echo "=========================================="
echo ""

# Step 1: Install Java (Ubuntu specific)
echo "Step 1: Installing Java..."
sudo apt update
sudo apt install -y openjdk-11-jdk

if [ $? -ne 0 ]; then
    echo "Error: Failed to install Java. Check your internet connection or package list."
    exit 1
fi

echo ""
echo "Java installed successfully:"
java -version
echo ""

# Step 2: Download Oracle JDBC Driver
echo "Step 2: Downloading Oracle JDBC Driver (ojdbc8.jar)..."

if [ ! -f "ojdbc8.jar" ]; then
    # Using the Maven central repository as it is more stable for automated scripts
    wget https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc8/21.7.0.0/ojdbc8-21.7.0.0.jar -O ojdbc8.jar
    
    if [ $? -ne 0 ]; then
        echo ""
        echo "Error: Download failed."
        echo "Please verify the URL or check your network."
        exit 1
    fi
else
    echo "ojdbc8.jar already exists, skipping download."
fi

echo ""
echo "JDBC driver ready!"
echo ""

# Step 3: Compile
echo "Step 3: Compiling OracleLoadGenerator.java..."

if [ ! -f "OracleLoadGenerator.java" ]; then
    echo "Error: OracleLoadGenerator.java not found in current directory."
    exit 1
fi

javac -cp .:ojdbc8.jar OracleLoadGenerator.java

if [ $? -ne 0 ]; then
    echo "Error: Compilation failed. Ensure your Java code is correct."
    exit 1
fi

echo "Compilation successful!"
echo ""

# Step 4: Run Instructions & Helper Script
echo "=========================================="
echo "Setup Complete!"
echo "=========================================="
echo ""
echo "To run the load generator manually:"
echo "  java -cp .:ojdbc8.jar OracleLoadGenerator"
echo ""

# Create start script
cat > start_load.sh << 'EOF'
#!/bin/bash
echo "Starting Oracle Load Generator..."
echo "Press Ctrl+C to stop"
# Re-compile just in case changes were made
javac -cp .:ojdbc8.jar OracleLoadGenerator.java
if [ $? -eq 0 ]; then
    java -cp .:ojdbc8.jar OracleLoadGenerator
else
    echo "Compilation failed, check your code."
fi
EOF

chmod +x start_load.sh

echo "Created start_load.sh helper script. Run it using: ./start_load.sh"
echo ""