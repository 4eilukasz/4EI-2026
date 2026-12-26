const prodYearFrom = document.getElementById('production_year_from');
const prodYearTo = document.getElementById('production_year_to');

function syncProdYears(source){
    const valueFrom = prodYearFrom.value ? Number(prodYearFrom.value) : null;
    const valueTo = prodYearTo.value ? Number(prodYearTo.value) : null;

    if(source === prodYearTo && valueFrom !== null && valueTo !== null && valueFrom > valueTo){
        prodYearFrom.value = '';
    }
    if(source === prodYearFrom && valueFrom !== null && valueTo !== null && valueTo < valueFrom){
        prodYearTo.value = '';
    }

    const activeFrom = prodYearFrom.value ? Number(prodYearFrom.value) : null;
    const activeTo = prodYearTo.value ? Number(prodYearTo.value) : null;

    for(const option of prodYearTo.options){
        if(!option.value) continue;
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