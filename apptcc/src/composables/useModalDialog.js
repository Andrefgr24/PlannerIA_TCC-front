import { ref } from 'vue'

const dialogState = ref({
  isOpen: false,
  title: '',
  message: '',
  type: 'info', // 'success' | 'danger' | 'warning' | 'info'
  confirmText: 'Entendido',
  cancelText: null,
  resolve: null
})

export function useModalDialog() {
  function showModal({
    title = '',
    message = '',
    type = 'info',
    confirmText = 'Entendido',
    cancelText = null
  }) {
    return new Promise((resolve) => {
      dialogState.value = {
        isOpen: true,
        title,
        message,
        type,
        confirmText,
        cancelText,
        resolve
      }
    })
  }

  function handleConfirm() {
    if (dialogState.value.resolve) {
      dialogState.value.resolve(true)
    }
    dialogState.value.isOpen = false
  }

  function handleCancel() {
    if (dialogState.value.resolve) {
      dialogState.value.resolve(false)
    }
    dialogState.value.isOpen = false
  }

  // Atalhos com realces semânticos da plataforma
  function alertSuccess({ title = 'Sucesso!', message = '', buttonText = 'Concluir' }) {
    return showModal({
      title,
      message,
      type: 'success',
      confirmText: buttonText
    })
  }

  function alertDanger({ title = 'Atenção!', message = '', buttonText = 'Entendido' }) {
    return showModal({
      title,
      message,
      type: 'danger',
      confirmText: buttonText
    })
  }

  function alertWarning({ title = 'Aviso', message = '', buttonText = 'Entendido' }) {
    return showModal({
      title,
      message,
      type: 'warning',
      confirmText: buttonText
    })
  }

  function alertInfo({ title = 'Informação', message = '', buttonText = 'Entendido' }) {
    return showModal({
      title,
      message,
      type: 'info',
      confirmText: buttonText
    })
  }

  // Diálogo de confirmação para exclusões (Realces Vermelhos)
  function confirmDanger({
    title = 'Confirmar Exclusão',
    message = 'Tem certeza que deseja prosseguir com esta exclusão? Esta ação não poderá ser desfeita.',
    confirmText = 'Sim, Excluir',
    cancelText = 'Cancelar'
  }) {
    return showModal({
      title,
      message,
      type: 'danger',
      confirmText,
      cancelText
    })
  }

  // Diálogo de confirmação para criações/salvamentos (Realces Verdes)
  function confirmSuccess({
    title = 'Confirmar Cadastro',
    message = 'Deseja salvar e aplicar as alterações?',
    confirmText = 'Sim, Salvar',
    cancelText = 'Voltar'
  }) {
    return showModal({
      title,
      message,
      type: 'success',
      confirmText,
      cancelText
    })
  }

  return {
    dialogState,
    showModal,
    handleConfirm,
    handleCancel,
    alertSuccess,
    alertDanger,
    alertWarning,
    alertInfo,
    confirmDanger,
    confirmSuccess
  }
}
