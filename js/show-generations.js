document.addEventListener('DOMContentLoaded', () => {
  const modelSelect = document.getElementById('model');
  const generationSelect = document.getElementById('generation');
  if (!modelSelect || !generationSelect) return;

  let controller = null;

  modelSelect.addEventListener('change', async () => {
    const model_ID = modelSelect.value;

    if (controller) {
      controller.abort();
    }
    controller = new AbortController();

    generationSelect.innerHTML = '<option value="" disabled selected hidden>Ładowanie generacji</option>';
    generationSelect.disabled = true;

    if (!model_ID) {
      generationSelect.innerHTML = '<option value="" disabled selected hidden>Wybierz model</option>';
      generationSelect.disabled = false;
      window.CarSearch?.run();
      return;
    }

    const params = new URLSearchParams({ model_ID });

    try {
      const response = await fetch(`./api/get-generations.php?${params.toString()}`, {
        signal: controller.signal,
      });
      const text = await response.text();

      if (!response.ok) {
        throw new Error(`HTTP ${response.status}: ${text.slice(0, 200)}`);
      }

      const data = JSON.parse(text);

      generationSelect.innerHTML = '<option value="" disabled selected hidden>Generacja</option>';

      if (!Array.isArray(data) || data.length === 0) {
        generationSelect.innerHTML = '<option value="" disabled selected>Brak generacji</option>';
        generationSelect.disabled = false;
        window.CarSearch?.run();
        return;
      }

      for (const generation of data) {
        const option = document.createElement('option');
        option.value = generation.generation_ID;
        const name = generation.generation_name || '';
        option.textContent = name.toUpperCase();
        generationSelect.appendChild(option);
      }

      generationSelect.disabled = false;
      window.CarSearch?.run();
    } catch (error) {
      if (error.name === 'AbortError') return;
      console.error('Błąd pobierania generacji z bazy:', error);
      generationSelect.innerHTML = '<option value="" disabled selected>Błąd ładowania</option>';
      generationSelect.disabled = false;
    }
  });
});