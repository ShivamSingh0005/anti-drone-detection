from ultralytics import YOLO

if __name__ == '__main__':
    print('Starting training...')
    model = YOLO('yolo11n.pt')
    results = model.train(
        data='data_drone_training.yaml',
        epochs=50,
        imgsz=640,
        batch=8,
        device=0,
        workers=0  # Fix Windows multiprocessing issue
    )
    print('Training complete!')
    print(f'Best weights: runs/detect/train/weights/best.pt')
