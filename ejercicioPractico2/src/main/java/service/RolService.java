/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import domain.Rol;
import java.util.List;

public interface RolService {
    List<Rol> listarTodos();
    Rol buscarPorId(Long id);
    Rol guardar(Rol rol);
    void eliminar(Long id);
    Rol buscarPorNombre(String nombre);
}