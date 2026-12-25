function makeResizable(resizer, panel, direction = 1) {
    resizer.addEventListener('mousedown', (e) => {
        e.preventDefault();
        const startX = e.clientX;
        const startWidth = panel.getBoundingClientRect().width;

        function onMove(ev) {
            const delta = (ev.clientX - startX) * direction;
            const newWidth = Math.max(120, Math.min(600, startWidth + delta));
            panel.style.width = newWidth + 'px';
        }
        function onUp() {
            document.removeEventListener('mousemove', onMove);
            document.removeEventListener('mouseup', onUp);
        }
        document.addEventListener('mousemove', onMove);
        document.addEventListener('mouseup', onUp);
    });
}
