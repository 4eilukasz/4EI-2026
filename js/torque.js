const torqueFrom = document.getElementById('torque_from');
const torqueTo = document.getElementById('torque_to');

function syncTorqueRange(source) {
  const minLimit = '1';
  const maxLimit = '2000';

  const valueFrom = torqueFrom.value !== '' ? Number(torqueFrom.value) : null;
  const valueTo = torqueTo.value !== '' ? Number(torqueTo.value) : null;

  if (source === torqueTo && valueFrom !== null && valueTo !== null && valueFrom > valueTo) {
    torqueFrom.value = String(valueTo);
  }
  if (source === torqueFrom && valueFrom !== null && valueTo !== null && valueTo < valueFrom) {
    torqueTo.value = String(valueFrom);
  }

  const activeFrom = torqueFrom.value !== '' ? Number(torqueFrom.value) : null;
  const activeTo = torqueTo.value !== '' ? Number(torqueTo.value) : null;

  torqueTo.min = activeFrom !== null ? String(activeFrom) : minLimit;
  torqueFrom.max = activeTo !== null ? String(activeTo) : maxLimit;
}

torqueFrom.addEventListener('input', () => syncTorqueRange(torqueFrom));
torqueTo.addEventListener('input', () => syncTorqueRange(torqueTo));
syncTorqueRange(null);