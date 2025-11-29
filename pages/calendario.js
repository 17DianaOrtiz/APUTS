document.addEventListener('DOMContentLoaded', function () {
    const calendarContainer = document.getElementById('calendar-container');
    if (!calendarContainer) return;

    const today = new Date();
    let currentMonth = today.getMonth();
    let currentYear = today.getFullYear();

    function pad(num) {
        return num < 10 ? "0" + num : num;
    }

    function renderCalendar(month, year) {

        const firstDay = new Date(year, month, 1);
        const lastDay = new Date(year, month + 1, 0);
        const daysInMonth = lastDay.getDate();

        const monthNames = ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
            "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"];
        const dayNames = ["Dom", "Lun", "Mar", "Mié", "Jue", "Vie", "Sáb"];

        let html = `
        <div class="calendar-header d-flex justify-content-between">
            <button id="prev" class="btn btn-sm btn-outline-primary">←</button>
            <h5>${monthNames[month]} ${year}</h5>
            <button id="next" class="btn btn-sm btn-outline-primary">→</button>
        </div>
        <table class="table table-bordered calendar-table">
            <thead>
                <tr>${dayNames.map(d => `<th>${d}</th>`).join("")}</tr>
            </thead>
            <tbody>`;

        let date = 1;
        for (let i = 0; i < 6; i++) {
            html += "<tr>";
            for (let j = 0; j < 7; j++) {

                if (i === 0 && j < firstDay.getDay()) {
                    html += "<td></td>";
                } else if (date > daysInMonth) {
                    html += "<td></td>";
                } else {

                    const formatted = `${year}-${pad(month+1)}-${pad(date)}`;

                    const hayEvento = lugaresJS.some(l => l.fecha.startsWith(formatted));

                    const isToday =
                        date === today.getDate() &&
                        month === today.getMonth() &&
                        year === today.getFullYear();

                    html += `
                        <td class="${isToday ? 'today' : ''} ${hayEvento ? 'evento-dia':''}"
                            data-date="${formatted}">
                            ${date}
                        </td>`;
                    date++;
                }
            }
            html += "</tr>";
        }

        html += "</tbody></table>";
        calendarContainer.innerHTML = html;

        // CLICK
        document.querySelectorAll('td[data-date]').forEach(cell => {
            cell.addEventListener('click', () => {
                window.location.href = 'Lugares.jsp?fecha=' + cell.dataset.date;
            });
        });

        // Navegación
        document.getElementById('prev').addEventListener('click', () => {
            currentMonth--;
            if (currentMonth < 0) {
                currentMonth = 11;
                currentYear--;
            }
            renderCalendar(currentMonth, currentYear);
        });

        document.getElementById('next').addEventListener('click', () => {
            currentMonth++;
            if (currentMonth > 11) {
                currentMonth = 0;
                currentYear++;
            }
            renderCalendar(currentMonth, currentYear);
        });
    }

    renderCalendar(currentMonth, currentYear);
});
