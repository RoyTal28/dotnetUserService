#!/bin/bash

# Test Runner Script for User Service
# This script runs unit tests and integration tests separately

echo "🧪 User Service Test Runner"
echo "=========================="

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${2}${1}${NC}"
}

# Function to run tests for a specific project
run_tests() {
    local project_path=$1
    local test_name=$2
    
    print_status "Running $test_name..." $YELLOW
    
    cd "$project_path"
    
    if dotnet test --verbosity normal --logger "console;verbosity=detailed"; then
        print_status "✅ $test_name passed!" $GREEN
        cd ..
        return 0
    else
        print_status "❌ $test_name failed!" $RED
        cd ..
        return 1
    fi
}

# Check if .NET is installed
if ! command -v dotnet &> /dev/null; then
    print_status "❌ .NET SDK is not installed or not in PATH" $RED
    exit 1
fi

print_status "🔍 .NET SDK Version: $(dotnet --version)" $YELLOW

# Build the main project first
print_status "🔨 Building main project..." $YELLOW
if dotnet build UserService.csproj; then
    print_status "✅ Main project build successful!" $GREEN
else
    print_status "❌ Main project build failed!" $RED
    exit 1
fi

# Initialize test results
unit_test_result=0
integration_test_result=0

# Run Unit Tests
print_status "\n📋 Starting Unit Tests..." $YELLOW
if run_tests "UserService.UnitTests" "Unit Tests"; then
    unit_test_result=0
else
    unit_test_result=1
fi

# Run Integration Tests
print_status "\n🔗 Starting Integration Tests..." $YELLOW
if run_tests "UserService.IntegrationTests" "Integration Tests"; then
    integration_test_result=0
else
    integration_test_result=1
fi

# Summary
echo
print_status "📊 Test Summary" $YELLOW
print_status "===============" $YELLOW

if [ $unit_test_result -eq 0 ]; then
    print_status "Unit Tests: PASSED ✅" $GREEN
else
    print_status "Unit Tests: FAILED ❌" $RED
fi

if [ $integration_test_result -eq 0 ]; then
    print_status "Integration Tests: PASSED ✅" $GREEN
else
    print_status "Integration Tests: FAILED ❌" $RED
fi

# Overall result
if [ $unit_test_result -eq 0 ] && [ $integration_test_result -eq 0 ]; then
    print_status "\n🎉 All tests passed!" $GREEN
    exit 0
else
    print_status "\n💥 Some tests failed!" $RED
    exit 1
fi

