document.addEventListener('DOMContentLoaded', () => {

    const brandSelect = document.getElementById('brand');
    const trimSelect = document.getElementById('trim');

    if (!brandSelect || !trimSelect) return;

    let controller = null;

    brandSelect.addEventListener('change', async () => {
        const brand_ID = brandSelect.value;

        if (controller) {
            controller.abort();
        }
        controller = new AbortController();

        trimSelect.innerHTML = '<option value="" disabled selected hidden>Ładowanie wersji wyposażenia</option>';
        trimSelect.disabled = true;

        if (!brand_ID) {
            trimSelect.innerHTML = '<option value="" disabled selected hidden>Wybierz markę</option>';
            trimSelect.disabled = false;
            window.CarSearch?.run();
            return;
        }

        const params = new URLSearchParams({ brand_ID });

        try {
            const response = await fetch(`./api/get-trims.php?${params.toString()}`, {
                signal: controller.signal,
            });
            const text = await response.text();

            if (!response.ok) {
                throw new Error(`HTTP ${response.status}: ${text.slice(0, 200)}`);
            }

            const data = JSON.parse(text);

            trimSelect.innerHTML = '<option value="" disabled selected hidden>Wersja wyposażenia</option>';

            if (!Array.isArray(data) || data.length === 0) {
                trimSelect.innerHTML = '<option value="" disabled selected>Brak wersji wyposażenia</option>';
                trimSelect.disabled = false;
                window.CarSearch?.run();
                return;
            }

            for (const trim of data) {
                const option = document.createElement('option');
                option.value = trim.trim_ID;
                const name = trim.trim_name || '';
                option.textContent = name.toUpperCase();
                trimSelect.appendChild(option);
            }

            trimSelect.disabled = false;
            window.CarSearch?.run();
        } catch (error) {
            if (error.name === 'AbortError') return;
            console.error('Błąd pobierania wersji wyposażenia z bazy:', error);
            trimSelect.innerHTML = '<option value="" disabled selected>Błąd ładowania</option>';
            trimSelect.disabled = false;
        }
    });
});