/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import domain.Usuario;
import repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
@Transactional
public class UsuarioServiceImpl implements UsuarioService {

    @Autowired
    private UsuarioRepository usuarioRepository;

    @Override
    public List<Usuario> listarTodos() {
        return usuarioRepository.findAll();
    }

    @Override
    public Usuario buscarPorId(Long id) {
        return usuarioRepository.findById(id).orElse(null);
    }

    @Override
    public Usuario guardar(Usuario usuario) {
        if (usuario.getFechaCreacion() == null) {
            usuario.setFechaCreacion(LocalDateTime.now());
        }
        return usuarioRepository.save(usuario);
    }

    @Override
    public void eliminar(Long id) {
        usuarioRepository.deleteById(id);
    }

    @Override
    public List<Usuario> buscarPorRol(String rolNombre) {
        return usuarioRepository.findByRolNombre(rolNombre);
    }

    @Override
    public List<Usuario> buscarPorRangoFechas(LocalDateTime inicio, LocalDateTime fin) {
        return usuarioRepository.findByFechaCreacionBetween(inicio, fin);
    }

    @Override
    public List<Usuario> buscarPorEmailONombre(String texto) {
        return usuarioRepository.buscarPorEmailONombre(texto);
    }

    @Override
    public Long contarUsuariosActivos() {
        return usuarioRepository.countByActivoTrue();
    }

    @Override
    public Long contarUsuariosInactivos() {
        return usuarioRepository.countByActivoFalse();
    }

    @Override
    public List<Usuario> listarOrdenadosPorFechaCreacion(boolean ascendente) {
        return ascendente ? 
            usuarioRepository.findAllByOrderByFechaCreacionAsc() : 
            usuarioRepository.findAllByOrderByFechaCreacionDesc();
    }
}
