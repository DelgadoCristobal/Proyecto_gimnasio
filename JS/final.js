//Navar dinamico
function generarNavbar(nombres, ids) {
  const ul = document.getElementById("navbarLinks");
  ul.innerHTML = ""; // Limpiar enlaces anteriores

  nombres.forEach((nombre, i) => {
    const li = document.createElement("li");
    li.className = "nav-item mx-2";

    const a = document.createElement("a");
    a.className = "nav-link" + (i === 0 ? " active" : ""); //Active en el primer enlace
    a.href = "#";
    a.textContent = nombre;

    a.addEventListener("click", () => {
      document.querySelectorAll("section").forEach(s => s.style.display = "none");
      document.getElementById(ids[i]).style.display = "block";
      document.querySelectorAll(".nav-link").forEach(link => link.classList.remove("active"));
      a.classList.add("active");
    });

    li.appendChild(a);
    ul.appendChild(li);
  });
  // Mostrar por defecto la primera sección
  document.querySelectorAll("section").forEach(s => s.style.display = "none");
  document.getElementById(ids[0]).style.display = "block";
}


// Zona Inicial
function mostrarZonaInicial() {
  document.getElementById("zonaInicial").style.display = "block";
  document.getElementById("zonaMiembro").style.display = "none";
  document.getElementById("zonaAdmin").style.display = "none";
  generarNavbar(['Inicio', 'Tarifas'], ['home', 'tarifas']);
  document.getElementById("btnLogin").style.display = "inline-block";
  document.getElementById("btnLogout").style.display = "none";

  inicializarModalForm();
  inicializarRegistroForm();
}

// Tarifas
// Variables globales para guardar la selección
let modalidadSeleccionada = "";
let periodicidadSeleccionada = "";

function seleccionarMembresia(modalidad = "", periodicidad = "") {
  modalidadSeleccionada = modalidad;
  periodicidadSeleccionada = periodicidad;

  const form = document.getElementById("membresiaModalForm");
  if (form) {
    form.modalidad.value = modalidad;
    form.periodicidad.value = periodicidad;
  }

  const modalElement = document.getElementById("membresiaModal");
  const modal = new bootstrap.Modal(modalElement);
  modal.show();
}


function pasarRegistro() {
  const modal = bootstrap.Modal.getInstance(document.getElementById("membresiaModal"));
  if (modal) modal.hide();

  document.querySelectorAll("section").forEach(s => s.style.display = "none");
  const registro = document.getElementById("registroMiembro");
  if (registro) registro.style.display = "block";
}

function inicializarModalForm() {
  const formModal = document.getElementById("membresiaModalForm");
  if (!formModal) {
    console.error("No se encontró el formulario.");
    return;
  }

  formModal.modalidad.addEventListener("change", function() {
    modalidadSeleccionada = this.value;
  });

  formModal.periodicidad.addEventListener("change", function() {
    periodicidadSeleccionada = this.value;
  });

  formModal.addEventListener("submit", function (e) {
    e.preventDefault(); //Evita que se recarge la página, no se pierde lo cargado dinámicamente
    pasarRegistro();
  });
}

function inicializarRegistroForm() {
  const formRegistro = document.getElementById("registroForm");
  if (!formRegistro) {
    console.error("No se encontró el formulario de registro.");
    return;
  }

  formRegistro.addEventListener("submit", function (e) {
    e.preventDefault();

    const formData = new FormData(formRegistro);
    formData.append("modalidad", modalidadSeleccionada);
    formData.append("periodicidad", periodicidadSeleccionada);

    fetch("../PHP/gestion/registrar_miembro.php", {
      method: "POST",
      body: formData
    })
      .then(res => res.text())
      .then(mensaje => {
        alert(mensaje);
        if (resultado.success) {
          alert("Registro exitoso. ¡Bienvenido a Strong Fit!");
          formRegistro.reset();
          document.querySelectorAll("section").forEach(s => s.style.display = "none");
          document.getElementById("home").style.display = "block";
        } else {
          alert("Error: " + (resultado.mensaje || "Registro fallido."));
        }
      })
      .catch(err => {
        console.error("Error al registrar:", err);
        alert("Error inesperado al registrar. Revisa la consola.");
      });
  });
}




//Login
let dniUsuario = null;
let rolUsuario = null;

document.addEventListener("DOMContentLoaded", () => {
  //recupera dni y rol si ya ha iniciado sesion
  dniUsuario = sessionStorage.getItem("dniUsuario");
  rolUsuario = sessionStorage.getItem("rolUsuario");

  if (rolUsuario === "miembro") {
    mostrarZonaMiembro();
  } else if (rolUsuario === "admin") {
    mostrarZonaAdmin();
  } else {
    mostrarZonaInicial();
  }
});

