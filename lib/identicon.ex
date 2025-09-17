defmodule Identicon do
  def main(input) do
    input
    |> hash_input
    |> pick_color
    |> build_grid
    |> filter_odd_squares
    |> build_pixel_map
    |> draw_image
    |> save_image(input) # input is arg2, the frist arg1 can from the pipe
  end

  def save_image(image, input) do
    File.write("#{input}.png", image)
  end

  def draw_image(%Identicon.Image{color: color ,pixel_map: pixel_map}) do
    image = :egd.create(250, 250) #:egd Erlang Graphical Drawer
    fill = :egd.color(color)

    Enum.each(pixel_map, fn({start, stop})->
      :egd.filledRectangle(image, start, stop, fill)
    end)

    :egd.render(image)
  end

  def build_pixel_map(%Identicon.Image{grid: grid} = image) do
    # schleife über jedes grid element.
    # Start/Endpunkt für jedes berechnen.
    # image hight/width = 250px/250px
    # squale hight/with = 50px/50px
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
