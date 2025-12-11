import Component from "@glimmer/component";
import { htmlSafe } from "@ember/template";
import UserLink from "discourse/components/user-link";
import avatar from "discourse/helpers/avatar";
import { categoryLinkHTML } from "discourse/helpers/category-link";
import formatDate from "discourse/helpers/format-date";

const responsiveRatios = [0.75, 1, 1.5];
const displayHeight = 500;
const displayWidth = 500;
const PLACEHOLDER = settings.placeholder_image;

export default class GridTopicThumbnail extends Component {
  get topic() {
    return this.args.topic;
  }

  get unreadUrl() {
    return this.topic.linked_post_number
      ? this.topic.urlForPostNumber(this.topic.linked_post_number)
      : this.topic.get("lastUnreadUrl");
  }

  get original() {
    return this.topic.thumbnails?.[0];
  }

  findBest(maxWidth, maxHeight) {
    if (!this.topic.thumbnails) {
      return null;
    }

    const largeEnough = this.topic.thumbnails.filter(
      (t) => t.url && t.max_width >= maxHeight
    );

    return largeEnough.lastObject || this.original;
  }

  get thumbnailSrc() {
    return (this.original && this.original.url) || PLACEHOLDER;
  }

  get srcset() {
    if (!this.topic.thumbnails) {
      return `${PLACEHOLDER} 1x`;
    }

    return responsiveRatios
      .map((ratio) => {
        const match = this.findBest(
          ratio * displayHeight,
          ratio * displayWidth
        );
        return `${match.url} ${ratio}x`;
      })
      .join(",");
  }

  <template>
    <a class="category-blog-grid__topic" href={{this.unreadUrl}}>
      <div class="category-blog-grid__thumbnail">
        <img
          src={{this.thumbnailSrc}}
          srcset={{this.srcset}}
          loading="lazy"
          class="category-blog-grid__image"
        />
      </div>

      <div class="category-blog-grid__details">
        <h2 class="category-blog-grid__title">{{htmlSafe @topic.title}}</h2>

        <div class="category-blog-grid__meta">
          <span class="category-blog-grid__category">
            {{categoryLinkHTML @topic.category}}
          </span>

          <span class="category-blog-grid__date">
            {{formatDate @topic.createdAt format="tiny"}}
          </span>
        </div>

        {{#if @topic.hasExcerpt}}
          <div class="category-blog-grid__excerpt">
            {{htmlSafe @topic.excerpt}}
          </div>
        {{/if}}

        <div class="category-blog-grid__author">
          <UserLink @user={{@topic.creator}}>
            {{avatar @topic.creator imageSize="medium"}}
            <span class="category-blog-grid__author-name">
              {{@topic.creator.name}}
            </span>
          </UserLink>
        </div>
      </div>
    </a>
  </template>
}