document.addEventListener("DOMContentLoaded", () => {
  const btnLogout = document.getElementById("btnLogout");

  btnLogout.addEventListener("click", () => {
    dniUsuario = null;
    rolUsuario = null;
    mostrarZonaInicial();
  });
});

document.addEventListener("DOMContentLoaded", () => {
  const formLogin = document.getElementById("formLogin");

  if (formLogin) {
    formLogin.addEventListener("submit", function (e) {
      e.preventDefault();       
      //Eliminar espacios en blanco
      const email = document.getElementById("emailLogin").value.trim();
      const password = document.getElementById("passwordLogin").value.trim();

      fetch("../PHP/gestion/login.php", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          emailLogin: email,
          passwordLogin: password
        })
      })
        .then(response => response.json())
        .then(data => {
          if (data.success) {
            alert("Sesión iniciada correctamente. ¡Bienvenido a Strong Fit!");
            //variables globales para mayor manejabilidad y Storage para mantener la sesion si recarga
            dniUsuario = data.dni;
            rolUsuario = data.rol;

            sessionStorage.setItem("dniUsuario", dniUsuario);
            sessionStorage.setItem("rolUsuario", rolUsuario);

            if (rolUsuario === "miembro") {
              mostrarZonaMiembro();
            } else if (rolUsuario === "admin") {
              mostrarZonaAdmin();
            }
          } else {
            alert(data.mensaje || "Error al iniciar sesión.");
          }
        })
        .catch(err => {
          console.error("Error en login:", err);
          alert("Error al intentar iniciar sesión.");
        });
    });
  }
});

//Zona Miembros
function mostrarZonaMiembro() {
  document.getElementById("zonaInicial").style.display = "none";
  document.getElementById("zonaMiembro").style.display = "block";
  document.getElementById("zonaAdmin").style.display = "none";

  generarNavbar(
    ['Mi información', 'Pagos y Membresías', 'Rutinas', 'Clases'],
    ['cuenta', 'finanzas', 'rutinas', 'clases']
  );

  document.getElementById("btnLogin").style.display = "none";
  document.getElementById("btnLogout").style.display = "inline-block";

  cargarDatosCuenta();
  botonCuenta();
  cargarMembresia();
  cargarPagos();
  cargarRutinasAsignadas();
  cargarClases();
}

function cargarDatosCuenta() {
  fetch("../PHP/cargar_datos/cargar_miembro.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ dni: dniUsuario })
  })
    .then(res => res.json())
    .then(data => {
      if (data.error) {
        alert(data.error);
        return;
      }

      // Rellena el formulario con los datos del miembro
      document.getElementById("cuentaNombre").value = data.nombre || "";
      document.getElementById("cuentaApellidos").value = data.apellidos || "";
      document.getElementById("cuentaCorreo").value = data.correo_electronico || "";
      document.getElementById("cuentaTelefono").value = data.telefono || "";
      document.getElementById("cuentaDireccion").value = data.direccion || "";
      document.getElementById("cuentaDni").value = data.dni || "";
      document.getElementById("cuentaFechaNacimiento").value = data.fecha_nacimiento || "";
      document.getElementById("cuentaFechaAlta").value = data.fecha_alta || "";
    })
    .catch(err => {
      console.error("Error al cargar miembro:", err);
      alert("Error al cargar tu información.");
    });
}



function botonCuenta() {
  const btn = document.getElementById("btnCuenta");

  btn.addEventListener("click", () => {
    const formCuenta = document.getElementById("cuentaMiembro");
    const formData = new FormData(formCuenta);

    fetch("../PHP/gestion/actualizar_miembro.php", {
      method: "POST",
      body: formData
    })
    .then(res => res.text())
    .then(mensaje => {
      alert(mensaje);
    })
    .catch(err => {
      console.error("Error al guardar:", err);
      alert("Error inesperado al guardar los cambios.");
    });
  });
}


function cargarMembresia() {
  fetch(`../PHP/cargar_datos/cargar_finanzas.php?dni=${dniUsuario}`)
    .then(res => res.json())
    .then(data => {
      if (!data.success) {
        alert(data.mensaje || "Error al cargar membresías.");
      }

      const membresias = data.membresias;
      const divActual = document.getElementById("membresiaActual");
      const divAnteriores = document.getElementById("membresiasAnteriores");

      if (membresias.length > 0) {
        const actual = membresias[0];
        divActual.innerHTML = `
          <strong>${actual.fecha_alta}</strong> — ${actual.modalidad} <span class="text-muted">(${actual.periodicidad})</span>`;

        const anteriores = membresias.slice(1);
        if (anteriores.length > 0) {
          divAnteriores.innerHTML = anteriores.map(m => `
            <div class="mb-2">
              <strong>${m.fecha_alta}</strong> — ${m.modalidad} <span class="text-muted">(${m.periodicidad})</span>
            </div>`).join("");
        }//map para devolver un string por cada elemento, join para concatenar y evitar errores en html

        document.getElementById("verMembresiasAnteriores").onclick = () => {
          if (anteriores.length === 0) {
            alert("No hay membresías anteriores.");
          } else {
            //al pulsar se muestra/oculta (si es none pasa a block y viceversa)
            divAnteriores.style.display = divAnteriores.style.display === "none" ? "block" : "none";
          }
        };
      } else {
        divActual.innerHTML = `<p class="text-muted">No tienes membresías registradas.</p>`;
      }
    })
    .catch(err => {
      console.error("Error al cargar membresías:", err);
      alert("Error al cargar membresías.");
    });
}


