const btnToggleVisibility = document.getElementById('btnToggleVisibility');
const alert1 = document.getElementById('alert1');

const btnToggleDisplay = document.getElementById('btnToggleDisplay');
const alert2 = document.getElementById('alert2');

if (btnToggleVisibility && alert1) {
  btnToggleVisibility.addEventListener('click', () => {
    alert1.classList.toggle('niewidoczny');
  });
}

if (btnToggleDisplay && alert2) {
  btnToggleDisplay.addEventListener('click', () => {
    alert2.classList.toggle('ukryty');
  });
}