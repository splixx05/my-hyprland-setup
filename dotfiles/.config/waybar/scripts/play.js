const mpc = document.getElementById('mpc');
const icon = document.getElementById('icon');

let isMusicPlaying = false;

mpc.addEventListener('click', () => {
  isMusicPlaying = !isMusicPlaying; // Toggle the music playback state

  // Update the icon based on the music playback state
  if (isMusicPlaying) {
    icon.src = 'playing.png'; // Replace with the icon for playing music
  } else {
    icon.src = 'paused.png'; // Replace with the icon for paused music
  }
});