function cargarPagos() {
  fetch(`../PHP/cargar_datos/cargar_finanzas.php?dni=${dniUsuario}`)
    .then(res => res.json())
    .then(data => {
      if (!data.success) {
        alert(data.mensaje || "Error al cargar pagos.");
        return;
      }

      const pagos = data.pagos;
      const divPagos = document.getElementById("listaPagos");

      //funcion arrow
      const renderPagos = pagosFiltrados => {
        if (pagosFiltrados.length === 0) {
          divPagos.innerHTML = `<p class="text-muted">No se encontraron pagos en este rango.</p>`;
        } else {
          divPagos.innerHTML = pagosFiltrados.map(p => `
            <div class="mb-2">
              <strong>${p.fecha}</strong> — ${p.monto} € <span class="text-muted">(${p.metodo_pago})</span>
            </div>
          `).join("");
        }
      };

      renderPagos(pagos);

      document.getElementById("filtroPagos").addEventListener("submit", e => {
        e.preventDefault();
        const desde = document.getElementById("desdeFecha").value;
        const hasta = document.getElementById("hastaFecha").value;

        const filtrados = pagos.filter(p => {
          const f = new Date(p.fecha);
          //Si desde o hasta no se rellena se omite ese filtro

          return (!desde || f >= new Date(desde)) && (!hasta || f <= new Date(hasta));
        });

        renderPagos(filtrados);
      });
    })
    .catch(err => {
      console.error("Error al cargar pagos:", err);
      alert("Error al cargar pagos.");
    });
}

// Rutinas
function cargarRutinasAsignadas() {
  fetch(`../PHP/cargar_datos/cargar_rutinas.php?dni=${dniUsuario}`)
    .then(res => res.json())
    .then(data => {
      const contenedor = document.getElementById("rutinasGrid");
      if (!data.ok) {
        contenedor.innerHTML = `<p class="text-danger">Error: ${data.mensaje || "No se pudieron cargar las rutinas asignadas."}</p>`;
        return;
      }

      const rutinas = data.rutinas;
      if (rutinas.length === 0) {
        contenedor.innerHTML = `<p class="text-muted">No tienes rutinas asignadas actualmente.</p>`;
        return;
      }

      // Agrupar por nivel
      const rutinasPrincipiante = rutinas.filter(r => r.nivel === "Principiante");
      const rutinasIntermedio = rutinas.filter(r => r.nivel === "Intermedio");
      const rutinasAvanzado = rutinas.filter(r => r.nivel === "Avanzado");

      const generarTarjetasRutina = rutinasArray => {
        return rutinasArray.map(r => {
          let color = "border-secondary";
          let nivelBadgeClass = "bg-secondary";

          switch (r.nivel) {
            case "Principiante":
              color = "border-success";
              nivelBadgeClass = "bg-success";
              break;
            case "Intermedio":
              color = "border-warning";
              nivelBadgeClass = "bg-warning text-dark";
              break;
            case "Avanzado":
              color = "border-danger";
              nivelBadgeClass = "bg-danger";
              break;
          }

          return `
            <div class="col mb-4">
              <div class="card h-100 shadow-sm ${color}">
                <div class="card-header fw-semibold">
                  ${r.tipo} <span class="badge ${nivelBadgeClass} ms-2">${r.nivel}</span>
                </div>
                <div class="card-body">
                  <p class="mb-1"><strong>Entrenador:</strong> ${r.entrenador}</p>
                  <p class="mb-1"><strong>Inicio:</strong> ${r.fecha_comienzo}</p>
                  <p class="mb-1"><strong>Duración:</strong> ${r.duracion_semana} semanas</p>
                  <p class="mb-0"><strong>Estado:</strong> ${r.estado}</p>
                </div>
              </div>
            </div>
          `;
        }).join("");
      };

      // Generar la vista con columnas por nivel
      contenedor.innerHTML = `
        <div class="row">
          <div class="col-md-4">
            <h5 class="mb-3">Principiante</h5>
            <div class="row">
              ${rutinasPrincipiante.length > 0 ? generarTarjetasRutina(rutinasPrincipiante) : '<p class="text-muted">No tienes rutinas de nivel principiante.</p>'}
            </div>
          </div>
          <div class="col-md-4">
            <h5 class="mb-3">Intermedio</h5>
            <div class="row">
              ${rutinasIntermedio.length > 0 ? generarTarjetasRutina(rutinasIntermedio) : '<p class="text-muted">No tienes rutinas de nivel intermedio.</p>'}
            </div>
          </div>
          <div class="col-md-4">
            <h5 class="mb-3">Avanzado</h5>
            <div class="row">
              ${rutinasAvanzado.length > 0 ? generarTarjetasRutina(rutinasAvanzado) : '<p class="text-muted">No tienes rutinas de nivel avanzado.</p>'}
            </div>
          </div>
        </div>
      `;
    })
    .catch(err => {
      console.error("Error al cargar rutinas asignadas:", err);
      document.getElementById("rutinasGrid").innerHTML = `<p>Error al consultar rutinas.</p>`;
    });
}


