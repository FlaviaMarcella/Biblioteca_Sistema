package com.biblioteca.emprestimo.internal.mapper;

import com.biblioteca.emprestimo.internal.entity.Emprestimo;
import com.biblioteca.emprestimo.open.dto.EmprestimoDTO;
import org.springframework.stereotype.Component;

@Component
public class EmprestimoMapper {

    public EmprestimoDTO toDTO(Emprestimo emprestimo) {
        if (emprestimo == null) {
            return null;
        }

        return new EmprestimoDTO(
                emprestimo.getIdEmprestimo(),
                emprestimo.getUsuario().getIdUsuario(),
                emprestimo.getUsuario().getNome(),
                emprestimo.getLivro().getIdLivro(),
                emprestimo.getLivro().getTitulo(),
                emprestimo.getDataEmprestimo(),
                emprestimo.getDataDevolucaoPrevista(),
                emprestimo.getDataDevolucaoReal(),
                emprestimo.getStatus()
        );
    }
}
