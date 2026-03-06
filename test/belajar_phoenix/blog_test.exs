defmodule BelajarPhoenix.BlogTest do
  use BelajarPhoenix.DataCase

  alias BelajarPhoenix.Blog

  describe "contents" do
    alias BelajarPhoenix.Blog.Content

    import BelajarPhoenix.BlogFixtures

    @invalid_attrs %{title: nil, body: nil, views: nil}

    test "list_contents/0 returns all contents" do
      content = content_fixture()
      assert Blog.list_contents() == [content]
    end

    test "get_content!/1 returns the content with given id" do
      content = content_fixture()
      assert Blog.get_content!(content.id) == content
    end

    test "create_content/1 with valid data creates a content" do
      valid_attrs = %{title: "some title", body: "some body", views: 42}

      assert {:ok, %Content{} = content} = Blog.create_content(valid_attrs)
      assert content.title == "some title"
      assert content.body == "some body"
      assert content.views == 42
    end

    test "create_content/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Blog.create_content(@invalid_attrs)
    end

    test "update_content/2 with valid data updates the content" do
      content = content_fixture()
      update_attrs = %{title: "some updated title", body: "some updated body", views: 43}

      assert {:ok, %Content{} = content} = Blog.update_content(content, update_attrs)
      assert content.title == "some updated title"
      assert content.body == "some updated body"
      assert content.views == 43
    end

    test "update_content/2 with invalid data returns error changeset" do
      content = content_fixture()
      assert {:error, %Ecto.Changeset{}} = Blog.update_content(content, @invalid_attrs)
      assert content == Blog.get_content!(content.id)
    end

    test "delete_content/1 deletes the content" do
      content = content_fixture()
      assert {:ok, %Content{}} = Blog.delete_content(content)
      assert_raise Ecto.NoResultsError, fn -> Blog.get_content!(content.id) end
    end

    test "change_content/1 returns a content changeset" do
      content = content_fixture()
      assert %Ecto.Changeset{} = Blog.change_content(content)
    end
  end

  describe "posts" do
    alias BelajarPhoenix.Blog.Post

    import BelajarPhoenix.BlogFixtures

    @invalid_attrs %{title: nil, body: nil}

    test "list_posts/0 returns all posts" do
      post = post_fixture()
      assert Blog.list_posts() == [post]
    end

    test "get_post!/1 returns the post with given id" do
      post = post_fixture()
      assert Blog.get_post!(post.id) == post
    end

    test "create_post/1 with valid data creates a post" do
      valid_attrs = %{title: "some title", body: "some body"}

      assert {:ok, %Post{} = post} = Blog.create_post(valid_attrs)
      assert post.title == "some title"
      assert post.body == "some body"
    end

    test "create_post/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Blog.create_post(@invalid_attrs)
    end

    test "update_post/2 with valid data updates the post" do
      post = post_fixture()
      update_attrs = %{title: "some updated title", body: "some updated body"}

      assert {:ok, %Post{} = post} = Blog.update_post(post, update_attrs)
      assert post.title == "some updated title"
      assert post.body == "some updated body"
    end

    test "update_post/2 with invalid data returns error changeset" do
      post = post_fixture()
      assert {:error, %Ecto.Changeset{}} = Blog.update_post(post, @invalid_attrs)
      assert post == Blog.get_post!(post.id)
    end

    test "delete_post/1 deletes the post" do
      post = post_fixture()
      assert {:ok, %Post{}} = Blog.delete_post(post)
      assert_raise Ecto.NoResultsError, fn -> Blog.get_post!(post.id) end
    end

    test "change_post/1 returns a post changeset" do
      post = post_fixture()
      assert %Ecto.Changeset{} = Blog.change_post(post)
    end
  end

  describe "categories" do
    alias BelajarPhoenix.Blog.Category

    import BelajarPhoenix.BlogFixtures

    @invalid_attrs %{title: nil}

    test "list_categories/0 returns all categories" do
      category = category_fixture()
      assert Blog.list_categories() == [category]
    end

    test "get_category!/1 returns the category with given id" do
      category = category_fixture()
      assert Blog.get_category!(category.id) == category
    end

    test "create_category/1 with valid data creates a category" do
      valid_attrs = %{title: "some title"}

      assert {:ok, %Category{} = category} = Blog.create_category(valid_attrs)
      assert category.title == "some title"
    end

    test "create_category/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Blog.create_category(@invalid_attrs)
    end

    test "update_category/2 with valid data updates the category" do
      category = category_fixture()
      update_attrs = %{title: "some updated title"}

      assert {:ok, %Category{} = category} = Blog.update_category(category, update_attrs)
      assert category.title == "some updated title"
    end

    test "update_category/2 with invalid data returns error changeset" do
      category = category_fixture()
      assert {:error, %Ecto.Changeset{}} = Blog.update_category(category, @invalid_attrs)
      assert category == Blog.get_category!(category.id)
    end

    test "delete_category/1 deletes the category" do
      category = category_fixture()
      assert {:ok, %Category{}} = Blog.delete_category(category)
      assert_raise Ecto.NoResultsError, fn -> Blog.get_category!(category.id) end
    end

    test "change_category/1 returns a category changeset" do
      category = category_fixture()
      assert %Ecto.Changeset{} = Blog.change_category(category)
    end
  end

  describe "anjays" do
    alias BelajarPhoenix.Blog.Anjay

    import BelajarPhoenix.BlogFixtures

    @invalid_attrs %{anjay: nil}

    test "list_anjays/0 returns all anjays" do
      anjay = anjay_fixture()
      assert Blog.list_anjays() == [anjay]
    end

    test "get_anjay!/1 returns the anjay with given id" do
      anjay = anjay_fixture()
      assert Blog.get_anjay!(anjay.id) == anjay
    end

    test "create_anjay/1 with valid data creates a anjay" do
      valid_attrs = %{anjay: "some anjay"}

      assert {:ok, %Anjay{} = anjay} = Blog.create_anjay(valid_attrs)
      assert anjay.anjay == "some anjay"
    end

    test "create_anjay/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Blog.create_anjay(@invalid_attrs)
    end

    test "update_anjay/2 with valid data updates the anjay" do
      anjay = anjay_fixture()
      update_attrs = %{anjay: "some updated anjay"}

      assert {:ok, %Anjay{} = anjay} = Blog.update_anjay(anjay, update_attrs)
      assert anjay.anjay == "some updated anjay"
    end

    test "update_anjay/2 with invalid data returns error changeset" do
      anjay = anjay_fixture()
      assert {:error, %Ecto.Changeset{}} = Blog.update_anjay(anjay, @invalid_attrs)
      assert anjay == Blog.get_anjay!(anjay.id)
    end

    test "delete_anjay/1 deletes the anjay" do
      anjay = anjay_fixture()
      assert {:ok, %Anjay{}} = Blog.delete_anjay(anjay)
      assert_raise Ecto.NoResultsError, fn -> Blog.get_anjay!(anjay.id) end
    end

    test "change_anjay/1 returns a anjay changeset" do
      anjay = anjay_fixture()
      assert %Ecto.Changeset{} = Blog.change_anjay(anjay)
    end
  end
end