// Clases
function cargarClases() {
  fetch(`../PHP/gestion/reserva.php?dni=${dniUsuario}`)
    .then(res => res.json())
    .then(dataReservas => {
      if (!dataReservas.ok) {
        alert(dataReservas.mensaje || "Error al consultar reservas.");
        return;
      }

      const reservas = Array.isArray(dataReservas.reservas) ? dataReservas.reservas : [];

      fetch("../PHP/cargar_datos/cargar_clases.php")
        .then(res => res.json())
        .then(clases => {
          if (!Array.isArray(clases)) {
            alert(clases.error || "Error al obtener clases.");
            return;
          }

          const tbody = document.getElementById("clasesTableBody");
          tbody.innerHTML = "";

          clases.forEach(clase => {
            const yaReservada = reservas.some(r =>
              r.nombre_clase === clase.clase &&
              r.sala === clase.sala &&
              r.fecha === clase.fecha &&
              r.hora_inicio === clase.hora_inicio
            );

            const plazasLibres = clase.max_plazas - clase.ocupadas;

            const row = document.createElement("tr");
            row.innerHTML = `
              <td>${clase.clase}</td>
              <td>${clase.sala}</td>
              <td>${clase.entrenadores}</td>
              <td>${clase.fecha}</td>
              <td>${clase.hora_inicio}</td>
              <td>${clase.hora_fin}</td>
              <td class="plazas-cell">${plazasLibres}</td>
              <td></td>
            `;

            const boton = document.createElement("button");

            if (yaReservada) {
              boton.className = "btn btn-sm btn-warning";
              boton.textContent = "Reservado";
              boton.disabled = true;
            } else if (plazasLibres === 0) {
              boton.className = "btn btn-sm btn-secondary";
              boton.textContent = "Agotado";
              boton.disabled = true;
            } else {
              boton.className = "btn btn-sm btn-outline-primary";
              boton.textContent = "Reservar";
              handleReserva(boton, clase);
            }

            row.querySelector("td:last-child").appendChild(boton);
            tbody.appendChild(row);
          });
        })
        .catch(err => {
          console.error("Error al cargar clases:", err);
          alert("Error al cargar clases.");
        });
    })
    .catch(err => {
      console.error("Error al consultar reservas:", err);
      alert("Error al consultar reservas.");
    });
}

function handleReserva(boton, clase) {
  boton.addEventListener("click", function () {
    const row = boton.closest("tr");
    const plazasCell = row.querySelector(".plazas-cell");
    const plazasActuales = parseInt(plazasCell.textContent);

    if (plazasActuales === 0) {
      alert("No hay plazas disponibles para esta clase.");
      return;
    }

    fetch("../PHP/gestion/reserva.php", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        dni: dniUsuario,
        clase: clase.clase,
        sala: clase.sala,
        fecha: clase.fecha,
        hora_inicio: clase.hora_inicio
      })
    })
      .then(res => res.json())
      .then(data => {
        if (data.ok) {
          // Marcar el botón como reservado
          boton.disabled = true;
          boton.className = "btn btn-sm btn-warning";
          boton.textContent = "Reservado";
          plazasCell.textContent = plazasActuales - 1;
          alert(data.mensaje || "Reserva confirmada.");
        } else {
          alert(data.mensaje || "No se pudo reservar.");
        }
      })
      .catch(err => {
        console.error("Error al reservar:", err);
        alert("Error al reservar.");
      });
  });
}





// Zona admin
function mostrarZonaAdmin() {
  document.querySelectorAll("section").forEach(s => s.style.display = "none");
  document.getElementById("zonaAdmin").style.display = "block";
  generarNavbar(['Miembros', 'Inventario', "Empleados", "Estadísticas"], ['adminMiembros', 'adminInventario', "adminEmpleados", "estadisticas"]);
  
  document.getElementById("btnLogin").style.display = "none";
  document.getElementById("btnLogout").style.display = "inline-block";
  inicializarModalForm();
  
  cargarMiembros();
  cargarEquipos();
  cargarEmpleados();
  cargarEstadisticas();
}

