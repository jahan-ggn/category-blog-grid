import Service, { service } from "@ember/service";

export default class CategoryBlogGridService extends Service {
  @service router;

  get shouldDisplay() {
    const categoryId = this.router.currentRoute?.attributes?.category?.id;

    if (!categoryId) {
      return false;
    }

    const featuredCategories = settings.grid_categories
      .split("|")
      .map((id) => parseInt(id, 10))
      .filter(Boolean);

    return featuredCategories.includes(categoryId);
  }

  get displayBlogStyle() {
    return this.shouldDisplay;
  }
}
