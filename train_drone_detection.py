"""
train_drone_detection.py
========================
UAV / Drone Detection — YOLOv11n Training Pipeline
Designed for:
  • Edge deployment (Raspberry Pi 4/5, Jetson Nano, OAK-D)
  • Small fast-moving targets in sky backgrounds
  • Large datasets (via Ultralytics streaming loader)
  • Resume, multi-GPU, and pretrained-transfer support

Usage:
    python train_drone_detection.py                                     # defaults
    python train_drone_detection.py --data dataset/data.yaml --epochs 200
    python train_drone_detection.py --resume runs/detect/drone_v1/weights/last.pt
    python train_drone_detection.py --model yolo11s.pt                  # use small variant
"""

import argparse
import json
import os
import sys
import time
from pathlib import Path
from datetime import datetime

import torch
import yaml
from ultralytics import YOLO

# ──────────────────────────────────────────────────────────────────────────────
# Hyper-parameter presets tuned for drone detection
# ──────────────────────────────────────────────────────────────────────────────

DRONE_HYPERPARAMS = {
    # ── Optimizer ──────────────────────────────────────────────────────
    "optimizer":   "AdamW",      # AdamW converges better than SGD for small datasets
    "lr0":         0.001,        # Initial learning rate
    "lrf":         0.01,         # Final LR = lr0 * lrf (cosine schedule)
    "momentum":    0.937,
    "weight_decay": 0.0005,
    "warmup_epochs": 3.0,
    "warmup_momentum": 0.8,
    "warmup_bias_lr":  0.1,

    # ── Loss weights ──────────────────────────────────────────────────
    "box": 7.5,                  # Box regression loss weight
    "cls": 0.5,                  # Classification loss weight (single class → lower)
    "dfl": 1.5,                  # Distribution focal loss

    # ── NMS / inference ──────────────────────────────────────────────
    "nms":         False,        # YOLO11 uses end-to-end (no separate NMS needed)
    "conf":        0.25,
    "iou":         0.7,
    "max_det":     300,

    # ── Mosaic & augmentation ─────────────────────────────────────────
    # Strong augmentation is critical for drone detection across altitudes
    "mosaic":       1.0,         # Mosaic augmentation (essential for small objects)
    "mixup":        0.1,
    "copy_paste":   0.1,         # Copy-paste augmentation for small drones
    "degrees":      10.0,        # Rotation ±10° (drones are viewed from any angle)
    "translate":    0.1,
    "scale":        0.5,         # Scale ±50% — critical for detecting drones at range
    "shear":        2.0,
    "perspective":  0.0,
    "flipud":       0.0,
    "fliplr":       0.5,
    "hsv_h":        0.015,
    "hsv_s":        0.7,
    "hsv_v":        0.4,
    "erasing":      0.4,         # Random erasing helps against partial occlusion
    "auto_augment": "randaugment",

    # ── Training ──────────────────────────────────────────────────────
    "close_mosaic": 10,          # Disable mosaic in last N epochs for stable convergence
    "amp":          True,        # Mixed precision (FP16 on GPU)
    "seed":         42,
    "deterministic": True,
    "verbose":      True,
    "plots":        True,
    "save":         True,
    "save_period":  10,          # Save checkpoint every N epochs
    "patience":     50,          # Early stopping patience

    # ── Overlap / small object handling ──────────────────────────────
    "overlap_mask": True,
    "mask_ratio":   4,
}


# ──────────────────────────────────────────────────────────────────────────────
# Training Function
# ──────────────────────────────────────────────────────────────────────────────

def train(
    data_yaml:    str  = "dataset/data.yaml",
    model_name:   str  = "yolo11n.pt",
    epochs:       int  = 150,
    imgsz:        int  = 640,
    batch:        int  = -1,        # -1 = auto-batch (recommended)
    workers:      int  = 8,
    device:       str  = "",        # "" = auto-detect GPU/CPU
    project:      str  = "runs/detect",
    name:         str  = "drone_v1",
    resume:       str  = "",        # path to last.pt to resume training
    pretrained:   bool = True,      # use COCO pretrained weights
    freeze:       int  = 0,         # freeze first N backbone layers (0=none)
    rect:         bool = False,     # rectangular training (good for non-square drones)
    cache:        str  = "ram",     # "ram" | "disk" | False — cache for speed
    multi_scale:  bool = True,      # vary input size ±50% during training
) -> Path:
    """
    Train a YOLOv11n model for drone detection.
    Returns path to best.pt weights.
    """

    # ── Device selection ──────────────────────────────────────────────
    if not device:
        device = "0" if torch.cuda.is_available() else "cpu"
    print(f"\n🚀 Training on device: {device}")
    print(f"   Model    : {model_name}")
    print(f"   Data     : {data_yaml}")
    print(f"   Epochs   : {epochs}")
    print(f"   Img size : {imgsz}")

    # ── Load model ────────────────────────────────────────────────────
    if resume:
        print(f"\n▶  Resuming from: {resume}")
        model = YOLO(resume)
    else:
        model = YOLO(model_name)

    # ── Freeze backbone layers (optional transfer learning trick) ─────
    if freeze and not resume:
        freeze_layers(model, freeze)

    # ── Merge hyperparams ─────────────────────────────────────────────
    hp = DRONE_HYPERPARAMS.copy()
    hp.update({
        "epochs":      epochs,
        "imgsz":       imgsz,
        "batch":       batch,
        "workers":     workers,
        "device":      device,
        "project":     project,
        "name":        name,
        "pretrained":  pretrained,
        "rect":        rect,
        "cache":       cache,
        "multi_scale": multi_scale,
        "data":        data_yaml,
    })

    # ── Train ─────────────────────────────────────────────────────────
    start = time.time()
    results = model.train(**hp)
    elapsed = time.time() - start

    # ── Report ────────────────────────────────────────────────────────
    best_pt = Path(project) / name / "weights" / "best.pt"
    print("\n" + "═" * 60)
    print("TRAINING COMPLETE")
    print("═" * 60)
    print(f"  Time elapsed : {elapsed/3600:.2f} h")
    print(f"  Best weights : {best_pt}")
    if hasattr(results, "results_dict"):
        rd = results.results_dict
        print(f"  mAP@0.5      : {rd.get('metrics/mAP50(B)', 0):.4f}")
        print(f"  mAP@0.5:0.95 : {rd.get('metrics/mAP50-95(B)', 0):.4f}")
        print(f"  Precision    : {rd.get('metrics/precision(B)', 0):.4f}")
        print(f"  Recall       : {rd.get('metrics/recall(B)', 0):.4f}")
    print("═" * 60)

    # ── Save training meta ────────────────────────────────────────────
    meta = {
        "model":     model_name,
        "data":      data_yaml,
        "epochs":    epochs,
        "imgsz":     imgsz,
        "device":    str(device),
        "timestamp": datetime.now().isoformat(),
        "best_pt":   str(best_pt),
    }
    meta_path = Path(project) / name / "training_meta.json"
    with open(meta_path, "w") as f:
        json.dump(meta, f, indent=2)

    return best_pt


