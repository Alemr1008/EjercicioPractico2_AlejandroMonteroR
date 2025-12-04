/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package repository;

import domain.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface UsuarioRepository extends JpaRepository<Usuario, Long> {
    
    // 1. Buscar usuarios por rol
    List<Usuario> findByRolNombre(String rolNombre);
    
    // 2. Buscar usuarios creados en un rango de fechas
    List<Usuario> findByFechaCreacionBetween(LocalDateTime inicio, LocalDateTime fin);
    
    // 3. Buscar usuarios por coincidencia parcial en correo o nombre
    List<Usuario> findByEmailContainingOrNombreContaining(String email, String nombre);
    
    // 4. Contar usuarios activos vs inactivos
    Long countByActivoTrue();
    Long countByActivoFalse();
    
    // 5. Obtener usuarios ordenados por fecha de creación
    List<Usuario> findAllByOrderByFechaCreacionAsc();
    List<Usuario> findAllByOrderByFechaCreacionDesc();
    
    // Consulta personalizada adicional
    @Query("SELECT u FROM Usuario u WHERE u.email LIKE %:busqueda% OR u.nombre LIKE %:busqueda%")
    List<Usuario> buscarPorEmailONombre(@Param("busqueda") String busqueda);
}