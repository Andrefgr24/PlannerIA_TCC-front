import { ref, computed } from 'vue'
import { gedLibraryResources } from '../data/mockData'

const STORAGE_KEY = 'bussola_ged_documents'

function loadStoredDocuments() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (raw) {
      const parsed = JSON.parse(raw)
      if (Array.isArray(parsed) && parsed.length > 0) {
        return parsed
      }
    }
  } catch (e) {
    console.error('Erro ao ler documentos GED do localStorage:', e)
  }
  return JSON.parse(JSON.stringify(gedLibraryResources))
}

const documents = ref(loadStoredDocuments())

function saveToStorage() {
  try {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(documents.value))
  } catch (e) {
    console.error('Erro ao salvar documentos GED no localStorage:', e)
  }
}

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

  function getDocumentsByStudent(studentId) {
    if (!studentId) return []
    return documents.value.filter(d => d.studentId === studentId)
  }

  function addDocument(data) {
    const today = new Date()
    const formattedDate = today.toISOString().split('T')[0]

    const newDoc = {
      id: `ged-${Date.now()}`,
      title: data.title?.trim() || 'Documento Sem Título',
      category: data.category || 'PEI & Laudos',
      format: data.format || 'PDF Acessível',
      tag: data.tag?.trim() || (data.studentProfile ? data.studentProfile : 'DUA & Acessibilidade'),
      studentId: data.studentId || null,
      studentName: data.studentName || null,
      studentClass: data.studentClass || null,
      studentInitials: data.studentInitials || null,
      studentProfile: data.studentProfile || null,
      fileName: data.fileName || `${data.title?.toLowerCase().replace(/\s+/g, '-') || 'doc'}.pdf`,
      fileSize: data.fileSize || '1.5 MB',
      downloads: 0,
      createdAt: formattedDate,
      guidelines: data.guidelines?.trim() || 'Documento estruturado e catalogado na Central GED vinculado ao acompanhamento inclusivo.'
    }

    documents.value.unshift(newDoc)
    saveToStorage()
    return newDoc
  }

  function removeDocument(id) {
    const idx = documents.value.findIndex(d => d.id === id)
    if (idx !== -1) {
      const removed = documents.value.splice(idx, 1)[0]
      saveToStorage()
      return removed
    }
    return null
  }

  function incrementDownloads(id) {
    const doc = documents.value.find(d => d.id === id)
    if (doc) {
      doc.downloads = (doc.downloads || 0) + 1
      saveToStorage()
    }
  }

  function resetToDefaults() {
    documents.value = JSON.parse(JSON.stringify(gedLibraryResources))
    saveToStorage()
  }

  return {
    documents: allDocuments,
    studentDocuments,
    generalDocuments,
    uniqueStudentsWithDocsCount,
    getDocumentsByStudent,
    addDocument,
    removeDocument,
    incrementDownloads,
    resetToDefaults
  }
}
