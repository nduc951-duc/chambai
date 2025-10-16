import db from '../utils/db.js';

export function findAll(){
    return db('instructors')
    .orderBy('instructor_id');
}
