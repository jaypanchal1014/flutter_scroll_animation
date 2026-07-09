# Flutter Scroll Animation

A lightweight, reusable, and easy-to-use scroll animation package for Flutter.

`flutter_scroll_animation` automatically animates widgets when they enter the visible scroll viewport.

Create beautiful fade, slide, scale, and zoom animations without manually managing `AnimationController`, scroll listeners, or viewport detection.

---

## ✨ Features

- 🎬 Animate widgets on scroll
- 👀 Automatic viewport visibility detection
- 🌫 Fade animations
- ⬆️ Fade up animation
- ⬇️ Fade down animation
- ⬅️ Fade left animation
- ➡️ Fade right animation
- 📐 Scale animation
- 🔍 Zoom animation
- 🚀 Slide animations
- 📱 Vertical scroll support
- ↔️ Horizontal scroll support
- ⏱ Custom animation duration
- ⏳ Custom animation delay
- 📈 Custom animation curves
- 👁 Custom visibility threshold
- 🔁 Animate on viewport re-entry
- 1️⃣ Animate only once
- 📋 Animated list support
- ✨ Staggered list animations
- 🎮 Controller-free API
- ⚡ Lightweight
- 📦 Reusable
- 🚫 No third-party dependencies

---

## 📦 Installation

Add `flutter_scroll_animation` to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_scroll_animation: 
      path: ../
```

Then run:

```bash
flutter pub get
```

---

## 🚀 Getting Started

Import the package:

```dart
import 'package:flutter_scroll_animation/flutter_scroll_animation.dart';
```

Wrap any widget with `ScrollAnimate`:

```dart
ScrollAnimate(
  child: MyWidget(),
)
```

That's it.

The widget automatically animates when it enters the visible scroll viewport.

---

## 🎬 Basic Usage

```dart
ListView(
  children: [
    ScrollAnimate(
      animation: ScrollAnimation.fadeUp,
      child: Card(
        child: ListTile(
          title: Text(
            'Animated Card',
          ),
        ),
      ),
    ),
  ],
)
```

No `AnimationController` is required.

No manual scroll listener is required.

---

## 🎨 Available Animations

```dart
ScrollAnimation.fade

ScrollAnimation.fadeUp

ScrollAnimation.fadeDown

ScrollAnimation.fadeLeft

ScrollAnimation.fadeRight

ScrollAnimation.scale

ScrollAnimation.zoomIn

ScrollAnimation.slideUp

ScrollAnimation.slideDown

ScrollAnimation.slideLeft

ScrollAnimation.slideRight
```

---

## 🌫 Fade Animation

```dart
ScrollAnimate(
  animation: ScrollAnimation.fade,
  child: MyWidget(),
)
```

---

## ⬆️ Fade Up

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeUp,
  child: MyWidget(),
)
```

---

## ⬇️ Fade Down

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeDown,
  child: MyWidget(),
)
```

---

## ⬅️ Fade Left

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeLeft,
  child: MyWidget(),
)
```

---

## ➡️ Fade Right

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeRight,
  child: MyWidget(),
)
```

---

## 📐 Scale Animation

```dart
ScrollAnimate(
  animation: ScrollAnimation.scale,
  child: MyWidget(),
)
```

---

## 🔍 Zoom In

```dart
ScrollAnimate(
  animation: ScrollAnimation.zoomIn,
  child: MyWidget(),
)
```

---

## 🚀 Slide Animations

### Slide Up

```dart
ScrollAnimate(
  animation: ScrollAnimation.slideUp,
  child: MyWidget(),
)
```

### Slide Down

```dart
ScrollAnimate(
  animation: ScrollAnimation.slideDown,
  child: MyWidget(),
)
```

### Slide Left

```dart
ScrollAnimate(
  animation: ScrollAnimation.slideLeft,
  child: MyWidget(),
)
```

### Slide Right

```dart
ScrollAnimate(
  animation: ScrollAnimation.slideRight,
  child: MyWidget(),
)
```

---

## ⏱ Custom Duration

Customize the animation duration:

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeUp,
  duration: const Duration(
    milliseconds: 800,
  ),
  child: MyWidget(),
)
```

---

## ⏳ Animation Delay

Delay the animation before it starts:

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeUp,
  delay: const Duration(
    milliseconds: 300,
  ),
  child: MyWidget(),
)
```

---

## 📈 Custom Animation Curve

Use any Flutter animation curve:

```dart
ScrollAnimate(
  animation: ScrollAnimation.scale,
  curve: Curves.easeInOutBack,
  child: MyWidget(),
)
```

Example curves:

```dart
Curves.easeOutCubic

Curves.easeInOut

Curves.easeInOutBack

Curves.bounceOut

Curves.elasticOut
```

---

## 👁 Visibility Threshold

Control how much of the widget must be visible before the animation starts.

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeUp,
  visibilityThreshold: 0.4,
  child: MyWidget(),
)
```

`0.4` means approximately 40% of the widget must be visible before the animation starts.

The value must be between `0.0` and `1.0`.

```dart
visibilityThreshold: 0.0
```

Animation starts as soon as the widget enters the viewport.

```dart
visibilityThreshold: 1.0
```

Animation starts when the widget is fully visible.

---

## 1️⃣ Animate Once

By default, animations run only once.

```dart
ScrollAnimate(
  animateOnce: true,
  child: MyWidget(),
)
```

When the widget leaves and re-enters the viewport, the animation will not repeat.

---

## 🔁 Repeat Animation

Set `animateOnce` to `false` to animate again when the widget re-enters the viewport.