function cargarMiembros(filtroDni = "", filtroNombre = "", filtroApellidos = "") {
  fetch("../PHP/cargar_datos/cargar_miembros_admin.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      filtroDni: filtroDni.trim(),
      filtroNombre: filtroNombre.trim(),
      filtroApellidos: filtroApellidos.trim()
    })
  })
    .then(res => res.json())
    .then(data => {
      const tbody = document.getElementById("tablaMiembrosBody");
      tbody.innerHTML = "";

      if (!data.ok) {
        tbody.innerHTML = `<tr><td colspan="12" class="text-center text-danger">${data.mensaje || "Error al cargar miembros."}</td></tr>`;
        return;
      }

      const miembros = data.miembros;

      if (!Array.isArray(miembros) || miembros.length === 0) {
        tbody.innerHTML = `<tr><td colspan="12" class="text-center text-muted">No se encontraron miembros.</td></tr>`;
        return;
      }

      miembros.forEach(miembro => {
        const row = document.createElement("tr");
        row.innerHTML = `
          <td>${miembro.dni}</td>
          <td>${miembro.nombre || ""}</td>
          <td>${miembro.apellidos || ""}</td>
          <td>${miembro.fecha_nacimiento || ""}</td>
          <td>${miembro.telefono || ""}</td>
          <td>${miembro.direccion || ""}</td>
          <td>${miembro.correo_electronico || ""}</td>
          <td>${miembro.fecha_alta || ""}</td>
          <td>${miembro.referido || ""}</td>
          <td>${miembro.estado || ""}</td>
          <td>${miembro.fecha_baja || ""}</td>
          <td>
            <div class="btn-group btn-group-sm">
              <button class="btn btn-outline-primary" onclick="cargarMiembroAdmin('${miembro.dni}')">
                <i class="bi bi-pencil"></i>
              </button>
              <button class="btn btn-outline-danger" onclick="eliminarMiembro('${miembro.dni}')">
                <i class="bi bi-trash"></i>
              </button>
            </div>
          </td>
        `;
        tbody.appendChild(row);
      });
    })
    .catch(err => {
      console.error("Error al cargar miembros:", err);
      alert("Error al cargar miembros.");
    });
}


// Filtros
["filtroDniMiembro", "filtroNombreMiembro", "filtroApellidosMiembro"].forEach(id => {
  document.getElementById(id).addEventListener("keyup", () => {
    const dni = document.getElementById("filtroDniMiembro").value;
    const nombre = document.getElementById("filtroNombreMiembro").value;
    const apellidos = document.getElementById("filtroApellidosMiembro").value;
    cargarMiembros(dni, nombre, apellidos);
  });
});

// Añadir editar miembro
function cargarMiembroAdmin(dni) {
  fetch("../PHP/cargar_datos/cargar_miembro.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ dni: dni })
  })
    .then(res => res.json())
    .then(data => {
      if (data.error) {
        alert(data.error || "No se pudo cargar el miembro.");
        return;
      }

      document.querySelectorAll("section").forEach(s => s.style.display = "none");
      document.getElementById("editarMiembroAdmin").style.display = "block";

      document.getElementById("adminDni").value = data.dni || "";
      document.getElementById("adminNombre").value = data.nombre || "";
      document.getElementById("adminApellidos").value = data.apellidos || "";
      document.getElementById("adminFechaNacimiento").value = data.fecha_nacimiento || "";
      document.getElementById("adminTelefono").value = data.telefono || "";
      document.getElementById("adminDireccion").value = data.direccion || "";
      document.getElementById("adminCorreo").value = data.correo_electronico || "";
      document.getElementById("adminReferido").value = data.referido || "";
      document.getElementById("adminFechaAlta").value = data.fecha_alta || "";
      document.getElementById("adminFechaBaja").value = data.fecha_baja || "";
      document.getElementById("adminEstado").value = data.estado || "";
    })
    .catch(err => {
      console.error("Error al cargar miembro:", err);
      alert("Error al cargar miembro.");
    });
}


// Modificar miembro
function actualizarMiembroAdmin() {
  const formEditar = document.getElementById("formEditarMiembroAdmin");
  const formData = new FormData(formEditar);
  const datos = Object.fromEntries(formData.entries());

  fetch("../PHP/gestion/actualizar_miembro.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(datos)
  })
    .then(res => res.text())
    .then(mensaje => {
      alert("Miembro actualizado correctamente");

      document.querySelectorAll("section").forEach(s => s.style.display = "none");
      document.getElementById("adminMiembros").style.display = "block";

      cargarMiembros();
    })
    .catch(err => {
      console.error("Error al actualizar:", err);
      alert("Error inesperado al actualizar.");
    });
}



