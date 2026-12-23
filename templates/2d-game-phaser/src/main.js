import Phaser from 'phaser';

class MainScene extends Phaser.Scene {
  constructor() { super('main'); }
  create() {
    this.cameras.main.setBackgroundColor('#1e293b');
    this.player = this.add.rectangle(400, 300, 40, 40, 0x4f8cff);
    this.physics.add.existing(this.player);
    this.player.body.setCollideWorldBounds(true);
    this.cursors = this.input.keyboard.createCursorKeys();
    this.score = 0;
    this.scoreText = this.add.text(16, 16, 'Score: 0', {fontSize: '20px', color: '#fff'});
    this.coin = this.add.circle(200, 200, 10, 0xfacc15);
    this.physics.add.existing(this.coin);
    this.physics.add.overlap(this.player, this.coin, () => {
      this.score += 1;
      this.scoreText.setText('Score: ' + this.score);
      this.coin.setPosition(Phaser.Math.Between(40, 760), Phaser.Math.Between(40, 560));
    });
    this.add.text(16, 560, 'Arrow keys to move. Edit src/main.js', {fontSize: '16px', color: '#cbd5e1'});
  }
  update() {
    const speed = 220;
    const b = this.player.body;
    b.setVelocity(0);
    if (this.cursors.left.isDown) b.setVelocityX(-speed);
    else if (this.cursors.right.isDown) b.setVelocityX(speed);
    if (this.cursors.up.isDown) b.setVelocityY(-speed);
    else if (this.cursors.down.isDown) b.setVelocityY(speed);
  }
}

new Phaser.Game({
  type: Phaser.AUTO,
  width: 800,
  height: 600,
  parent: 'game',
  physics: {default: 'arcade', arcade: {debug: false}},
  scene: [MainScene]
});
