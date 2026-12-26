const powerFrom = document.getElementById('power_from');
const powerTo = document.getElementById('power_to');

function syncPowerRange(source) {
    const valueFrom = powerFrom.value !== '' ? Number(powerFrom.value) : null;
    const valueTo = powerTo.value !== '' ? Number(powerTo.value) : null;

    if (source === powerTo && valueFrom !== null && valueTo !== null && valueFrom > valueTo) {
      powerFrom.value = valueTo;
    }
    if (source === powerFrom && valueFrom !== null && valueTo !== null && valueTo < valueFrom) {
      powerTo.value = valueFrom;
    }

    const activeFrom = powerFrom.value !== '' ? Number(powerFrom.value) : null;
    const activeTo = powerTo.value !== '' ? Number(powerTo.value) : null;

    powerTo.min = activeFrom !== null ? String(activeFrom) : '0';
    powerFrom.max = activeTo !== null ? String(activeTo) : '2000';
}

powerFrom.addEventListener('input', () => syncPowerRange(powerFrom));
powerTo.addEventListener('input', () => syncPowerRange(powerTo));