// Eliminar miembro
function eliminarMiembro(dni) {
  if (!confirm(`¿Seguro que quieres eliminar al miembro con DNI ${dni}?`)) return;

  fetch("../PHP/gestion/eliminar_miembro.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ dni: dni })
  })
    .then(res => res.text())
    .then(mensaje => {
      alert(mensaje);
      cargarMiembros();
    })
    .catch(err => {
      console.error("Error al eliminar miembro:", err);
      alert("Error inesperado al eliminar miembro.");
    });
}


// Inventario
function cargarEquipos() {
  const filtroNombre = document.getElementById("filtroNombreEquipo").value.trim();
  const filtroSala = document.getElementById("filtroSalaEquipo").value.trim();
  const filtroMarca = document.getElementById("filtroMarcaEquipo").value.trim();
  const filtroEstado = document.getElementById("filtroEstadoEquipo").value.trim();
  const filtroProveedor = document.getElementById("filtroProveedorEquipo").value.trim();
  const fechaDesde = document.getElementById("filtroFechaDesde").value;
  const fechaHasta = document.getElementById("filtroFechaHasta").value;

  fetch("../PHP/cargar_datos/cargar_equipos.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      filtroNombre,
      filtroSala,
      filtroMarca,
      filtroEstado,
      filtroProveedor,
      fechaDesde,
      fechaHasta
    })
  })
    .then(res => res.json())
    .then(data => {
      const tbody = document.getElementById("tablaEquiposBody");
      tbody.innerHTML = "";

      if (!Array.isArray(data)) {
        tbody.innerHTML = `<tr><td colspan="8" class="text-center text-muted">No se pudieron cargar los equipos.</td></tr>`;
        return;
      }

      data.forEach(equipo => {
        const row = document.createElement("tr");
        row.innerHTML = `
          <td>${equipo.numero}</td>
          <td>${equipo.nombre}</td>
          <td>${equipo.nombre_sala}</td>
          <td>${equipo.marca}</td>
          <td>${equipo.estado}</td>
          <td>${equipo.importe} €</td>
          <td>${equipo.fecha}</td>
          <td>${equipo.proveedor}</td>
        `;
        tbody.appendChild(row);
      });
    })
    .catch(err => {
      console.error("Error al cargar equipos:", err);
      alert("Error al cargar equipos.");
    });
}

document.getElementById("btnFiltrarEquipo").addEventListener("click", () => {
  cargarEquipos();
});

// Empleados
function cargarEmpleados() {
  const filtro = document.getElementById("filtroEmpleado").value.trim();
  const filtroTurno = document.getElementById("filtroTurnoEmpleado").value;
  const salarioMin = document.getElementById("filtroSalarioMin").value;
  const salarioMax = document.getElementById("filtroSalarioMax").value;
  const filtroRol = document.getElementById("filtroRolEmpleado").value;

  fetch("../PHP/cargar_datos/cargar_empleados.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      filtro,
      filtroTurno,
      salarioMin,
      salarioMax,
      filtroRol
    })
  })
    .then(res => res.json())
    .then(data => {
      const tbody = document.getElementById("tablaEmpleadosBody");
      tbody.innerHTML = "";

      if (!Array.isArray(data)) {
        tbody.innerHTML = `<tr><td colspan="9" class="text-center">No se pudieron cargar los empleados.</td></tr>`;
        return;
      }

      data.forEach(emp => {
        const row = document.createElement("tr");
        row.innerHTML = `
          <td>${emp.dni}</td>
          <td>${emp.nombre}</td>
          <td>${emp.apellidos}</td>
          <td>${emp.telefono}</td>
          <td>${emp.turno}</td>
          <td>${emp.salario} €</td>
          <td>${emp.rol}</td>
          <td>${emp.detalle || ""}</td>
          <td>
            <div class="btn-group btn-group-sm">
              <button class="btn btn-outline-primary" onclick="cargarEmpleadoAdmin('${emp.dni}')">
                <i class="bi bi-pencil"></i>
              </button>
              <button class="btn btn-outline-danger" onclick="eliminarEmpleado('${emp.dni}')">
                <i class="bi bi-trash"></i>
              </button>
            </div>
          </td>
        `;
        tbody.appendChild(row);
      });
    })
    .catch(err => {
      console.error("Error al cargar empleados:", err);
      alert("Error al cargar empleados.");
    });
}

function registrarEmpleado() {
  const form = document.getElementById("formNuevoEmpleado");
  const datos = Object.fromEntries(new FormData(form).entries());
  datos.rol = form.elements["rol"].value;

  switch (datos.rol) {
    case "Recepcionista":
      delete datos.especialidad;
      break;
    case "Entrenador":
      delete datos.usuario_sistema;
      break;
    case "Mantenimiento":
      delete datos.usuario_sistema;
      delete datos.especialidad;
      break;
    default:
      alert("Rol no válido.");
      return;
  }

  fetch("../PHP/gestion/registrar_empleado.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(datos)
  })
    .then(res => res.text())
    .then(mensaje => {
      alert(mensaje);
      document.querySelectorAll("section").forEach(s => s.style.display = "none");
      document.getElementById("adminEmpleados").style.display = "block";
      cargarEmpleados();
    })
    .catch(err => {
      console.error("Error al registrar empleado:", err);
      alert("Error inesperado al registrar empleado.");
    });
}


