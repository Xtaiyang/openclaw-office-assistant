---
name: smart-home
description: "使用此技能控制智能家居设备，包括灯光、音箱和 Spotify。当用户需要控制家庭设备、播放音乐或管理智能家居时触发。支持语音或消息控制。"
license: Apache 2.0
metadata:
  version: "1.0"
  author: "OpenClaw Challenge Team"
  tags: [smart, home, automation, iot, lights, speakers, spotify]
---

# 智能家居控制

## 支持的设备

- **灯光**: 智能灯光控制
- **音箱**: 智能音箱管理
- **Spotify**: 音乐播放控制

## 核心功能

### 灯光控制
```python
# 示例代码：智能灯光控制
import requests

def control_lights(device_id, state, brightness=None, color=None):
    """控制智能灯光"""
    # 示例：使用 Philips Hue API
    bridge_ip = "192.168.1.100"
    username = "your_hue_username"
    
    url = f"http://{bridge_ip}/api/{username}/lights/{device_id}/state"
    
    data = {
        "on": state
    }
    
    if brightness is not None:
        data["bri"] = brightness  # 0-254
    
    if color is not None:
        # 颜色转换逻辑
        data["hue"] = color.get("hue", 0)
        data["sat"] = color.get("sat", 254)
    
    response = requests.put(url, json=data)
    return response.json()

# 示例：使用 Home Assistant API
def control_lights_home_assistant(entity_id, state, brightness=None):
    url = "http://homeassistant.local:8123/api/services/light/turn_on"
    headers = {
        "Authorization": "Bearer your_long_lived_token",
        "Content-Type": "application/json"
    }
    
    data = {
        "entity_id": entity_id
    }
    
    if brightness is not None:
        data["brightness"] = brightness
    
    response = requests.post(url, headers=headers, json=data)
    return response.json()
```

### 音箱控制
```python
# 示例代码：智能音箱控制
import requests

def control_speaker(device_id, action, volume=None):
    """控制智能音箱"""
    # 示例：使用 Sonos API
    url = f"http://{device_id}:1400/MediaRenderer/AVTransport/Control"
    
    if action == "play":
        # 播放逻辑
        pass
    elif action == "pause":
        # 暂停逻辑
        pass
    elif action == "stop":
        # 停止逻辑
        pass
    
    if volume is not None:
        # 音量控制
        volume_url = f"http://{device_id}:1400/MediaRenderer/RenderingControl/Control"
        # 音量设置逻辑
    
    return {"status": "success"}

# 示例：使用 Home Assistant 控制音箱
def control_speaker_home_assistant(entity_id, action, volume=None):
    if action == "play":
        service = "media_player/turn_on"
    elif action == "pause":
        service = "media_player/media_pause"
    elif action == "stop":
        service = "media_player/media_stop"
    
    url = f"http://homeassistant.local:8123/api/services/{service}"
    headers = {
        "Authorization": "Bearer your_long_lived_token",
        "Content-Type": "application/json"
    }
    
    data = {
        "entity_id": entity_id
    }
    
    if volume is not None:
        data["volume_level"] = volume  # 0.0-1.0
    
    response = requests.post(url, headers=headers, json=data)
    return response.json()
```

### Spotify 控制
```python
# 示例代码：Spotify 控制
import spotipy
from spotipy.oauth2 import SpotifyOAuth

def get_spotify_client():
    """获取 Spotify 客户端"""
    sp = spotipy.Spotify(
        auth_manager=SpotifyOAuth(
            client_id="your_client_id",
            client_secret="your_client_secret",
            redirect_uri="http://localhost:8888/callback",
            scope="user-read-playback-state,user-modify-playback-state"
        )
    )
    return sp

def control_spotify(action, uri=None, volume=None):
    """控制 Spotify 播放"""
    sp = get_spotify_client()
    
    if action == "play":
        if uri:
            sp.start_playback(uris=[uri])
        else:
            sp.start_playback()
    elif action == "pause":
        sp.pause_playback()
    elif action == "next":
        sp.next_track()
    elif action == "previous":
        sp.previous_track()
    
    if volume is not None:
        sp.volume(volume)  # 0-100
    
    return {"status": "success"}

def search_spotify(query, type="track", limit=5):
    """搜索 Spotify 内容"""
    sp = get_spotify_client()
    results = sp.search(q=query, type=type, limit=limit)
    return results
```

## 使用场景

### 1. 家庭自动化
- 基于时间的灯光自动控制
- 语音指令控制设备
- 场景模式切换（如电影模式、阅读模式）

### 2. 音乐控制
- 语音点播音乐
- 播放列表管理
- 多房间音乐同步

### 3. 远程控制
- 通过消息远程控制家中设备
- 离家模式自动关闭设备
- 安全监控集成

## 配置要求

- **灯光控制**: 需要智能灯光系统（如 Philips Hue、Home Assistant）
- **音箱控制**: 需要智能音箱设备
- **Spotify**: 需要 Spotify Premium 账户和 API 凭证

## 安全注意事项
- 保护 API 密钥和凭证
- 避免在不安全的网络上控制设备
- 限制设备控制权限
- 定期更新设备固件
