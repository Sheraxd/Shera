        document.getElementById('plasticForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Recopilar todas las respuestas
            const formData = new FormData(this);
            const respuestas = {};
            
            for (let [key, value] of formData.entries()) {
                respuestas[key] = value;
            }
            
            // Mostrar resultado
            document.getElementById('result').style.display = 'block';
            document.getElementById('result').scrollIntoView({ behavior: 'smooth' });
            
            // Aquí podrías enviar los datos a un servidor
            console.log('Respuestas enviadas:', respuestas);
            
            // Opcional: deshabilitar el formulario después del envío
            const inputs = this.querySelectorAll('input, button');
            inputs.forEach(input => input.disabled = true);
        });

        // Agregar efecto visual cuando se selecciona una opción
        document.querySelectorAll('input[type="radio"]').forEach(radio => {
            radio.addEventListener('change', function() {
                // Remover clase activa de todas las opciones de esta pregunta
                const questionOptions = this.closest('.question').querySelectorAll('.option');
                questionOptions.forEach(option => option.classList.remove('selected'));
                
                // Agregar clase activa a la opción seleccionada
                this.closest('.option').classList.add('selected');
            });
        });
    </script>

    <style>
        .option.selected {
            background: rgba(52, 152, 219, 0.2) !important;
            border-color: #3498db !important;
            transform: scale(1.02);
        }
    </style>
</body>
</html>
