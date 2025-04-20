/**
 * Task Service — Unit Tests
 */
process.env.DB_PATH = ':memory:';

const { migrate } = require('../src/db/migrate');
const { getDb } = require('../src/db/connection');
const TaskService = require('../src/services/task.service');
const TaskModel = require('../src/models/task.model');

beforeAll(() => {
  migrate();
});

afterEach(() => {
  getDb().exec('DELETE FROM task_tags; DELETE FROM tasks;');
});

describe('TaskService.createTask()', () => {
  it('should create and return task', () => {
    const task = TaskService.createTask({ title: 'Service тест' });
    expect(task.title).toBe('Service тест');
    expect(task.id).toBeDefined();
  });
});

describe('TaskService.getTaskById()', () => {
  it('should return existing task', () => {
    const created = TaskService.createTask({ title: 'Хайх' });
    const found = TaskService.getTaskById(created.id);
    expect(found.id).toBe(created.id);
  });

  it('should throw 404 error for missing task', () => {
    expect(() => TaskService.getTaskById(99999)).toThrow();
    try {
      TaskService.getTaskById(99999);
    } catch (err) {
      expect(err.statusCode).toBe(404);
    }
  });
});

describe('TaskService.getTasks()', () => {
  beforeEach(() => {
    TaskService.createTask({ title: 'А', status: 'pending' });
    TaskService.createTask({ title: 'Б', status: 'done' });
  });

  it('should return tasks with pagination', () => {
    const result = TaskService.getTasks();
    expect(result.tasks).toBeDefined();
    expect(result.pagination).toBeDefined();
    expect(result.pagination.total).toBeGreaterThanOrEqual(2);
  });

  it('should filter tasks by status', () => {
    const result = TaskService.getTasks({ status: 'done' });
    expect(result.tasks.every(t => t.status === 'done')).toBe(true);
  });
});

describe('TaskService.updateTask()', () => {
  it('should update existing task', () => {
    const task = TaskService.createTask({ title: 'Эх', priority: 'low' });
    const updated = TaskService.updateTask(task.id, { priority: 'high' });
    expect(updated.priority).toBe('high');
  });

  it('should throw 404 for non-existent task', () => {
    expect(() => TaskService.updateTask(99999, { status: 'done' })).toThrow();
  });
});

describe('TaskService.deleteTask()', () => {
  it('should delete existing task', () => {
    const task = TaskService.createTask({ title: 'Устгах' });
    expect(() => TaskService.deleteTask(task.id)).not.toThrow();
    expect(() => TaskService.getTaskById(task.id)).toThrow();
  });
});

describe('TaskService.getOverdueTasks()', () => {
  it('should return tasks past due date with non-done status', () => {
    TaskService.createTask({ title: 'Хоцорсон', due_date: '2020-01-01', status: 'pending' });
    TaskService.createTask({ title: 'Дууссан', due_date: '2020-01-01', status: 'done' });
    TaskService.createTask({ title: 'Ирээдүй', due_date: '2099-01-01', status: 'pending' });

    const overdue = TaskService.getOverdueTasks();
    expect(overdue.some(t => t.title === 'Хоцорсон')).toBe(true);
    expect(overdue.some(t => t.title === 'Дууссан')).toBe(false);
    expect(overdue.some(t => t.title === 'Ирээдүй')).toBe(false);
  });
});
