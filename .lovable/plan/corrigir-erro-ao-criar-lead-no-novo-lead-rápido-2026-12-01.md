# Corrigir "Erro ao criar lead" no Novo lead rápido

## Causa
Na correção de segurança anterior, removemos a permissão de inserir leads diretamente (para forçar o formulário do site a passar pela validação). Isso também bloqueou o admin: hoje só existem regras de ler, editar e excluir leads para admins — nenhuma para criar. Por isso o "Salvar" do Novo lead rápido falha.

## Correção
- Adicionar uma regra no banco permitindo que **apenas usuários admin logados** criem leads (visitantes continuam bloqueados; o formulário do site segue pela função com validação).
- Os gatilhos atuais (pontuação e limpeza de campos) continuam funcionando normalmente.

## Verificação
- Criar um lead rápido de teste pelo diálogo e confirmar que aparece na lista e no CRM; depois apagar o teste.

## Detalhes técnicos
```sql
CREATE POLICY "Admins can insert leads" ON public.leads
FOR INSERT TO authenticated
WITH CHECK (public.has_role(auth.uid(), 'admin'::app_role));
```
