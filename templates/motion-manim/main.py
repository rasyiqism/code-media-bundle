from manim import *

# Render:
# manim -pqh main.py MainScene
# manim -ql main.py MainScene      # low quality (fast)

class MainScene(Scene):
    def construct(self):
        title = Text("Hello Manim", font_size=72)
        subtitle = Text("code-driven motion graphic", font_size=36).next_to(title, DOWN)
        self.play(Write(title))
        self.play(FadeIn(subtitle, shift=UP))
        self.play(title.animate.set_color(YELLOW))
        self.wait(1)
