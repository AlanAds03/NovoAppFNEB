async function selecionarPasta() {
    const handle = await window.showDirectoryPicker();
    return handle;
}

 async function showModal(modalId) {
            var modalElement = document.getElementById(modalId);
            if (modalElement) {
                $(modalElement).modal('show');
            }
        }

async function hideModal(modalId) {
            var modalElement = document.getElementById(modalId);
            if (modalElement) {
                $(modalElement).modal('hide');
            }
        }

function downloadFile(fileName, content) {
    const blob = new Blob([content], { type: 'text/plain;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = fileName;
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
}

// Chart.js - Gerenciamento de gráficos
var chartInstances = {};

function criarGrafico(canvasId, config) {
    var ctx = document.getElementById(canvasId);
    if (!ctx) return;

    // Destroi instância anterior se existir
    if (chartInstances[canvasId]) {
        chartInstances[canvasId].destroy();
    }

    chartInstances[canvasId] = new Chart(ctx, config);
}

function destruirGrafico(canvasId) {
    if (chartInstances[canvasId]) {
        chartInstances[canvasId].destroy();
        delete chartInstances[canvasId];
    }
}