# ──────────────────────────────────────────────────────────────────────────────
# Layer Freezing (transfer learning helper)
# ──────────────────────────────────────────────────────────────────────────────

def freeze_layers(model: YOLO, n: int = 10):
    """Freeze first *n* layers for fine-tuning a pre-trained backbone."""
    backbone_layers = list(model.model.model.children())[:n]
    for layer in backbone_layers:
        for param in layer.parameters():
            param.requires_grad = False
    print(f"  ❄  Frozen first {n} backbone layers for fine-tuning")


# ──────────────────────────────────────────────────────────────────────────────
# Validation after training
# ──────────────────────────────────────────────────────────────────────────────

def validate(weights_path: str, data_yaml: str, imgsz: int = 640, device: str = "") -> dict:
    """Run full validation on the trained model."""
    if not device:
        device = "0" if torch.cuda.is_available() else "cpu"

    model = YOLO(weights_path)
    metrics = model.val(
        data    = data_yaml,
        imgsz   = imgsz,
        batch   = 32,
        device  = device,
        conf    = 0.001,        # low conf for computing mAP properly
        iou     = 0.6,
        verbose = True,
        plots   = True,
    )

    rd = metrics.results_dict
    print("\n── VALIDATION RESULTS ──────────────────────────────────────")
    print(f"  mAP@0.5      : {rd.get('metrics/mAP50(B)', 0):.4f}")
    print(f"  mAP@0.5:0.95 : {rd.get('metrics/mAP50-95(B)', 0):.4f}")
    print(f"  Precision    : {rd.get('metrics/precision(B)', 0):.4f}")
    print(f"  Recall       : {rd.get('metrics/recall(B)', 0):.4f}")
    print(f"  F1-score     : {rd.get('metrics/F1(B)', 0):.4f}")
    return rd


# ──────────────────────────────────────────────────────────────────────────────
# CLI
# ──────────────────────────────────────────────────────────────────────────────

def parse_args():
    p = argparse.ArgumentParser(description="Train YOLOv11n for drone detection")

    p.add_argument("--data",       default="dataset/data.yaml",
                   help="Path to data.yaml")
    p.add_argument("--model",      default="yolo11n.pt",
                   choices=["yolo11n.pt", "yolo11s.pt", "yolo11m.pt",
                            "yolo11l.pt", "yolo11x.pt"],
                   help="YOLO11 variant (n=nano for edge, s=small, etc.)")
    p.add_argument("--epochs",     type=int,   default=150)
    p.add_argument("--imgsz",      type=int,   default=640)
    p.add_argument("--batch",      type=int,   default=-1,
                   help="-1 = auto-batch (recommended)")
    p.add_argument("--workers",    type=int,   default=8)
    p.add_argument("--device",     default="",
                   help="cuda device: 0, 0,1,2,3 or cpu. Empty=auto")
    p.add_argument("--project",    default="runs/detect")
    p.add_argument("--name",       default="drone_v1")
    p.add_argument("--resume",     default="",
                   help="Resume from last.pt")
    p.add_argument("--freeze",     type=int, default=0,
                   help="Freeze first N backbone layers")
    p.add_argument("--no-cache",   action="store_true",
                   help="Disable dataset caching (for very large datasets)")
    p.add_argument("--validate",   action="store_true",
                   help="Run validation after training")
    return p.parse_args()


if __name__ == "__main__":
    args = parse_args()

    cache = False if args.no_cache else "ram"

    best_pt = train(
        data_yaml  = args.data,
        model_name = args.model,
        epochs     = args.epochs,
        imgsz      = args.imgsz,
        batch      = args.batch,
        workers    = args.workers,
        device     = args.device,
        project    = args.project,
        name       = args.name,
        resume     = args.resume,
        freeze     = args.freeze,
        cache      = cache,
    )

    if args.validate:
        validate(str(best_pt), args.data)
