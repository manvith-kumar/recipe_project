const { DataTypes } = require('sequelize');
const sequelize = require('../config/db');
const User = require('./userModel');

const Recipe = sequelize.define('Recipe', {
  id: { 
    type: DataTypes.INTEGER, 
    primaryKey: true, 
    autoIncrement: true 
  },
  title: { 
    type: DataTypes.STRING,
    allowNull: false  // Title should NOT be optional, but you can set to true if you want
  },
  ingredients: { 
    type: DataTypes.TEXT,
    allowNull: true   // Allow empty
  },
  steps: { 
    type: DataTypes.TEXT,
    allowNull: true   // Allow empty
  },
  cookingTime: { 
    type: DataTypes.INTEGER,
    allowNull: true   // Allow empty
  },
  category: { 
    type: DataTypes.STRING,
    allowNull: true   // Allow empty
  },
  image: { 
    type: DataTypes.STRING,
    allowNull: true   // Allow empty
  },
  userId: {
    type: DataTypes.INTEGER,
    allowNull: true,
    references: {
      model: User,
      key: 'id'
    }
  }
}, {
  tableName: 'Recipes',
  timestamps: true,
  createdAt: 'createdAt',
  updatedAt: false
});

Recipe.belongsTo(User, { foreignKey: 'userId' });

module.exports = Recipe;
