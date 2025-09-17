defmodule Identicon do

  @doc """
  Requires a string as an input argument and creates an identicon in the “/output” folder.
  ## Examples:

      iex(2)> Identicon.main "banana"
      :ok
  """
  def main(input) do
    input
    |> hash_input
    |> pick_color
    |> build_grid
    |> filter_odd_squares
    |> build_pixel_map
    |> draw_image
    |> save_image(input)
  end

  # Save the image as a PNG file on the hard drive under /output/*.png with the specified input name.
  def save_image(args, input) when is_list(args) do
    output = "output/#{input}.png"
    {out, status} = System.cmd("magick", args ++ [output])

    if status == 0 do
      :ok
    else
      raise "ImageMagick failed (status #{status}). Output:\n#{out}"
    end
  end


  @doc """
  Create an image from the specified pixal_map and color.
  """
  def draw_image(%Identicon.Image{color: {r, g, b}, pixel_map: pixel_map}) do
    base_args = [
      "-size", "250x250",
      "xc:white",
      "-stroke", "none",
      "-fill", "rgb(#{r},#{g},#{b})"
    ]

    draws =
      Enum.flat_map(pixel_map, fn {{x1, y1}, {x2, y2}} ->
        ["-draw", "rectangle #{x1},#{y1} #{x2},#{y2}"]
      end)

    base_args ++ draws
  end

  @doc """
  Create a map to draw a image with squares, map size of hight/width = 250px/250px and a square size of hight/with = 50px/50px
  """
  def build_pixel_map(%Identicon.Image{grid: grid} = image) do
    pixel_map = Enum.map(grid, fn({ _code, index })->
      horizontal = rem(index, 5) * 50
      vertical = div(index, 5)* 50
      top_left_point = { horizontal, vertical }
      bottom_right_point = { horizontal + 50, vertical + 50 }

      {top_left_point, bottom_right_point }
    end)

    %Identicon.Image{image | pixel_map: pixel_map }
  end

  @doc """
  Filter the odd values from the grid and update the struct.
  """
  def filter_odd_squares(%Identicon.Image{grid: grid} = image) do
    grid = Enum.filter grid, fn({ code , _index}) ->
      rem(code, 2) == 0 # calculate the remainder | den rest berechnen
    end

    %Identicon.Image{ image | grid: grid} # image updaten
  end

  def build_grid(%Identicon.Image{hex: hex} = image) do
    grid =
      hex
      |> Enum.chunk_every(3, 3, :discard)
      |> Enum.map(&mirror_row/1)
      |> List.flatten()
      |> Enum.with_index()

    %Identicon.Image{image | grid: grid}
  end

  @doc """
  Mirrors a row by taking the first two elements and appending them in reverse order to the end of the list.
  ## Examples

      iex> Identicon.mirror_row([1, 2, 3])
      [1, 2, 3, 2, 1]
  """
  def mirror_row(row) do
    [first, second | _tail] = row
    row ++ [second, first]
  end

  @doc """
  Picks a color from the first three elements of the hex list and assigns it to the color
  ## Examples

      iex> image = %Identicon.Image{hex: [255, 0, 0, 34, 56, 78]}
      iex> Identicon.pick_color(image)
      %Identicon.Image{hex: [255, 0, 0, 34, 56, 78], color: {255, 0, 0}}
  """
  def pick_color(%Identicon.Image{hex: [r, g, b | _tail]} = image) do
    %Identicon.Image{image | color: {r, g, b}}
  end

  @doc """
  Hashes the input using MD5 and converts the binary to a list of bytes.
  ## Examples

      iex> Identicon.hash_input("example")
      %Identicon.Image{
        hex: [26, 121, 164, 214, 13, 230, 113, 142, 142, 91, 50, 110, 51, 138, 229,
        51],
      color: nil
      }
  """
  def hash_input(input) do
    hex =
      :crypto.hash(:md5, input)
      |> :binary.bin_to_list()

    %Identicon.Image{hex: hex}
  end
end
