document.addEventListener('DOMContentLoaded', () => {
  function syncNumericRange(fromEl, toEl, minLimit, maxLimit, source) {
    const valueFrom = fromEl.value !== '' ? Number(fromEl.value) : null;
    const valueTo = toEl.value !== '' ? Number(toEl.value) : null;

    if (source === toEl && valueFrom !== null && valueTo !== null && valueFrom > valueTo) {
      fromEl.value = String(valueTo);
    }
    if (source === fromEl && valueFrom !== null && valueTo !== null && valueTo < valueFrom) {
      toEl.value = String(valueFrom);
    }

    const activeFrom = fromEl.value !== '' ? Number(fromEl.value) : null;
    const activeTo = toEl.value !== '' ? Number(toEl.value) : null;

    toEl.min = activeFrom !== null ? String(activeFrom) : String(minLimit);
    fromEl.max = activeTo !== null ? String(activeTo) : String(maxLimit);
  }

  function bindNumericRange(fromId, toId, minLimit, maxLimit) {
    const fromEl = document.getElementById(fromId);
    const toEl = document.getElementById(toId);
    if (!fromEl || !toEl) return;

    const run = (source) => syncNumericRange(fromEl, toEl, minLimit, maxLimit, source);
    fromEl.addEventListener('input', () => run(fromEl));
    toEl.addEventListener('input', () => run(toEl));
    run(null);
  }

  function bindYearRange(fromId, toId) {
    const prodYearFrom = document.getElementById(fromId);
    const prodYearTo = document.getElementById(toId);
    if (!prodYearFrom || !prodYearTo) return;

    function syncProdYears(source) {
      const valueFrom = prodYearFrom.value ? Number(prodYearFrom.value) : null;
      const valueTo = prodYearTo.value ? Number(prodYearTo.value) : null;

      if (source === prodYearTo && valueFrom !== null && valueTo !== null && valueFrom > valueTo) {
        prodYearFrom.value = '';
      }
      if (source === prodYearFrom && valueFrom !== null && valueTo !== null && valueTo < valueFrom) {
        prodYearTo.value = '';
      }

      const activeFrom = prodYearFrom.value ? Number(prodYearFrom.value) : null;
      const activeTo = prodYearTo.value ? Number(prodYearTo.value) : null;

      for (const option of prodYearTo.options) {
        if (!option.value) continue;
        option.disabled = activeFrom !== null && Number(option.value) < activeFrom;
      }

      for (const option of prodYearFrom.options) {
        if (!option.value) continue;
        option.disabled = activeTo !== null && Number(option.value) > activeTo;
      }
    }

    prodYearFrom.addEventListener('change', () => syncProdYears(prodYearFrom));
    prodYearTo.addEventListener('change', () => syncProdYears(prodYearTo));
    syncProdYears(null);
  }

  bindNumericRange('capacity_from', 'capacity_to', 100, 2000);
  bindNumericRange('torque_from', 'torque_to', 1, 2000);
  bindNumericRange('power_from', 'power_to', 0, 2000);
  bindYearRange('production_year_from', 'production_year_to');
});