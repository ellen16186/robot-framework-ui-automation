from PIL import Image, ImageChops
import numpy as np
from robot.api import logger
from robot.api.deco import keyword
import os

@keyword("Compare Screenshot With Baseline")
def compare_screenshot_with_baseline(current_path: str, baseline_path: str, threshold: float = 0.01):
    if not os.path.exists(current_path):
        raise AssertionError(f"Current screenshot not found: {current_path}")

    if not os.path.exists(baseline_path):
        os.makedirs(os.path.dirname(baseline_path), exist_ok=True)
        Image.open(current_path).save(baseline_path)
        logger.info(f"Baseline created at: {baseline_path}. Passing test for initial run.")
        return

    img1 = Image.open(current_path).convert("RGB")
    img2 = Image.open(baseline_path).convert("RGB")

    if img1.size != img2.size:
        min_width = min(img1.size[0], img2.size[0])
        min_height = min(img1.size[1], img2.size[1])
        
        img1 = img1.crop((0, 0, min_width, min_height))
        img2 = img2.crop((0, 0, min_width, min_height))
        
        logger.info(f"Cropped both images to: {min_width}x{min_height}")

    diff = ImageChops.difference(img1, img2)
    arr = np.array(diff)
    ratio = (arr > 0).mean()

    if ratio > threshold:
        diff_path = current_path.replace('.png', '_diff.png')
        diff.save(diff_path)
        raise AssertionError(f"Visual diff {ratio:.3%} > threshold {threshold:.2%}. Diff saved: {diff_path}")