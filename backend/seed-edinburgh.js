// Edinburgh restaurant & menu seed data for ShortList
// Run with: node backend/seed-edinburgh.js
// Requires: DATABASE_URL in backend/.env.oracle pointing to Postgres

const fs = require('fs');
const path = require('path');
require('dotenv').config({ path: path.join(__dirname, 'backend', '.env.oracle') });

const { Pool } = require('pg');

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: process.env.DATABASE_URL?.includes('sslmode=require')
    ? { rejectUnauthorized: false }
    : false,
});

const edinburghRestaurants = [
  {
    name: 'The Kitchin',
    location: 'Leith, Edinburgh',
    menus: [
      {
        name: 'Seasonal Tasting Menu',
        items: [
          { name: 'Roasted langoustine', description: 'Citrus, fennel, dill', price: 22.00, category: 'Starters', allergens: ['shellfish'] },
          { name: 'Isle of Mull scallops', description: 'Cauliflower, capers, brown butter', price: 24.00, category: 'Starters', allergens: ['shellfish', 'dairy'] },
          { name: 'Charcoal grilled lamb', description: 'Aubergine, rosemary, mint', price: 38.00, category: 'Mains', allergens: [] },
          { name: 'Aged beef fillet', description: 'Bone marrow, shallots, red wine', price: 42.00, category: 'Mains', allergens: [] },
          { name: 'Sticky toffee pudding', description: 'Vanilla ice cream, toffee sauce', price: 12.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
      {
        name: 'Vegetarian Tasting',
        items: [
          { name: 'Jerusalem artichoke velouté', description: 'Truffle, chive oil', price: 16.00, category: 'Starters', allergens: [] },
          { name: 'Roasted cauliflower', description: 'Romesco, pine nuts, parsley', price: 18.00, category: 'Starters', allergens: ['nuts'] },
          { name: 'Wild mushroom risotto', description: 'Arborio, porcini, parmesan, truffle', price: 28.00, category: 'Mains', allergens: ['dairy'] },
          { name: 'Chocolate fondant', description: 'Raspberry sorbet', price: 11.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Restaurant Martin Wishart',
    location: 'Leith, Edinburgh',
    menus: [
      {
        name: 'Classic French Menu',
        items: [
          { name: 'Foie gras terrine', description: 'Brioche, fig chutney', price: 26.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Lobster ravioli', description: 'Bisque sauce, chervil', price: 28.00, category: 'Starters', allergens: ['shellfish', 'gluten', 'dairy', 'eggs'] },
          { name: 'Rack of lamb', description: 'Olive tapenade, rosemary jus', price: 40.00, category: 'Mains', allergens: [] },
          { name: 'Turbot', description: 'Sauce vierge, samphire', price: 36.00, category: 'Mains', allergens: ['fish'] },
          { name: 'Soufflé Grand Marnier', description: 'Orange segments', price: 14.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Timberyard',
    location: 'Lady Lawson Street, Edinburgh',
    menus: [
      {
        name: 'Modern Scottish',
        items: [
          { name: 'Hand-dived scallops', description: 'Pea purée, pancetta, mint', price: 19.00, category: 'Starters', allergens: ['shellfish', 'dairy'] },
          { name: 'Venison tartare', description: 'Beetroot, horseradish, quail egg', price: 18.00, category: 'Starters', allergens: ['eggs'] },
          { name: 'Roasted halibut', description: 'Samphire, mussels, butter sauce', price: 32.00, category: 'Mains', allergens: ['fish', 'shellfish', 'dairy'] },
          { name: 'Aged sirloin', description: 'Triple-cooked chips, bone marrow', price: 36.00, category: 'Mains', allergens: [] },
          { name: 'Cheese selection', description: 'Scottish artisan cheeses, oatcakes', price: 14.00, category: 'Desserts', allergens: ['gluten', 'dairy'] },
        ],
      },
    ],
  },
  {
    name: 'The Witchery by the Castle',
    location: 'Castlehill, Edinburgh',
    menus: [
      {
        name: 'À la carte',
        items: [
          { name: 'Cullen skink', description: 'Smoked haddock, potato, leek', price: 12.00, category: 'Starters', allergens: ['fish', 'dairy'] },
          { name: 'Haggis, neeps & tatties', description: 'Whisky cream sauce', price: 16.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Roast breast of chicken', description: 'Haggis stuffing, whisky sauce', price: 24.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Pan-fried sea bass', description: 'Lemon butter, crushed potatoes', price: 28.00, category: 'Mains', allergens: ['fish', 'dairy'] },
          { name: 'Cranachan', description: 'Raspberries, oats, whisky cream', price: 9.00, category: 'Desserts', allergens: ['gluten', 'dairy'] },
        ],
      },
    ],
  },
  {
    name: 'Ondine',
    location: 'Royal Mile, Edinburgh',
    menus: [
      {
        name: 'Seafood Platters',
        items: [
          { name: 'Oysters (6)', description: 'Shallot vinegar, lemon', price: 24.00, category: 'Raw Bar', allergens: ['shellfish'] },
          { name: 'Shellfish platter', description: 'Crab, langoustine, mussels, oysters', price: 45.00, category: 'Raw Bar', allergens: ['shellfish'] },
          { name: 'Grilled lobster', description: 'Garlic butter, fries', price: 55.00, category: 'Mains', allergens: ['shellfish', 'dairy'] },
          { name: 'Fish & chips', description: 'Haddock, tartare, mushy peas', price: 18.00, category: 'Mains', allergens: ['fish', 'gluten', 'eggs'] },
          { name: 'Lemon posset', description: 'Shortbread', price: 8.00, category: 'Desserts', allergens: ['gluten', 'dairy'] },
        ],
      },
    ],
  },
  {
    name: 'The Outsider',
    location: 'George IV Bridge, Edinburgh',
    menus: [
      {
        name: 'Brasserie Menu',
        items: [
          { name: 'French onion soup', description: 'Gruyère crouton', price: 8.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Steak frites', description: 'Ribeye, béarnaise, fries', price: 28.00, category: 'Mains', allergens: ['dairy'] },
          { name: 'Moules marinière', description: 'White wine, garlic, cream', price: 19.00, category: 'Mains', allergens: ['shellfish', 'dairy'] },
          { name: 'Duck confit', description: 'Dauphinoise, red cabbage', price: 24.00, category: 'Mains', allergens: ['dairy'] },
          { name: 'Crème brûlée', description: 'Vanilla', price: 7.00, category: 'Desserts', allergens: ['dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Angels with Bagpipes',
    location: 'Royal Mile, Edinburgh',
    menus: [
      {
        name: 'Scottish Seasonal',
        items: [
          { name: 'Cullen skink', description: 'Traditional smoked haddock chowder', price: 10.00, category: 'Starters', allergens: ['fish', 'dairy'] },
          { name: 'Haggis bonbons', description: 'Whisky mustard', price: 9.00, category: 'Starters', allergens: ['gluten', 'dairy', 'mustard'] },
          { name: 'Venison steak', description: 'Juniper jus, root vegetables', price: 29.00, category: 'Mains', allergens: [] },
          { name: 'Pan-fried salmon', description: 'Dill cream, samphire', price: 22.00, category: 'Mains', allergens: ['fish', 'dairy'] },
          { name: 'Tipsy laird', description: 'Sherry trifle', price: 7.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Tower Restaurant',
    location: 'National Museum of Scotland, Edinburgh',
    menus: [
      {
        name: 'Modern Scottish',
        items: [
          { name: 'Scallops', description: 'Black pudding, apple, hazelnut', price: 17.00, category: 'Starters', allergens: ['shellfish', 'gluten', 'nuts'] },
          { name: 'Partridge', description: 'Game chips, bread sauce', price: 16.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Roast lamb rump', description: 'Minted pea purée, rosemary jus', price: 30.00, category: 'Mains', allergens: [] },
          { name: 'Halibut', description: 'Clams, chorizo, samphire', price: 28.00, category: 'Mains', allergens: ['fish', 'shellfish'] },
          { name: 'Cranachan cheesecake', description: 'Raspberry, oats, whisky', price: 8.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Wedgwood the Restaurant',
    location: 'Canongate, Edinburgh',
    menus: [
      {
        name: 'Tasting Menu',
        items: [
          { name: 'Amuse-bouche', description: 'Daily changing', price: 0.00, category: 'Amuse', allergens: [] },
          { name: 'Langoustine', description: 'Cucumber, dill, brown crab', price: 22.00, category: 'Starters', allergens: ['shellfish', 'dairy'] },
          { name: 'Pigeon', description: 'Beetroot, blackberry, jus', price: 24.00, category: 'Starters', allergens: [] },
          { name: 'Turbot', description: 'Celeriac, mussels, beurre blanc', price: 36.00, category: 'Mains', allergens: ['fish', 'shellfish', 'dairy'] },
          { name: 'Wagyu beef', description: 'Truffle, bone marrow', price: 48.00, category: 'Mains', allergens: [] },
          { name: 'Pre-dessert', description: 'Palate cleanser', price: 0.00, category: 'Desserts', allergens: [] },
          { name: 'Dark chocolate', description: 'Salted caramel, hazelnut', price: 12.00, category: 'Desserts', allergens: ['dairy', 'nuts'] },
        ],
      },
    ],
  },
  {
    name: 'Aizle',
    location: 'St. Leonard\'s Lane, Edinburgh',
    menus: [
      {
        name: 'Seasonal Tasting',
        items: [
          { name: 'Celeriac', description: 'Apple, hazelnut, truffle', price: 16.00, category: 'Starters', allergens: ['nuts'] },
          { name: 'Mackerel', description: 'Rhubarb, cucumber, dill', price: 15.00, category: 'Starters', allergens: ['fish'] },
          { name: 'Lamb', description: 'Aubergine, rosemary, mint', price: 32.00, category: 'Mains', allergens: [] },
          { name: 'Cod', description: 'Clams, samphire, butter sauce', price: 28.00, category: 'Mains', allergens: ['fish', 'shellfish', 'dairy'] },
          { name: 'Rhubarb', description: 'Ginger, white chocolate', price: 10.00, category: 'Desserts', allergens: ['dairy'] },
        ],
      },
    ],
  },
  {
    name: 'Number One at The Balmoral',
    location: 'Princes Street, Edinburgh',
    menus: [
      {
        name: 'Prestige Menu',
        items: [
          { name: 'Caviar', description: 'Blini, crème fraîche', price: 65.00, category: 'Starters', allergens: ['gluten', 'dairy', 'fish'] },
          { name: 'Scallops', description: 'Pea, mint, pancetta', price: 24.00, category: 'Starters', allergens: ['shellfish', 'dairy'] },
          { name: 'Lobster', description: 'Thermidor sauce', price: 42.00, category: 'Mains', allergens: ['shellfish', 'dairy', 'gluten'] },
          { name: 'Beef Wellington', description: 'Duxelles, puff pastry, red wine jus', price: 45.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Soufflé', description: 'Grand Marnier', price: 15.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Scran & Scallie',
    location: 'Stockbridge, Edinburgh',
    menus: [
      {
        name: 'Pub Classics',
        items: [
          { name: 'Scotch egg', description: 'Piccalilli', price: 7.00, category: 'Starters', allergens: ['gluten', 'eggs'] },
          { name: 'Cullen skink', description: 'Smoked haddock, potato', price: 9.00, category: 'Starters', allergens: ['fish', 'dairy'] },
          { name: 'Fish & chips', description: 'Haddock, tartare, mushy peas', price: 16.00, category: 'Mains', allergens: ['fish', 'gluten', 'eggs'] },
          { name: 'Steak & ale pie', description: 'Mash, greens', price: 17.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Sticky toffee pudding', description: 'Custard', price: 6.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Dogs',
    location: 'Hanover Street, Edinburgh',
    menus: [
      {
        name: 'Modern British',
        items: [
          { name: 'Pork belly', description: 'Apple, black pudding', price: 12.00, category: 'Starters', allergens: ['gluten'] },
          { name: 'Cod cheeks', description: 'Chorizo, white beans', price: 14.00, category: 'Starters', allergens: ['fish'] },
          { name: 'Lamb rump', description: 'Minted peas, jus', price: 26.00, category: 'Mains', allergens: [] },
          { name: 'Hake', description: 'Samphire, brown shrimp butter', price: 22.00, category: 'Mains', allergens: ['fish', 'shellfish', 'dairy'] },
          { name: 'Eton mess', description: 'Strawberries, meringue, cream', price: 7.00, category: 'Desserts', allergens: ['dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Little Chartroom',
    location: 'Leith, Edinburgh',
    menus: [
      {
        name: 'Seasonal',
        items: [
          { name: 'Crab toast', description: 'Brown crab mayo, dill', price: 13.00, category: 'Starters', allergens: ['shellfish', 'gluten', 'dairy', 'eggs'] },
          { name: 'Pork cheek', description: 'Apple, sage', price: 11.00, category: 'Starters', allergens: [] },
          { name: 'Halibut', description: 'Clams, peas, mint', price: 24.00, category: 'Mains', allergens: ['fish', 'shellfish', 'dairy'] },
          { name: 'Venison', description: 'Beetroot, juniper', price: 28.00, category: 'Mains', allergens: [] },
          { name: 'Chocolate tart', description: 'Salted caramel, crème fraîche', price: 8.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Mussel & Steak Bar',
    location: 'George Street, Edinburgh',
    menus: [
      {
        name: 'Mussels & Steak',
        items: [
          { name: 'Moules marinière', description: 'White wine, garlic, cream', price: 14.00, category: 'Mussels', allergens: ['shellfish', 'dairy'] },
          { name: 'Moules à la crème', description: 'Cream, tarragon', price: 15.00, category: 'Mussels', allergens: ['shellfish', 'dairy'] },
          { name: 'Ribeye steak', description: 'Fries, peppercorn sauce', price: 28.00, category: 'Steak', allergens: ['dairy'] },
          { name: 'Sirloin steak', description: 'Fries, béarnaise', price: 26.00, category: 'Steak', allergens: ['dairy'] },
          { name: 'Chocolate mousse', description: 'Sea salt', price: 6.00, category: 'Desserts', allergens: ['dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Grain Store',
    location: 'Victoria Street, Edinburgh',
    menus: [
      {
        name: 'Vegetarian & Vegan',
        items: [
          { name: 'Roasted cauliflower', description: 'Tahini, pomegranate', price: 11.00, category: 'Starters', allergens: ['sesame'] },
          { name: 'Halloumi fries', description: 'Harissa mayo', price: 9.00, category: 'Starters', allergens: ['dairy', 'eggs'] },
          { name: 'Mushroom wellington', description: 'Spinach, puff pastry', price: 17.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Jackfruit tacos', description: 'Slaw, avocado', price: 15.00, category: 'Mains', allergens: ['gluten'] },
          { name: 'Vegan brownie', description: 'Coconut ice cream', price: 6.00, category: 'Desserts', allergens: ['gluten', 'nuts'] },
        ],
      },
    ],
  },
  {
    name: 'Hendersons',
    location: 'Hanover Street, Edinburgh',
    menus: [
      {
        name: 'Vegan Scottish',
        items: [
          { name: 'Lentil haggis', description: 'Neeps & tatties', price: 11.00, category: 'Mains', allergens: ['gluten'] },
          { name: 'Mac & cheese', description: 'Cashew cheese, breadcrumbs', price: 13.00, category: 'Mains', allergens: ['gluten', 'nuts'] },
          { name: 'Vegan burger', description: 'Bean patty, vegan cheese', price: 14.00, category: 'Mains', allergens: ['gluten', 'soy'] },
          { name: 'Apple crumble', description: 'Vegan custard', price: 5.00, category: 'Desserts', allergens: ['gluten'] },
        ],
      },
    ],
  },
  {
    name: 'The Pompadour by Galvin',
    location: 'Waldorf Astoria, Edinburgh',
    menus: [
      {
        name: 'French Fine Dining',
        items: [
          { name: 'Snails', description: 'Garlic, parsley butter', price: 18.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Foie gras', description: 'Brioche, apple', price: 28.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Dover sole', description: 'Meunière', price: 45.00, category: 'Mains', allergens: ['fish', 'dairy', 'gluten'] },
          { name: 'Beef fillet', description: 'Rossini, truffle', price: 52.00, category: 'Mains', allergens: ['dairy', 'gluten'] },
          { name: 'Tarte Tatin', description: 'Vanilla ice cream', price: 14.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'L\'Escargot Bleu',
    location: 'Marchmont, Edinburgh',
    menus: [
      {
        name: 'French Bistro',
        items: [
          { name: 'Escargots', description: 'Garlic, parsley butter', price: 12.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Duck liver pâté', description: 'Toast, chutney', price: 11.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Confit duck leg', description: 'Potatoes, red cabbage', price: 22.00, category: 'Mains', allergens: [] },
          { name: 'Steak frites', description: 'Béarnaise', price: 24.00, category: 'Mains', allergens: ['dairy'] },
          { name: 'Crème caramel', description: 'Caramel sauce', price: 7.00, category: 'Desserts', allergens: ['dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Lookout by Gardener\'s Cottage',
    location: 'Calton Hill, Edinburgh',
    menus: [
      {
        name: 'Seasonal Scottish',
        items: [
          { name: 'Crab', description: 'Cucumber, dill, lemon', price: 16.00, category: 'Starters', allergens: ['shellfish', 'dairy'] },
          { name: 'Venison', description: 'Beetroot, chocolate', price: 17.00, category: 'Starters', allergens: [] },
          { name: 'Turbot', description: 'Clams, samphire, beurre blanc', price: 34.00, category: 'Mains', allergens: ['fish', 'shellfish', 'dairy'] },
          { name: 'Lamb', description: 'Aubergine, rosemary, mint', price: 32.00, category: 'Mains', allergens: [] },
          { name: 'Raspberry', description: 'White chocolate, pistachio', price: 10.00, category: 'Desserts', allergens: ['dairy', 'nuts'] },
        ],
      },
    ],
  },
  {
    name: 'The Gardener\'s Cottage',
    location: 'Royal Botanic Garden, Edinburgh',
    menus: [
      {
        name: 'Garden to Table',
        items: [
          { name: 'Heritage tomatoes', description: 'Basil, burrata', price: 13.00, category: 'Starters', allergens: ['dairy'] },
          { name: 'Roasted carrots', description: 'Labneh, dukkah', price: 11.00, category: 'Starters', allergens: ['dairy', 'nuts', 'sesame'] },
          { name: 'Grilled sea bream', description: 'Courgette, tomato, herb oil', price: 24.00, category: 'Mains', allergens: ['fish'] },
          { name: 'Roast chicken', description: 'Herbs, lemon, potatoes', price: 22.00, category: 'Mains', allergens: [] },
          { name: 'Strawberries', description: 'Cream, meringue', price: 8.00, category: 'Desserts', allergens: ['dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Fishers in the City',
    location: 'Broughton Street, Edinburgh',
    menus: [
      {
        name: 'Seafood Specialist',
        items: [
          { name: 'Oysters', description: 'Natural, shallot vinegar', price: 3.50, category: 'Raw', allergens: ['shellfish'] },
          { name: 'Ceviche', description: 'Lime, chilli, coriander', price: 12.00, category: 'Starters', allergens: ['fish', 'shellfish'] },
          { name: 'Grilled lobster', description: 'Garlic butter', price: 45.00, category: 'Mains', allergens: ['shellfish', 'dairy'] },
          { name: 'Fish pie', description: 'Salmon, cod, prawn, mash', price: 18.00, category: 'Mains', allergens: ['fish', 'shellfish', 'dairy', 'gluten'] },
          { name: 'Lemon tart', description: 'Crème fraîche', price: 7.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Mussel Inn',
    location: 'Rose Street, Edinburgh',
    menus: [
      {
        name: 'Mussels & More',
        items: [
          { name: 'Moules marinière', description: 'White wine, garlic, cream', price: 12.00, category: 'Mussels', allergens: ['shellfish', 'dairy'] },
          { name: 'Moules provençale', description: 'Tomato, garlic, herbs', price: 13.00, category: 'Mussels', allergens: ['shellfish'] },
          { name: 'Moules à la crème', description: 'Cream, white wine, tarragon', price: 13.00, category: 'Mussels', allergens: ['shellfish', 'dairy'] },
          { name: 'Fish & chips', description: 'Haddock, tartare, peas', price: 15.00, category: 'Mains', allergens: ['fish', 'gluten', 'eggs'] },
          { name: 'Apple crumble', description: 'Custard', price: 5.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Devil\'s Advocate',
    location: 'Advocate\'s Close, Edinburgh',
    menus: [
      {
        name: 'Whisky & Food',
        items: [
          { name: 'Haggis bonbons', description: 'Whisky mustard', price: 8.00, category: 'Starters', allergens: ['gluten', 'dairy', 'mustard'] },
          { name: 'Black pudding', description: 'Apple, poached egg', price: 9.00, category: 'Starters', allergens: ['gluten', 'eggs'] },
          { name: 'Venison burger', description: 'Juniper mayo, fries', price: 18.00, category: 'Mains', allergens: ['gluten', 'eggs', 'dairy'] },
          { name: 'Fish & chips', description: 'Haddock, tartare, mushy peas', price: 16.00, category: 'Mains', allergens: ['fish', 'gluten', 'eggs'] },
          { name: 'Whisky chocolate cake', description: 'Vanilla ice cream', price: 7.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Royal McGregor',
    location: 'Leith Walk, Edinburgh',
    menus: [
      {
        name: 'Traditional Pub',
        items: [
          { name: 'Scotch broth', description: 'Lamb, barley, vegetables', price: 6.00, category: 'Starters', allergens: ['gluten'] },
          { name: 'Steak & ale pie', description: 'Chips, peas', price: 14.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Macaroni cheese', description: 'Garlic bread', price: 11.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Fish supper', description: 'Haddock, chips, mushy peas', price: 13.00, category: 'Mains', allergens: ['fish', 'gluten', 'eggs'] },
          { name: 'Sticky toffee pudding', description: 'Custard', price: 5.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Brewhemia',
    location: 'Market Street, Edinburgh',
    menus: [
      {
        name: 'Craft Beer & Food',
        items: [
          { name: 'Beer-battered onion rings', description: 'Garlic aioli', price: 5.00, category: 'Starters', allergens: ['gluten', 'eggs'] },
          { name: 'Pulled pork sandwich', description: 'Slaw, brioche bun', price: 13.00, category: 'Mains', allergens: ['gluten', 'dairy', 'eggs'] },
          { name: 'Beer-battered fish', description: 'Chips, tartare', price: 15.00, category: 'Mains', allergens: ['fish', 'gluten', 'eggs'] },
          { name: 'Vegan burger', description: 'Vegan bun, slaw', price: 13.00, category: 'Mains', allergens: ['gluten', 'soy'] },
          { name: 'Chocolate brownie', description: 'Ice cream', price: 6.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Ivy on the Square',
    location: 'St Andrew Square, Edinburgh',
    menus: [
      {
        name: 'Modern British',
        items: [
          { name: 'Shepherd\'s pie', description: 'Lamb, mash', price: 18.00, category: 'Mains', allergens: ['dairy'] },
          { name: 'Fish & chips', description: 'Tartare, mushy peas', price: 19.00, category: 'Mains', allergens: ['fish', 'gluten', 'eggs'] },
          { name: 'Chicken milanese', description: 'Salad, tomato', price: 20.00, category: 'Mains', allergens: ['gluten', 'dairy', 'eggs'] },
          { name: 'Vegan shepherd\'s pie', description: 'Lentil, sweet potato', price: 17.00, category: 'Mains', allergens: ['gluten'] },
          { name: 'Eton mess', description: 'Strawberries, meringue, cream', price: 8.00, category: 'Desserts', allergens: ['dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'Café St Honoré',
    location: 'Thistle Street, Edinburgh',
    menus: [
      {
        name: 'French Bistro',
        items: [
          { name: 'French onion soup', description: 'Gruyère', price: 8.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Escargots', description: 'Garlic, parsley butter', price: 12.00, category: 'Starters', allergens: ['gluten', 'dairy'] },
          { name: 'Confit duck', description: 'Potatoes, red cabbage', price: 22.00, category: 'Mains', allergens: [] },
          { name: 'Steak frites', description: 'Béarnaise', price: 24.00, category: 'Mains', allergens: ['dairy'] },
          { name: 'Tarte Tatin', description: 'Crème fraîche', price: 8.00, category: 'Desserts', allergens: ['gluten', 'dairy', 'eggs'] },
        ],
      },
    ],
  },
  {
    name: 'The Printing Press Bar & Kitchen',
    location: 'George Street, Edinburgh',
    menus: [
      {
        name: 'Scottish Brasserie',
        items: [
          { name: 'Cullen skink', description: 'Smoked haddock, potato', price: 9.00, category: 'Starters', allergens: ['fish', 'dairy'] },
          { name: 'Haggis, neeps & tatties', description: 'Whisky sauce', price: 15.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Roast chicken', description: 'Haggis stuffing, whisky jus', price: 22.00, category: 'Mains', allergens: ['gluten', 'dairy'] },
          { name: 'Pan-fried sea bass', description: 'Lemon butter, crushed potatoes', price: 24.00, category: 'Mains', allergens: ['fish', 'dairy'] },
          { name: 'Cranachan', description: 'Raspberries, oats, whisky cream', price: 7.00, category: 'Desserts', allergens: ['gluten', 'dairy'] },
        ],
      },
    ],
  },
];

async function seed() {
  const client = await pool.connect();
  try {
    await client.query('BEGIN');

    // Create a default admin user if none exists
    const adminRes = await client.query(
      `INSERT INTO users (name, email, password_hash, role)
       VALUES ('Edinburgh Admin', 'edinburgh@shortlist.test', '$2a$10$dummyhash', 'restaurant_admin')
       ON CONFLICT (email) DO UPDATE SET name = EXCLUDED.name
       RETURNING id`
    );
    const adminId = adminRes.rows[0].id;
    console.log('Admin user ensured:', adminId);

    for (const rest of edinburghRestaurants) {
      // Insert restaurant
      const restRes = await client.query(
        `INSERT INTO restaurants (name, location, owner_id)
         VALUES ($1, $2, $3)
         ON CONFLICT (name) DO UPDATE SET location = EXCLUDED.location
         RETURNING id`,
        [rest.name, rest.location, adminId]
      );
      const restaurantId = restRes.rows[0].id;
      console.log(`Restaurant: ${rest.name} (${restaurantId})`);

      for (const menu of rest.menus) {
        // Insert menu
        const menuRes = await client.query(
          `INSERT INTO menus (restaurant_id, upload_type, raw_menu_text, name)
           VALUES ($1, $2, $3, $4)
           RETURNING id`,
          [restaurantId, 'text', JSON.stringify(menu.items.map(i => `${i.name} - ${i.description || ''}. £${i.price}`).join('\n')), menu.name]
        );
        const menuId = menuRes.rows[0].id;
        console.log(`  Menu: ${menu.name} (${menuId})`);

        // Insert items
        for (const item of menu.items) {
          await client.query(
            `INSERT INTO menu_items (menu_id, name, description, price, allergens, calories, category, tags)
             VALUES ($1, $2, $3, $4, $5, $6, $7, $8)`,
            [
              menuId,
              item.name,
              item.description || null,
              item.price,
              item.allergens || [],
              null,
              item.category || 'Mains',
              item.allergens || [],
            ]
          );
        }
        console.log(`    ${menu.items.length} items inserted`);
      }
    }

    await client.query('COMMIT');
    console.log('✅ Edinburgh seed complete!');
  } catch (err) {
    await client.query('ROLLBACK');
    console.error('❌ Seed failed:', err);
    throw err;
  } finally {
    client.release();
    await pool.end();
  }
}

seed();