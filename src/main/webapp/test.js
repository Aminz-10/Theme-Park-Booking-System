document.addEventListener('DOMContentLoaded', function() {
    const ticketOptions = document.querySelectorAll('.ticket-options input[type="radio"]');
    const ticketInputs = document.querySelectorAll('.tickets .ticket');
    const selectedTicketType = document.getElementById('selectedTicketType');
    const selectedVisitDate = document.getElementById('selectedVisitDate');
    const subtotalElement = document.getElementById('subtotal');
    const taxElement = document.getElementById('tax');
    const totalElement = document.getElementById('total');
    const ticketSummaryItems = document.getElementById('ticketSummaryItems');

    function updateSummary() {
        console.log('Updating summary...');
        ticketSummaryItems.innerHTML = ''; // Clear current summary items
        let subtotal = 0;

        ticketInputs.forEach(input => {
            const quantityInput = input.querySelector('input[type="number"]');
            const quantity = parseInt(quantityInput.value);
            const price = parseFloat(quantityInput.getAttribute('data-price'));
            const ageGroup = input.querySelector('span:first-child').textContent;

            console.log(`Processing: ${quantity} x ${ageGroup} @ RM${price}`);

            if (quantity > 0) {
                const itemTotal = quantity * price;
                subtotal += itemTotal;

                const ticketItem = document.createElement('div');
                ticketItem.className = 'ticket-item';
                ticketItem.innerHTML = `
                    <span>${quantity} x ${ageGroup}</span>
                    <span>RM${itemTotal.toFixed(2)}</span>
                `;
                ticketSummaryItems.appendChild(ticketItem);
            }
        });

        const tax = subtotal * 0.05;
        const total = subtotal + tax;

        subtotalElement.textContent = 'RM' + subtotal.toFixed(2);
        taxElement.textContent = 'RM' + tax.toFixed(2);
        totalElement.textContent = 'RM' + total.toFixed(2);

        console.log(`Subtotal: RM${subtotal.toFixed(2)}, Tax: RM${tax.toFixed(2)}, Total: RM${total.toFixed(2)}`);
    }

    function updateVisitDate() {
        selectedVisitDate.textContent = document.getElementById('visit-date').value;
    }

    function updateTicketType() {
        const selectedOption = document.querySelector('.ticket-options input[type="radio"]:checked');
        if (selectedOption) {
            const typeName = selectedOption.getAttribute('data-typename');
            selectedTicketType.textContent = typeName;
            updateTicketInputs(parseInt(selectedOption.getAttribute('data-typeid')));
        }
    }

    function updateTicketInputs(packageId) {
        console.log(`Updating ticket inputs for package ID: ${packageId}`);
        ticketInputs.forEach(input => {
            const dataPackage = parseInt(input.querySelector('input[type="number"]').getAttribute('data-package'));
            if (dataPackage === packageId) {
                input.style.display = 'flex';
            } else {
                input.style.display = 'none';
                input.querySelector('input[type="number"]').value = 0; // Reset quantity
            }
        });
        updateSummary();
    }

    ticketOptions.forEach(option => {
        option.addEventListener('change', updateTicketType);
    });

    ticketInputs.forEach(input => {
        input.querySelector('input[type="number"]').addEventListener('input', updateSummary);
    });

    document.getElementById('visit-date').addEventListener('change', updateVisitDate);

    // Initialize summary based on initial state
    updateVisitDate();
    updateTicketType();
});
