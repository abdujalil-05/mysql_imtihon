# # 1 masala
# def majority_element(nums: list) -> int:
#     if not nums:
#         return -1
#     new_dict = dict()
#     max_num = 0
#     for num in nums:
#         if not new_dict.get(num):
#             new_dict.update({num:1})
#         else:
#             new_dict[num] = new_dict[num] + 1
#     for key, value in new_dict.items():
#         if new_dict.get(max_num, 0) < value:
#             max_num = key
#     return max_num

# nums = [2, 2, 1, 1, 1, 2, 2]
# print(majority_element(nums))
# # Output: 2

# # Input / Output testlar:
# print(majority_element([3, 3, 4]))
# # Output: 3

# print(majority_element([1, 1, 2, 2, 2, 3]))
# # Output: 2

# print(majority_element([5, 5, 5, 1, 2]))
# # Output: 5

# print(majority_element([7]))
# # Output: 7

# print(majority_element([]))
# # Output: -1


# 2 masala
# def search_by_genre(cinema: list, genre: str) -> list:
#     lst = list()
#     for row in cinema:
#         if row['genre'].lower() == genre.lower():
#             lst.append(row)
#     return lst


# cinema = [
#     {"title": "Avatar", "genre": "Fantastika", "price": 40000},
#     {"title": "Sherlock", "genre": "Detektiv", "price": 30000},
#     {"title": "Oq yo‘l", "genre": "Drama", "price": 25000},
#     {"title": "Dune", "genre": "Fantastika", "price": 35000}
# ]

# print(search_by_genre(cinema, "Fantastika"))
# # Output:
# # [
# #   {"title": "Avatar", "genre": "Fantastika", "price": 40000},
# #   {"title": "Dune", "genre": "Fantastika", "price": 35000}
# # ]

# print(search_by_genre(cinema, "Drama"))
# # Output:
# # [{"title": "Oq yo‘l", "genre": "Drama", "price": 25000}]

# print(search_by_genre(cinema, "Komediya"))
# # Output:
# # []


# print(search_by_genre([], "Boevik"))
# # Output: []

# print(search_by_genre(cinema, "Detektiv"))
# # Output: [{"title": "Sherlock", "genre": "Detektiv", "price": 30000}]

