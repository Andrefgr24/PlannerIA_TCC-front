import { ref, computed } from 'vue'
import { estudantesApi } from '../services/api'

const students = ref([])
const isLoading = ref(false)
const error = ref(null)
let hasInitialFetch = false

export function useStudents() {
  const allStudents = computed(() => students.value)
  const peiStudents = computed(() => students.value.filter(s => s.hasSpecialNeeds))
  const regularStudents = computed(() => students.value.filter(s => !s.hasSpecialNeeds))

  async function fetchStudents(filters = {}) {
    isLoading.value = true
    error.value = null
    try {
      const data = await estudantesApi.list(filters)
      students.value = Array.isArray(data) ? data : []
      hasInitialFetch = true
      return students.value
    } catch (err) {
      error.value = err.message || 'Erro ao carregar estudantes'
      console.error('Erro em fetchStudents:', err)
      return []
    } finally {
      isLoading.value = false
    }
  }

  // Se ainda não buscou e não está carregando, inicia a busca
  if (!hasInitialFetch && !isLoading.value) {
    fetchStudents()
  }

  function getStudentById(id) {
    if (!id) return null
    return students.value.find(s => s.id === id || s.numericId === Number(id)) || null
  }

  async function addStudent(studentData) {
    isLoading.value = true
    error.value = null
    try {
      const newStudent = await estudantesApi.create(studentData)
      students.value.unshift(newStudent)
      return newStudent
    } catch (err) {
      error.value = err.message || 'Erro ao cadastrar estudante'
      throw err
    } finally {
      isLoading.value = false
    }
  }

  async function updateStudent(id, studentData) {
    isLoading.value = true
    error.value = null
    try {
      const updated = await estudantesApi.update(id, studentData)
      const idx = students.value.findIndex(s => s.id === id || s.numericId === Number(id))
      if (idx !== -1) {
        students.value[idx] = updated
      } else {
        await fetchStudents()
      }
      return updated
    } catch (err) {
      error.value = err.message || 'Erro ao atualizar estudante'
      throw err
    } finally {
      isLoading.value = false
    }
  }

  async function deleteStudent(id) {
    isLoading.value = true
    error.value = null
    try {
      await estudantesApi.delete(id)
      const idx = students.value.findIndex(s => s.id === id || s.numericId === Number(id))
      if (idx !== -1) {
        students.value.splice(idx, 1)
      }
      return true
    } catch (err) {
      error.value = err.message || 'Erro ao excluir estudante'
      throw err
    } finally {
      isLoading.value = false
    }
  }

  return {
    students: allStudents,
    peiStudents,
    regularStudents,
    isLoading,
    error,
    fetchStudents,
    getStudentById,
    addStudent,
    updateStudent,
    deleteStudent
  }
}
