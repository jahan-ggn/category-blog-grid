import { apiInitializer } from "discourse/lib/api";
import GridTopicThumbnail from "../components/grid-topic-thumbnail";

export default apiInitializer((api) => {
  const gridService = api.container.lookup("service:category-blog-grid");

  api.registerValueTransformer("topic-list-class", ({ value }) => {
    if (gridService.displayBlogStyle) {
      value.push("category-blog-grid");
    }
    return value;
  });

  api.registerValueTransformer("topic-list-columns", ({ value: columns }) => {
    if (gridService.displayBlogStyle) {
      columns.add(
        "grid-thumbnail",
        { item: GridTopicThumbnail },
        { before: "topic" }
      );
    }
    return columns;
  });

  api.registerValueTransformer("topic-list-item-mobile-layout", ({ value }) => {
    if (gridService.displayBlogStyle) {
      return false;
    }
    return value;
  });
});
