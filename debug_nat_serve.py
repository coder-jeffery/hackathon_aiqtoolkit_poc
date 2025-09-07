# debug_nat_serve.py
import debugpy
import sys
import os

# Configure debugpy
debugpy.listen(("localhost", 12361))
print("🐛 Waiting for debugger to attach on port 12361...")
print("💡 In VS Code: Run 'Python: Remote Attach' debug configuration")
debugpy.wait_for_client()

# Set environment variables
os.environ["TAVILY_API_KEY"] = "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"

# Import NAT CLI
from nat.cli.main import run_cli

if __name__ == "__main__":
    # Set command line arguments for nat serve
    sys.argv = [
        "nat",
        "serve",
        "--config_file", "configs/hackathon_config.yml",
        "--host", "0.0.0.0",
        "--port", "8001",
        "--reload", "false"  # Disable reload for debugging
    ]
    
    print("🚀 Starting NAT serve in debug mode...")
    run_cli()