#!/usr/bin/env python3
"""Display selected fields from the saved GitHub profile response."""

import json
from pathlib import Path


profile_path = Path(__file__).with_name("github_profile.json")
profile = json.loads(profile_path.read_text(encoding="utf-8"))

print(f"Name: {profile.get('name')}")
print(f"Public repositories: {profile.get('public_repos')}")
print(f"Followers: {profile.get('followers')}")
print(f"Joined: {profile.get('created_at')}")