function editarEmpleado() {
  const formEditar = document.getElementById("formNuevoEmpleado");
  const formData = new FormData(formEditar);

  const rol = formEditar.elements["rol"].value;

  switch (rol) {
    case "Recepcionista":
      formData.delete("especialidad");
      break;
    case "Entrenador":
      formData.delete("usuario_sistema");
      break;
    case "Mantenimiento":
      formData.delete("usuario_sistema");
      formData.delete("especialidad");
      break;
    default:
      alert("Rol no válido.");
      return;
  }

  formData.set("rol", rol);

  fetch("../PHP/gestion/actualizar_empleado.php", {
    method: "POST",
    body: formData
  })
    .then(res => res.json())
    .then(data => {
      if (data.ok) {
        alert(data.mensaje);
        document.querySelectorAll("section").forEach(s => s.style.display = "none");
        document.getElementById("adminEmpleados").style.display = "block";
        cargarEmpleados();
      } else {
        alert(data.mensaje || "No se pudo actualizar el empleado.");
      }
    })
    .catch(err => {
      console.error("Error al actualizar empleado:", err);
      alert("Error inesperado al actualizar empleado.");
    });
}



function cargarEmpleadoAdmin(dni) {
  fetch("../PHP/cargar_datos/cargar_empleado_admin.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ dni: dni })
  })
    .then(res => res.json())
    .then(data => {

      if (data.error) {
        alert(data.error || "No se pudo cargar el empleado.");
        return;
      }

      document.querySelectorAll("section").forEach(s => s.style.display = "none");
      document.getElementById("registroEmpleado").style.display = "block";
      document.getElementById("btnRegistrarEmpleado").style.display = "none";
      document.getElementById("tituloEmpleado").textContent = "Editar Empleado";

      const form = document.getElementById("formNuevoEmpleado");
      form.elements["dni"].value = data.dni || "";
      form.elements["nombre"].value = data.nombre || "";
      form.elements["apellidos"].value = data.apellidos || "";
      form.elements["telefono"].value = data.telefono || "";
      form.elements["turno"].value = data.turno || "";
      form.elements["salario"].value = data.salario || "";
      form.elements["rol"].value = data.rol || "";

      form.elements["dni"].setAttribute("readonly", true);

      const grupoUsuario = document.getElementById("grupoUsuarioSistema");
      const grupoEspecialidad = document.getElementById("grupoEspecialidad");

      grupoUsuario.style.display = data.rol === "Recepcionista" ? "block" : "none";
      grupoEspecialidad.style.display = data.rol === "Entrenador" ? "block" : "none";

      if (data.rol === "Recepcionista") {
        form.elements["usuario_sistema"].value = data.detalle || "";
        form.elements["especialidad"].value = "";
      } else if (data.rol === "Entrenador") {
        form.elements["especialidad"].value = data.detalle || "";
        form.elements["usuario_sistema"].value = "";
      } else {
        form.elements["usuario_sistema"].value = "";
        form.elements["especialidad"].value = "";
      }
    })
    .catch(err => {
      console.error("Error al cargar empleado:", err);
      alert("Error al cargar empleado.");
    });
}

function eliminarEmpleado(dni) {
  if (!confirm(`¿Seguro que quieres eliminar al empleado con DNI ${dni}?`)) return;

  fetch("../PHP/gestion/eliminar_empleado.php", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ dni: dni })
  })
    .then(res => res.text())
    .then(mensaje => {
      alert(mensaje);
      cargarEmpleados();
    })
    .catch(err => {
      console.error("Error al eliminar empleado:", err);
      alert("Error inesperado al eliminar empleado.");
    });
}

document.addEventListener("DOMContentLoaded", () => {
  const btnNuevo = document.getElementById("btnNuevoEmpleado");
    btnNuevo.addEventListener("click", () => {
      document.querySelectorAll("section").forEach(s => s.style.display = "none");
      document.getElementById("registroEmpleado").style.display = "block";

      document.getElementById("btnRegistrarEmpleado").style.display = "inline-block";
      document.getElementById("btnEditarEmpleado").style.display = "none";
      document.getElementById("tituloEmpleado").textContent = "Registrar Empleado";

      // Limpiar formulario
      const form = document.getElementById("formNuevoEmpleado");
      form.reset();
      form.elements["dni"].removeAttribute("readonly");
      document.getElementById("grupoUsuarioSistema").style.display = "none";
      document.getElementById("grupoEspecialidad").style.display = "none";
    });
});

