package com.biblioteca.usuario.open.service;

import com.biblioteca.usuario.internal.entity.Usuario;
import com.biblioteca.usuario.internal.mapper.UsuarioMapper;
import com.biblioteca.usuario.internal.repository.UsuarioRepository;
import com.biblioteca.usuario.open.dto.UsuarioCreateDTO;
import com.biblioteca.usuario.open.dto.UsuarioDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional
public class UsuarioService {

    public static final String USER_NOT_FOUND_MESSAGE = "Usuário não encontrado";
    private final UsuarioRepository usuarioRepository;
    private final UsuarioMapper usuarioMapper;
    private final PasswordEncoder passwordEncoder;

    public UsuarioDTO criarUsuario(UsuarioCreateDTO dto) {
        // Regra de negócio: verificar se email já existe
        if (usuarioRepository.findByEmail(dto.email()).isPresent()) {
            throw new IllegalArgumentException("Email já cadastrado no sistema");
        }

        // Regra de negócio: encriptar senha
        String senhaEncriptada = passwordEncoder.encode(dto.senha());

        Usuario usuario = usuarioMapper.toEntity(dto, senhaEncriptada);
        Usuario salvo = usuarioRepository.save(usuario);

        return usuarioMapper.toDTO(salvo);
    }

    @Transactional(readOnly = true)
    public List<UsuarioDTO> listarTodos() {
        List<UsuarioDTO> list = new ArrayList<>();
        for (Usuario usuario : usuarioRepository.findAll()) {
            UsuarioDTO dto = usuarioMapper.toDTO(usuario);
            list.add(dto);
        }
        return list;
    }

    @Transactional(readOnly = true)
    public List<UsuarioDTO> listarAtivos() {
        List<UsuarioDTO> list = new ArrayList<>();
        for (Usuario usuario : usuarioRepository.findByAtivoTrue()) {
            UsuarioDTO dto = usuarioMapper.toDTO(usuario);
            list.add(dto);
        }
        return list;
    }

    @Transactional(readOnly = true)
    public UsuarioDTO buscarPorId(Long id) {
        Usuario usuario = usuarioRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException(USER_NOT_FOUND_MESSAGE));
        return usuarioMapper.toDTO(usuario);
    }

    @Transactional(readOnly = true)
    public UsuarioDTO buscarPorEmail(String email) {
        Usuario usuario = usuarioRepository.findByEmail(email)
                .orElseThrow(() -> new IllegalArgumentException(USER_NOT_FOUND_MESSAGE));
        return usuarioMapper.toDTO(usuario);
    }

    public void inativarUsuario(Long id) {
        Usuario usuario = usuarioRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException(USER_NOT_FOUND_MESSAGE));

        // Regra de negócio: não permitir inativar administradores
        if (usuario.getTipoUsuario() == Usuario.TipoUsuario.ADMIN) {
            throw new IllegalStateException("Não é possível inativar um administrador");
        }

        usuario.setAtivo(false);
        usuarioRepository.save(usuario);
    }

    @Transactional(readOnly = true)
    public List<Object[]> obterUsuariosComMaisEmprestimos(LocalDate dataInicio, LocalDate dataFim) {
        return usuarioRepository.findUsuariosComMaisEmprestimos(dataInicio, dataFim);
    }
}
