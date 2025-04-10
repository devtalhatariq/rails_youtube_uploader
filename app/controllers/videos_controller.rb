class VideosController < ApplicationController
  before_action :set_video, only: [:show]

  def new
    @video = Video.new
  end

  def create
    @video = Video.new(video_params)
    if @video.save
      youtube_video_id = upload_to_youtube(@video)
      @video.update(youtube_video_id: youtube_video_id)
      redirect_to @video, notice: "Video uploaded to YouTube!"
    else
      render :new
    end
  end

  def show; end

  private

  def set_video
    @video = Video.find(params[:id])
  end

  def video_params
    params.require(:video).permit(:title, :description, :file)
  end

  def upload_to_youtube(video)
    client_id = Google::Auth::ClientId.new(
      ENV['YOUTUBE_CLIENT_ID'],
      ENV['YOUTUBE_CLIENT_SECRET']
    )

    token_store = Google::Auth::Stores::FileTokenStore.new(file: "config/token.yaml")
    authorizer = Google::Auth::UserAuthorizer.new(
      client_id,
      Google::Apis::YoutubeV3::AUTH_YOUTUBE_UPLOAD,
      token_store
    )

    user_id = 'default'
    credentials = authorizer.get_credentials(user_id)

    if credentials.nil?
      url = authorizer.get_authorization_url(base_url: ENV['YOUTUBE_REDIRECT_URI'])
      puts "Open this URL in the browser and enter the code:\n#{url}"
      code = gets.strip
      credentials = authorizer.get_and_store_credentials_from_code(
        user_id: user_id,
        code: code,
        base_url: ENV['YOUTUBE_REDIRECT_URI']
      )
    end

    youtube = Google::Apis::YoutubeV3::YouTubeService.new
    youtube.authorization = credentials

    video_obj = Google::Apis::YoutubeV3::Video.new(
      snippet: {
        title: video.title,
        description: video.description
      },
      status: {
        privacy_status: 'unlisted'
      }
    )

    file_path = ActiveStorage::Blob.service.send(:path_for, video.file.key)

    uploaded = youtube.insert_video('snippet,status', video_obj, upload_source: file_path, content_type: 'video/*')
    uploaded.id
  end
end
