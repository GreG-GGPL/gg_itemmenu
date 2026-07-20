const app = document.getElementById('app');
const itemList = document.getElementById('item-list');
const dropZone = document.getElementById('drop-zone');

// Słuchacz eventów wysyłanych z client.lua
window.addEventListener('message', function(event) {
    const data = event.data;

    if (data.action === 'open') {
        app.style.display = 'flex';
        renderItems(data.items);
    } else if (data.action === 'close') {
        app.style.display = 'none';
    }
});

// Funkcja renderująca przedmioty z configu w menu NUI
function renderItems(items) {
    itemList.innerHTML = '';

    items.forEach(item => {
        const card = document.createElement('div');
        card.classList.add('item-card');
        card.setAttribute('draggable', 'true');
        
        // Zapisujemy dane przedmiotu w atrybutach elementu HTML
        card.dataset.name = item.name;
        card.dataset.amount = item.amount;

        // Ikona pobierana bezpośrednio z ox_inventory dla spójności wizualnej
        const icon = document.createElement('img');
        icon.classList.add('item-icon');
        icon.src = `nui://ox_inventory/web/images/${item.name}.png`;
        // Zabezpieczenie na wypadek braku ikony w ox_inventory
        icon.onerror = function() {
            this.src = `nui://ox_inventory/web/images/unknown.png`;
        };

        const label = document.createElement('div');
        label.classList.add('item-label');
        label.innerText = item.label;

        const count = document.createElement('div');
        count.classList.add('item-count');
        count.innerText = `Ilość: x${item.amount}`;

        card.appendChild(icon);
        card.appendChild(label);
        card.appendChild(count);

        // Eventy Drag and Drop dla klocka przedmiotu
        card.addEventListener('dragstart', function(e) {
            card.classList.add('dragging');
            e.dataTransfer.setData('text/plain', JSON.stringify({
                name: card.dataset.name,
                amount: parseInt(card.dataset.amount)
            }));
        });

        card.addEventListener('dragend', function() {
            card.classList.remove('dragging');
        });

        itemList.appendChild(card);
    });
}

// Eventy dla strefy dropowania (lewa strona nad ox_inventory)
dropZone.addEventListener('dragover', function(e) {
    e.preventDefault();
    dropZone.classList.add('drag-over');
});

dropZone.addEventListener('dragleave', function() {
    dropZone.classList.remove('drag-over');
});

dropZone.addEventListener('drop', function(e) {
    e.preventDefault();
    dropZone.classList.remove('drag-over');

    try {
        const rawData = e.dataTransfer.getData('text/plain');
        if (rawData) {
            const itemData = JSON.parse(rawData);
            
            // Wysyłamy informację do client.lua o chęci dodania przedmiotu
            fetch(`https://${GetParentResourceName()}/giveItem`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8'
                },
                body: JSON.stringify({
                    name: itemData.name,
                    amount: itemData.amount
                })
            });
        }
    } catch (err) {
        console.error("Błąd podczas dropowania przedmiotu: ", err);
    }
});

// Zamknięcie menu po wciśnięciu klawisza ESC
window.addEventListener('keydown', function(event) {
    if (event.key === 'Escape') {
        fetch(`https://${GetParentResourceName()}/closeMenu', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json; charset=UTF-8'
            }
        });
    }
});