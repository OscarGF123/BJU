// ===== REGISTRO =====
const formRegistro = document.getElementById("formularioRegistro");

if (formRegistro) {   // solo si estamos en la página de registro
    const urlRegistro = document.getElementById("registroScript").dataset.urlregistro;

    formRegistro.addEventListener('submit', function (e) {
        e.preventDefault();
        enviarFormulario(this, urlRegistro);
    });
}

// ===== MODIFICAR PERFIL =====
const formPerfil = document.getElementById("modificarPerfil");

if (formPerfil) {   // solo si estamos en la página de modificar perfil
    formPerfil.addEventListener('submit', function (e) {
        e.preventDefault();
        enviarFormulario(this, "/modificar_perfil/");
    });
}

// ===== FUNCIÓN COMPARTIDA =====
function enviarFormulario(formulario, url) {
    fetch(url, {
        method: "POST",
        headers: {
            'X-CSRFToken': csrftoken,
            'X-Requested-With': 'XMLHttpRequest',
        },
        body: new FormData(formulario)
    })
    .then(response => response.json())
    .then(data => {
        if (data.status === "success") {
            Swal.fire({
                background: '#1e1e1e',
                color: '#fff',
                confirmButtonColor: '#dc3545',
                icon: 'success',
                title: '¡Éxito!',
                confirmButtonText: 'Aceptar',
            }).then(() => {
                window.location.href = data.redirect_url;
            });
        } else if (data.status === "error") {
            let errorMessage = '<ul>';
            for (const [field, messages] of Object.entries(data.errors)) {
                errorMessage += `<li><strong>Campo ${field}:</strong> ${messages.join(', ')}</li>`;
            }
            errorMessage += '</ul>';
            Swal.fire({
                title: 'Error',
                html: `Error en los siguientes campos:<br>${errorMessage}`,
                icon: 'error'
            });
        }
    })
    .catch(error => console.log(error));
}

