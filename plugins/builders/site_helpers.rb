class Builders::SiteHelpers < SiteBuilder
  def build
    # Accesses the list of work projects defined in /data/work_projects.yml.
    # Automatically filters out the ones marked as "hidden".
    helper :data_work_projects do
      site.data.work_projects.filter {!it.hidden}
    end

    # Accesses the list of work projects defined as featured in /data/work_projects_featured.yml.
    helper :data_work_projects_featured do
      helpers.data_work_projects.filter {site.data.work_projects_featured.include?(it.id)}
    end

    # Accesses an image out of the /assets/images/ folder.
    helper :image_asset do |filename|
      image_asset = helpers.relative_url("/assets/images/#{filename}")
    end

    # Finds the corresponding /assets/posts/ folder for a post, and accesses an asset from that folder.
    helper :post_asset do |filename|
      post_asset = helpers.relative_url("/assets/posts/#{helpers.view.resource.basename_without_ext}/#{filename}")
    end

    # Accesses the icon for a work project.
    helper :work_project_icon do |filename|
      work_project_icon = helpers.relative_url("/assets/work_project_icons/#{filename}")
    end

    # Check to see if a given resource (namely, a page) is the root page.  If called without an argument, checks the current page.
    helper :root_page? do |target = helpers.view.resource|
      target&.relative_url == helpers.relative_url("/")
    end
  end
end
