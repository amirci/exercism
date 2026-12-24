"""Functions to manage a users shopping cart items."""
from functools import reduce


def merge_with(combine_values, original, additions):
    return {
        key: value if key not in original else combine_values(original[key], value)
        for key, value in additions.items()
    }


def update(dictionary, key, transform):
    return dictionary.update({key: transform(dictionary.get(key))}) or dictionary


def add_item(current_cart, items_to_add):
    """Add items to shopping cart.

    :param current_cart: dict - the current shopping cart.
    :param items_to_add: iterable - items to add to the cart.
    :return: dict - the updated user cart dictionary.
    """
    def add_one_to_item(cart, item):
        return update(cart, item, lambda v: (v or 0) + 1)

    return reduce(add_one_to_item, items_to_add, current_cart)


def read_notes(notes):
    """Create user cart from an iterable notes entry.

    :param notes: iterable of items to add to cart.
    :return: dict - a user shopping cart dictionary.
    """
    return add_item({}, notes)


def update_recipes(ideas, recipe_updates):
    """Update the recipe ideas dictionary.

    :param ideas: dict - The "recipe ideas" dict.
    :param recipe_updates: dict - dictionary with updates for the ideas section.
    :return: dict - updated "recipe ideas" dict.
    """
    def replace_recipe(recipes, new_recipe):
        recipe_name, ingredients = new_recipe
        return recipes | {recipe_name: ingredients}

    return reduce(replace_recipe, recipe_updates, ideas)


def sort_entries(cart):
    """Sort a users shopping cart in alphabetically order.

    :param cart: dict - a users shopping cart dictionary.
    :return: dict - users shopping cart sorted in alphabetical order.
    """
    return sorted(cart.items())


def send_to_store(cart, aisle_mapping):
    """Combine users order to aisle and refrigeration information.

    :param cart: dict - users shopping cart dictionary.
    :param aisle_mapping: dict - aisle and refrigeration information dictionary.
    :return: dict - fulfillment dictionary ready to send to store.
    """
    return {
        item: [cart[item], *aisle_mapping[item]]
        for item in sorted(cart, reverse=True)
    }


def update_store_inventory(fulfillment_cart, store_inventory):
    """Update store inventory levels with user order.

    :param fulfillment_cart: dict - fulfillment cart to send to store.
    :param store_inventory: dict - store available inventory
    :return: dict - store_inventory updated.
    """
    def update_stock(cart, inventory):
        return ['Out of Stock' if cart == inventory else inventory - cart]

    return merge_with(lambda cart, inventory: update_stock(cart[0], inventory[0]) + cart[1:],
                      fulfillment_cart,
                      store_inventory)
