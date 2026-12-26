document.addEventListener('DOMContentLoaded', () => {
  const brandSelect = document.getElementById('brand');
  const modelSelect = document.getElementById('model');
  const generationSelect = document.getElementById('generation');
  if (!brandSelect || !modelSelect || !generationSelect) return;

  let controller = null;

  brandSelect.addEventListener('change', async () => {
    const brand_ID = brandSelect.value;

    if (controller) {
      controller.abort();
    }
    controller = new AbortController();

    // 1. Reset i blokada modeli na czas ładowania
    modelSelect.innerHTML = '<option value="" disabled selected hidden>Ładowanie modeli</option>';
    modelSelect.disabled = true;

    // 2. Natychmiastowy reset i blokada generacji (bo marka się zmieniła)
    generationSelect.innerHTML = '<option value="" disabled selected hidden>Wybierz model</option>';
    generationSelect.disabled = true;

    if (!brand_ID) {
      modelSelect.innerHTML = '<option value="" disabled selected hidden>Wybierz markę</option>';
      modelSelect.disabled = false;
      window.CarSearch?.run();
      return;
    }

    const params = new URLSearchParams({ brand_ID });

    try {
      const response = await fetch(`./api/get-models.php?${params.toString()}`, {
        signal: controller.signal,
      });
      const text = await response.text();

      if (!response.ok) {
        throw new Error(`HTTP ${response.status}: ${text.slice(0, 200)}`);
      }

      const data = JSON.parse(text);

      if (!Array.isArray(data) || data.length === 0) {
        modelSelect.innerHTML = '<option value="" disabled selected>Brak modeli</option>';
        modelSelect.disabled = false;
        window.CarSearch?.run();
        return;
      }

      modelSelect.innerHTML = '<option value="" disabled selected hidden>Model</option>';

      for (const model of data) {
        const option = document.createElement('option');
        option.value = model.model_ID;
        const name = model.model_name || '';
        option.textContent = name.charAt(0).toUpperCase() + name.slice(1);
        modelSelect.appendChild(option);
      }

      modelSelect.disabled = false;
      window.CarSearch?.run();
    } catch (error) {
      if (error.name === 'AbortError') return;
      console.error('There was an unexpected error fetching the models:', error);
      modelSelect.innerHTML = '<option value="" disabled selected>ERROR</option>';
      modelSelect.disabled = false;
    }
  });
});