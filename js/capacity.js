const capacityFrom = document.getElementById('capacity_from');
const capacityTo = document.getElementById('capacity_to');

function syncCapacityRange(source) {
    const valueFrom = capacityFrom.value !== '' ? Number(capacityFrom.value) : null;
    const valueTo = capacityTo.value !== '' ? Number(capacityTo.value) : null;

    if (source === capacityTo && valueFrom !== null && valueTo !== null && valueFrom > valueTo) {
      capacityFrom.value = valueTo;
    }
    if (source === capacityFrom && valueFrom !== null && valueTo !== null && valueTo < valueFrom) {
      capacityTo.value = valueFrom;
    }

    const activeFrom = capacityFrom.value !== '' ? Number(capacityFrom.value) : null;
    const activeTo = capacityTo.value !== '' ? Number(capacityTo.value) : null;

    capacityTo.min = activeFrom !== null ? String(activeFrom) : '100';
    capacityFrom.max = activeTo !== null ? String(activeTo) : '2000';
}

capacityFrom.addEventListener('input', () => syncCapacityRange(capacityFrom));
capacityTo.addEventListener('input', () => syncCapacityRange(capacityTo));