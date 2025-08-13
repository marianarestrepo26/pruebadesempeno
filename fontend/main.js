const API_URL = "http://localhost:3000";

async function loadBills() {
  const res = await fetch(`${API_URL}/bill`);
  const data = await res.json();
  const tbody = document.getElementById("billsTable");
  tbody.innerHTML = "";
  data.data.forEach(bill => {
    tbody.innerHTML += `
      <tr>
        <td class="border p-2">${bill.ID}</td>
        <td class="border p-2">${bill.Period}</td>
        <td class="border p-2">${bill.Invoiced_Amount}</td>
        <td class="border p-2">${bill.Paid_Amount || "-"}</td>
        <td class="border p-2">
          <button onclick="deleteBill(${bill.ID})" class="bg-red-500 text-white px-2 py-1 rounded">Delete</button>
        </td>
      </tr>`;
  });
}

async function deleteBill(id) {
  await fetch(`${API_URL}/bill/${id}`, { method: "DELETE" });
  loadBills();
}

document.getElementById("billForm").addEventListener("submit", async (e) => {
  e.preventDefault();
  const formData = Object.fromEntries(new FormData(e.target).entries());
  await fetch(`${API_URL}/bill`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(formData)
  });
  e.target.reset();
  loadBills();
});

loadBills();


async function deletebill(id) {
    if (!confirm('¿Estás seguro de que quieres eliminar esta factura?')) {
        return;
    }

    try {
        await fetch(`http://localhost:3000/api/bills/${id}`, {
            method: 'DELETE'
        });
        loadbills();
    } catch (error) {
        console.error('Error al eliminar factura:', error);
    }
}