/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import domain.Usuario;
import java.time.LocalDateTime;
import java.util.List;

public interface UsuarioService {
    List<Usuario> listarTodos();
    Usuario buscarPorId(Long id);
    Usuario guardar(Usuario usuario);
    void eliminar(Long id);
    
    // Consultas avanzadas
    List<Usuario> buscarPorRol(String rolNombre);
    List<Usuario> buscarPorRangoFechas(LocalDateTime inicio, LocalDateTime fin);
    List<Usuario> buscarPorEmailONombre(String texto);
    Long contarUsuariosActivos();
    Long contarUsuariosInactivos();
    List<Usuario> listarOrdenadosPorFechaCreacion(boolean ascendente);
}
