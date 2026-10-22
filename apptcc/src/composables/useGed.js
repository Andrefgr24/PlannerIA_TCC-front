import { ref, computed } from 'vue'
import { gedApi } from '../services/api'

const documents = ref([])
const isLoading = ref(false)
const error = ref(null)
let hasInitialFetch = false

export function useGed() {
  const allDocuments = computed(() => documents.value)

  // Documentos vinculados a estudantes
  const studentDocuments = computed(() => documents.value.filter(d => Boolean(d.studentId)))

  // Documentos gerais / sem vínculo específico
  const generalDocuments = computed(() => documents.value.filter(d => !d.studentId))

  // Contagem de estudantes distintos com pelo menos um documento
  const uniqueStudentsWithDocsCount = computed(() => {
    const ids = new Set(
      documents.value
        .filter(d => Boolean(d.studentId))
        .map(d => d.studentId)
    )
    return ids.size
  })

  async function fetchDocuments(params = {}) {
    isLoading.value = true
    error.value = null
    try {
      const data = await gedApi.list(params)
      documents.value = Array.isArray(data) ? data : []
      hasInitialFetch = true
      return documents.value
    } catch (err) {
      error.value = err.message || 'Erro ao carregar documentos do GED'
      console.error('Erro em fetchDocuments:', err)
      return []
    } finally {
      isLoading.value = false
    }
  }

  // Se ainda não buscou e não está carregando, inicia a busca
  if (!hasInitialFetch && !isLoading.value) {
    fetchDocuments()
  }

  function getDocumentsByStudent(studentId) {
    if (!studentId) return []
    return documents.value.filter(d => d.studentId === studentId)
  }

  async function addDocument(data, file) {
    isLoading.value = true
    error.value = null
    try {
      const newDoc = await gedApi.upload(data, file)
      documents.value.unshift(newDoc)
      return newDoc
    } catch (err) {
      error.value = err.message || 'Erro ao enviar documento para o GED'
      throw err
    } finally {
      isLoading.value = false
    }
  }

  async function removeDocument(id) {
    try {
      await gedApi.delete(id)
      const idx = documents.value.findIndex(d => d.id === id || d.numericId === Number(id))
      if (idx !== -1) {
        return documents.value.splice(idx, 1)[0]
      }
      return null
    } catch (err) {
      console.error('Erro ao remover documento do GED:', err)
      throw err
    }
  }

  async function incrementDownloads(id) {
    try {
      await gedApi.download(id)
      const doc = documents.value.find(d => d.id === id || d.numericId === Number(id))
      if (doc) {
        doc.downloads = (doc.downloads || 0) + 1
      }
    } catch (err) {
      console.error('Erro ao registrar download no GED:', err)
    }
  }

  return {
    documents: allDocuments,
    studentDocuments,
    generalDocuments,
    uniqueStudentsWithDocsCount,
    isLoading,
    error,
    fetchDocuments,
    getDocumentsByStudent,
    addDocument,
    removeDocument,
    incrementDownloads
  }
}
