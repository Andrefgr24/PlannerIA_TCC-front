import { ref, computed } from 'vue'
import { initialStudents } from '../data/mockData'

const STORAGE_KEY = 'bussola_students_list'

function loadStoredStudents() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (raw) {
      const parsed = JSON.parse(raw)
      if (Array.isArray(parsed) && parsed.length > 0) {
        return parsed
      }
    }
  } catch (e) {
    console.error('Erro ao ler estudantes do localStorage:', e)
  }
  return JSON.parse(JSON.stringify(initialStudents))
}

const students = ref(loadStoredStudents())

function saveToStorage() {
  try {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(students.value))
  } catch (e) {
    console.error('Erro ao salvar estudantes no localStorage:', e)
  }
}

export function useStudents() {
  const allStudents = computed(() => students.value)
  const peiStudents = computed(() => students.value.filter(s => s.hasSpecialNeeds))
  const regularStudents = computed(() => students.value.filter(s => !s.hasSpecialNeeds))

  function getStudentById(id) {
    return students.value.find(s => s.id === id) || null
  }

  function addStudent(studentData) {
    const newStudent = {
      id: studentData.id || `alu-${Date.now()}`,
      ...studentData
    }
    students.value.unshift(newStudent)
    saveToStorage()
    return newStudent
  }

  function updateStudent(studentData) {
    const idx = students.value.findIndex(s => s.id === studentData.id)
    if (idx !== -1) {
      students.value[idx] = { ...students.value[idx], ...studentData }
      saveToStorage()
      return students.value[idx]
    }
    return null
  }

  function deleteStudent(id) {
    const idx = students.value.findIndex(s => s.id === id)
    if (idx !== -1) {
      students.value.splice(idx, 1)
      saveToStorage()
    }
  }

  function resetStudents() {
    students.value = JSON.parse(JSON.stringify(initialStudents))
    saveToStorage()
  }

  return {
    students: allStudents,
    peiStudents,
    regularStudents,
    getStudentById,
    addStudent,
    updateStudent,
    deleteStudent,
    resetStudents
  }
}