```dart
ScrollAnimate(
  animation: ScrollAnimation.fadeUp,
  animateOnce: false,
  child: MyWidget(),
)
```

---

## ↕️ Vertical Scroll Animation

`ScrollAnimate` automatically detects vertical scrolling.

```dart
ListView.builder(
  itemCount: 20,
  itemBuilder: (
    context,
    index,
  ) {
    return ScrollAnimate(
      animation: ScrollAnimation.fadeUp,
      child: ListTile(
        title: Text(
          'Item ${index + 1}',
        ),
      ),
    );
  },
)
```

---

## ↔️ Horizontal Scroll Animation

Horizontal scrolling is automatically supported.

```dart
SizedBox(
  height: 250,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: 20,
    itemBuilder: (
      context,
      index,
    ) {
      return ScrollAnimate(
        animation: ScrollAnimation.fadeLeft,
        visibilityThreshold: 0.4,
        child: Container(
          width: 220,
          margin: const EdgeInsets.only(
            right: 16,
          ),
          alignment: Alignment.center,
          child: Text(
            'Item ${index + 1}',
          ),
        ),
      );
    },
  ),
)
```

---

# 📋 ScrollAnimateList

`ScrollAnimateList` automatically wraps every list item with `ScrollAnimate`.

Instead of writing:

```dart
ListView.builder(
  itemBuilder: (
    context,
    index,
  ) {
    return ScrollAnimate(
      child: MyWidget(),
    );
  },
)
```

Use:

```dart
ScrollAnimateList(
  itemCount: 20,
  itemBuilder: (
    context,
    index,
  ) {
    return MyWidget();
  },
)
```

---

## ✨ Animated List Example

```dart
ScrollAnimateList(
  itemCount: 30,
  animation: ScrollAnimation.fadeUp,
  interval: const Duration(
    milliseconds: 80,
  ),
  visibilityThreshold: 0.2,
  padding: const EdgeInsets.all(16),
  itemBuilder: (
    context,
    index,
  ) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(
            '${index + 1}',
          ),
        ),
        title: Text(
          'Animated Item ${index + 1}',
        ),
        subtitle: const Text(
          'Powered by flutter_scroll_animation',
        ),
      ),
    );
  },
)
```

---

## ✨ Staggered List Animation

Use `interval` to create staggered animations.

```dart
ScrollAnimateList(
  itemCount: 20,
  animation: ScrollAnimation.fadeUp,
  interval: const Duration(
    milliseconds: 100,
  ),
  itemBuilder: (
    context,
    index,
  ) {
    return ProductCard();
  },
)
```

Each group of visible list items receives a progressive animation delay.

This prevents very large delays in long lists.

---

## 🎯 ScrollAnimate API

| Property | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | Required | Widget to animate |
| `animation` | `ScrollAnimation` | `fadeUp` | Animation type |
| `duration` | `Duration` | `500ms` | Animation duration |
| `delay` | `Duration` | `Duration.zero` | Animation delay |
| `curve` | `Curve` | `easeOutCubic` | Animation curve |
| `animateOnce` | `bool` | `true` | Animate only once |
| `visibilityThreshold` | `double` | `0.1` | Required visible fraction |

---

## 📋 ScrollAnimateList API

| Property | Type | Default | Description |
|---|---|---|---|
| `itemCount` | `int` | Required | Number of list items |
| `itemBuilder` | `IndexedWidgetBuilder` | Required | Builds list items |
| `animation` | `ScrollAnimation` | `fadeUp` | Animation type |
| `duration` | `Duration` | `500ms` | Animation duration |
| `interval` | `Duration` | `80ms` | Stagger interval |
| `curve` | `Curve` | `easeOutCubic` | Animation curve |
| `animateOnce` | `bool` | `true` | Animate only once |
| `visibilityThreshold` | `double` | `0.1` | Visible fraction |
| `scrollDirection` | `Axis` | `vertical` | Scroll direction |
| `padding` | `EdgeInsetsGeometry?` | `null` | List padding |
| `controller` | `ScrollController?` | `null` | Scroll controller |
| `physics` | `ScrollPhysics?` | `null` | Scroll physics |
| `shrinkWrap` | `bool` | `false` | Shrink wrap list |

---

## 💻 Complete Example

```dart
import 'package:flutter/material.dart';
import 'package:flutter_scroll_animation/flutter_scroll_animation.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Flutter Scroll Animation',
          ),
        ),
        body: ScrollAnimateList(
          itemCount: 30,
          animation: ScrollAnimation.fadeUp,
          interval: const Duration(
            milliseconds: 80,
          ),
          visibilityThreshold: 0.2,
          padding: const EdgeInsets.all(16),
          itemBuilder: (
            context,
            index,
          ) {
            return Card(
              margin: const EdgeInsets.only(
                bottom: 12,
              ),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    '${index + 1}',
                  ),
                ),
                title: Text(
                  'Animated Item ${index + 1}',
                ),
                subtitle: const Text(
                  'Scroll to see the animation',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
```

---



## 📄 License
MIT License
 
Copyright (c) 2026 Excelsior Technologies
 
Permission is hereby granted, free of charge, to any person obtaining a copy

of this software and associated documentation files (the "Software"), to deal

in the Software without restriction, including without limitation the rights

to use, copy, modify, merge, publish, distribute, sublicense, and/or sell

copies of the Software, and to permit persons to whom the Software is

furnished to do so, subject to the following conditions:
 
The above copyright notice and this permission notice shall be included in all

copies or substantial portions of the Software.
 
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR

IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,

FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE

AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER

LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,

OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE

SOFTWARE.
 

---

