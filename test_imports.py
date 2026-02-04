#!/usr/bin/env python
"""Test script to verify all imports work correctly."""

import sys
import traceback

print("Testing imports...")

try:
    print("1. Testing google.genai...")
    import google.genai as genai
    print("   ✓ google.genai imported successfully")
except Exception as e:
    print(f"   ✗ Failed: {e}")
    traceback.print_exc()
    sys.exit(1)

try:
    print("2. Testing sentence_transformers...")
    from sentence_transformers import SentenceTransformer
    print("   ✓ sentence_transformers imported successfully")
except Exception as e:
    print(f"   ✗ Failed: {e}")
    traceback.print_exc()
    sys.exit(1)

try:
    print("3. Testing Flask...")
    from flask import Flask
    print("   ✓ Flask imported successfully")
except Exception as e:
    print(f"   ✗ Failed: {e}")
    traceback.print_exc()
    sys.exit(1)

try:
    print("4. Testing api module...")
    from api import api
    print("   ✓ api module imported successfully")
except Exception as e:
    print(f"   ✗ Failed: {e}")
    traceback.print_exc()
    sys.exit(1)

try:
    print("5. Testing main app...")
    from main import app
    print("   ✓ main app imported successfully")
except Exception as e:
    print(f"   ✗ Failed: {e}")
    traceback.print_exc()
    sys.exit(1)

print("\nAll imports successful!")
