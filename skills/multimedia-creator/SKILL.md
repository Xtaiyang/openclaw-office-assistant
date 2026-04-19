---
name: multimedia-creator
description: "使用此技能进行多媒体创作，包括 AI 图片生成、视频帧处理和语音转文字。当用户需要创建图片、处理视频或转换语音时触发。支持内容创作提效和多媒体处理。"
license: Apache 2.0
metadata:
  version: "1.0"
  author: "OpenClaw Challenge Team"
  tags: [multimedia, ai, image, video, audio, content, creation]
---

# 多媒体创作助手

## 支持的功能

- **AI 图片生成**: 基于文本描述生成图片
- **视频帧处理**: 视频分析、帧提取、处理
- **语音转文字**: 音频文件转文字、实时语音识别

## 核心功能

### AI 图片生成
```python
# 示例代码：AI 图片生成
import requests

# 使用 API 生成图片
def generate_image(prompt, size="1024x1024"):
    api_key = "your_api_key"
    url = "https://api.openai.com/v1/images/generations"
    
    headers = {
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json"
    }
    
    data = {
        "prompt": prompt,
        "n": 1,
        "size": size
    }
    
    response = requests.post(url, headers=headers, json=data)
    return response.json()

# 示例：本地模型生成图片
def generate_image_local(prompt):
    # 这里可以集成本地图片生成模型
    # 例如使用 Stable Diffusion
    return "path/to/generated/image.png"
```

### 视频帧处理
```python
# 示例代码：视频帧处理
import cv2
import os

def extract_frames(video_path, output_dir, interval=1):
    """提取视频帧"""
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)
    
    cap = cv2.VideoCapture(video_path)
    frame_count = 0
    saved_count = 0
    
    while cap.isOpened():
        ret, frame = cap.read()
        if not ret:
            break
        
        if frame_count % interval == 0:
            frame_path = os.path.join(output_dir, f"frame_{saved_count:04d}.jpg")
            cv2.imwrite(frame_path, frame)
            saved_count += 1
        
        frame_count += 1
    
    cap.release()
    return saved_count

def process_video_frame(frame):
    """处理单帧图片"""
    # 示例：灰度转换
    gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
    # 示例：边缘检测
    edges = cv2.Canny(gray, 100, 200)
    return edges
```

### 语音转文字
```python
# 示例代码：语音转文字
import speech_recognition as sr
import whisper

def transcribe_audio(audio_path):
    """将音频文件转为文字"""
    # 方法1：使用 SpeechRecognition
    r = sr.Recognizer()
    with sr.AudioFile(audio_path) as source:
        audio = r.record(source)
    
    try:
        text = r.recognize_google(audio, language="zh-CN")
        return text
    except Exception as e:
        print(f"Error: {e}")
    
    # 方法2：使用 Whisper
    model = whisper.load_model("base")
    result = model.transcribe(audio_path, language="zh")
    return result["text"]

def real_time_transcription():
    """实时语音识别"""
    r = sr.Recognizer()
    with sr.Microphone() as source:
        print("请开始说话...")
        audio = r.listen(source)
    
    try:
        text = r.recognize_google(audio, language="zh-CN")
        return text
    except Exception as e:
        return f"Error: {e}"
```

## 使用场景

### 1. 内容创作
- 根据文本描述生成插图
- 为文章或演示文稿创建配图
- 生成社交媒体内容图片

### 2. 视频处理
- 分析视频内容
- 提取关键帧
- 视频内容识别和标注

### 3. 语音处理
- 会议录音转文字
- 视频字幕生成
- 语音笔记整理

## 配置要求

- **AI 图片生成**: 需要配置图片生成 API 或本地模型
- **视频处理**: 需要安装 OpenCV
- **语音转文字**: 需要安装 SpeechRecognition 和 Whisper

## 安全注意事项
- 遵循 API 使用条款和限制
- 保护 API 密钥和凭证
- 注意版权和知识产权
- 避免生成不当内容
