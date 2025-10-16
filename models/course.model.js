import db from '../utils/db.js';

export function findAllWithCourseId() {
    return db('courses')
        .join('instructors', 'courses.instructors_id', 'instructors.instructors_id')
        .select('courses.*', 'instructors.name');
}

export function findById(id) {
    return db('courses').where('id', id).first();
}

export function create(course) {
    return db('courses').insert(course).returning('*');
}

export function findAllWithcourse() {
    return db('courses')
        .join('instructors', 'courses.instructor_id', 'instructors.instructor_id') // JOIN hai bảng tại đây
        .select(
            'courses.*',
            'instructors.name as instructors_name' // Lấy cột 'name' từ bảng cuisines và đổi tên thành 'cuisine_name'
        )
        .orderBy('course_id');
}

export default {
    findAllWithCourseId,
    findById,
    create,
    findAllWithcourse
}