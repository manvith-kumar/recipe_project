const Recipe = require('../models/recipeModel');
const User = require('../models/userModel');
const path = require('path');

// 🔥 Create recipe
exports.createRecipe = async (req, res) => {
  try {
    const { title, ingredients, steps, cookingTime, category } = req.body;

    if (!title || title.trim() === '') {
      return res.status(400).json({ error: 'Title is required.' });
    }

    // If image uploaded, store filename
    const image = req.file ? req.file.filename : null;

    // ✅ Build data object only with provided values, optional fields allowed
    const recipeData = {
      title: title,
      ingredients: ingredients || null,
      steps: steps || null,
      cookingTime: cookingTime || null,
      category: category || null,
      image: image || null,
      userId: req.user ? req.user.id : null
    };

    const recipe = await Recipe.create(recipeData);
    return res.status(201).json({ message: 'Recipe added successfully!', recipe });
  } catch (error) {
    console.error('❌ Error adding recipe:', error);
    return res.status(500).json({ error: 'Failed to add recipe.' });
  }
};

// 🔥 Get all recipes
exports.getAllRecipes = async (req, res) => {
  try {
    const recipes = await Recipe.findAll();
    res.json(recipes);
  } catch (error) {
    console.error('❌ Error fetching recipes:', error);
    res.status(500).json({ error: 'Failed to fetch recipes.' });
  }
};

// 🔥 Get single recipe
exports.getRecipeById = async (req, res) => {
  try {
    const recipe = await Recipe.findByPk(req.params.id);
    if (!recipe) return res.status(404).json({ error: 'Recipe not found.' });
    res.json(recipe);
  } catch (error) {
    res.status(500).json({ error: 'Failed to fetch recipe.' });
  }
};

// 🔥 Update recipe
exports.updateRecipe = async (req, res) => {
  try {
    const recipe = await Recipe.findByPk(req.params.id);
    if (!recipe) return res.status(404).json({ error: 'Recipe not found.' });

    const { title, ingredients, steps, cookingTime, category } = req.body;
    const image = req.file ? req.file.filename : recipe.image;

    recipe.title = title || recipe.title;
    recipe.ingredients = ingredients || recipe.ingredients;
    recipe.steps = steps || recipe.steps;
    recipe.cookingTime = cookingTime || recipe.cookingTime;
    recipe.category = category || recipe.category;
    recipe.image = image;

    await recipe.save();
    res.json({ message: 'Recipe updated.', recipe });
  } catch (error) {
    console.error('❌ Error updating recipe:', error);
    res.status(500).json({ error: 'Failed to update recipe.' });
  }
};

// 🔥 Delete recipe
exports.deleteRecipe = async (req, res) => {
  try {
    const recipe = await Recipe.findByPk(req.params.id);
    if (!recipe) return res.status(404).json({ error: 'Recipe not found.' });
    await recipe.destroy();
    res.json({ message: 'Recipe deleted.' });
  } catch (error) {
    console.error('❌ Error deleting recipe:', error);
    res.status(500).json({ error: 'Failed to delete recipe.' });
  }
};
