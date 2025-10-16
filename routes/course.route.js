import express from 'express';
import * as courseModel from '../models/course.model.js';
import * as instructorModel from '../models/instructors.model.js'

const router = express.Router();

// Lấy tất cả chuyên mục
router.get('/', async (req, res) => {

        const list = await courseModel.findAllWithcourse();
        res.render('vwCourses/list', {
            courses: list
        });

});

// router.get('/detail', async function (req, res) {
//     const id = req.query.id;
//     const recipe = await recipeModel.findById(id);
//     if (!recipe) {
//       return res.redirect('/recipes');
//     }
//     res.render('vwRecipes/detail', {
//       recipe: recipe
//     });
//   });

  router.get('/create', async function (req, res) {
    const instructors = await instructorModel.findAll();
    res.render('vwCourses/create-course', {
        instructors:instructors
    });
  });

  function get_raw_value(value){
    return value.replace(/,/g, '');
}

  router.post('/create', async function (req, res) {
    const course =
    {
      title: req.body.title,
      description: req.body.description,
      image_url: req.body.image_url,
      instructor_id: req.body.instructor_id,
      rating: req.body.rating,
      total_reviews: req.body.total_reviews,
      total_hours: req.body.total_hours,
      total_lectures: req.body.total_lectures,
      level: req.body.level,
      current_price: get_raw_value(req.body.current_price),
      original_price: get_raw_value(req.body.original_price),
      is_bestseller: req.body.is_bestseller,
    }
    await courseModel.create(course);
    res.redirect('/courses');
  });

export default router;