document.getElementById("selectRol").addEventListener("change", e => {
  const rol = e.target.value;
  document.getElementById("grupoUsuarioSistema").style.display = rol === "Recepcionista" ? "block" : "none";
  document.getElementById("grupoEspecialidad").style.display = rol === "Entrenador" ? "block" : "none";
});


// Estadísticas
function cargarEstadisticas() {
  const [anio, mes] = document.getElementById('mes').value.split('-').map(Number);

  fetch('../PHP/cargar_datos/cargar_estadisticas.php', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ anio, mes })
  })
    .then(res => res.json())
    .then(data => {

      document.getElementById('estadisticasContent').innerHTML = '';
      let html = `<h2>Estadísticas del Gimnasio (${data.periodo})</h2>
        <div class="d-grid gap-4" style="grid-template-columns: repeat(2, 1fr); display: grid; align-items: start;">`;

      html += `
      <div class="estadistica-box">
        <h4>Miembros</h4>
        <table class="table table-bordered">
          <thead>
            <tr><th>Altas</th><th>Bajas</th><th>Activos totales</th></tr>
          </thead>
          <tbody>
            <tr>
              <td>${data.miembro.altas}</td>
              <td>${data.miembro.bajas}</td>
              <td>${data.miembro.activos_totales}</td>
            </tr>
          </tbody>
        </table>
      </div>`;

      html += `
      <div class="estadistica-box">
        <h4>Ingresos</h4>
        <table class="table table-bordered">
          <thead>
            <tr><th>Pagos totales</th><th>Ingresos (€)</th></tr>
          </thead>
          <tbody>
            <tr>
              <td>${data.pagos.cantidad}</td>
              <td>${data.pagos.total_ingresos.toFixed(2)}</td>
            </tr>
          </tbody>
        </table>
      </div>`;

      html += `
      <div class="estadistica-box">
        <h4>Métodos de pago</h4>
        <table class="table table-sm table-bordered">
          <thead>
            <tr><th>Método</th><th>Ingresos (€)</th></tr>
          </thead>
          <tbody>`;
      for (const metodo in data.pagos.por_metodo) {
        html += `<tr><td>${metodo}</td><td>${data.pagos.por_metodo[metodo].toFixed(2)}</td></tr>`;
      }

      html += `
          </tbody>
        </table>
      </div>`;

      html += `
      <div class="estadistica-box">
        <h4>Membresías nuevas</h4>
        <table class="table table-bordered">
          <thead>
            <tr>
              <th>Modalidad</th>
              <th>Periodicidad</th>
              <th>Cantidad</th>
            </tr>
          </thead>
          <tbody>`;

      let total_membresias = 0;
      for (const modalidad in data.membresia.detalle) {
        for (const periodicidad in data.membresia.detalle[modalidad]) {
          const cantidad = data.membresia.detalle[modalidad][periodicidad];
          html += `
          <tr>
            <td>${modalidad}</td>
            <td>${periodicidad}</td>
            <td>${cantidad}</td>
          </tr>`;
          total_membresias += cantidad;
        }
      }

      html += `<tr class="fw-bold">
        <td colspan="2">Total nuevas</td>
        <td>${total_membresias}</td>
      </tr>
          </tbody>
        </table>
      </div>`;

      html += `
      <div class="estadistica-box">
        <h4>Máquinas por tipo</h4>
        <table class="table table-bordered">
          <thead>
            <tr><th>Tipo de máquina</th><th>Cantidad</th></tr>
          </thead>
          <tbody>`;
      for (const tipo in data.maquinas) {
        html += `<tr><td>${tipo}</td><td>${data.maquinas[tipo]}</td></tr>`;
      }
      html += `
          </tbody>
        </table>
      </div>`;

      html += `
      <div class="estadistica-box">
        <h4>Pesos libres por tipo</h4>
        <table class="table table-bordered">
          <thead>
            <tr><th>Nombre</th><th>Cantidad</th></tr>
          </thead>
          <tbody>`;

      let total_pesos_libres = 0;
      for (const peso of data.pesos_libres) {
        html += `<tr><td>${peso.nombre}</td><td>${peso.cantidad}</td></tr>`;
        total_pesos_libres += peso.cantidad;
      }

      html += `<tr class="fw-bold">
        <td>Total</td>
        <td>${total_pesos_libres}</td>
      </tr>
          </tbody>
        </table>
      </div>`;

      html += '</div>';
      document.getElementById('estadisticasContent').innerHTML = html;
    })
    .catch(err => {
      console.error('Error al cargar estadísticas:', err);
      alert('No se han podido cargar las estadísticas. Revisa la consola.');
    });
}

document.getElementById('mes').addEventListener('change', function () {
    cargarEstadisticas();
});
