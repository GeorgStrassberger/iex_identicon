# Elixir
Init new Project:
`mix new [PROJECT_NAME]`

Run REPL
`iex.bat -S mix`
Read → Lies die Eingabe, die du tippst
Eval( uate ) → Führe sie aus (evaluiere)
Print → Gib das Ergebnis zurück aus
Loop → Wiederhole den Zyklus

Stop REPS with double `strg + c`

Apply changes
`recompile`

Functionnames with a ? at the end. Say it returns a boolean
` def container?(arg1, arg2) do`

Loops return a list[]
Loops in a Loop returns a nestet lists [[],[],[]]

PatternMatching is Elixir replacemant for variable assignment


Code -(Get fed into)-> Elixir -(transpiled into)-> Erlang -(compiled & executed)-> BEAM

_reasen Variablen mit einem unterstrich stehen dafür das wir wissen es kommt ein wert aber er intresiert uns nicht

---

Dependence Verwaltung:

Die `mix.exs` => ist sowas wie die `package.json` bei JS
  Packete manuell in die liste eintragen als tuple{}:
  arg1 = :atom/:symbol für den packetnamen
  arg2 = String mit der "Versionsnummer"
  arg3 =
  arg4 =
  {:ex_doc, "~> 0.30", only: :dev, runtime: false}

Installieren mit `mix deps.get`

---

Ex_Doc:
Es gibt 2 Arten von Dokumentation Modul&Function
- Modul Dokumentation
  @moduledoc """
  Beschreibt das ganze Modul
  """
- Funktions Dokumentation
  @doc """
  Beschreibt die funktion
  """

Innerhalb der """ wird der text als Markdown gerendert. D.h. alle Markdown typischen zeichen funktionieren hier wie `code`, *kursiv*, **fett**, ***fett&kursiv***. In der *_test.exs datei wird mit `doctest <ModuleName>` die Doku mit getestet.

Hinweis:
>  Bei einem code beispiel Testet Elixir das ganze mit. Darum ist die Syntax wichtig!
>  ## Examples
>
>    iex> command
>    output

Run `mix docs` to create a documentaion in HTML under `/doc` folder.

---

Testing in Elixir is out of the box included, you dont have to install any package.
Unter `/test` you can find your testing files.
Every Module has his own test file. If it includes `doctest <Module>` the docs in the module will be testet too.

assert => Asserts its argument is a truthy value.
refute => Asserts value is nil or false (that is, value is not truthy).

Run `mix test` to test the project

---

Maps are equal to JS objects
      var         map
`iex> colors = %{primary: "red", secondary: "yellow"}`
`iex> colors.primary`
`iex> "red"`

Get the Value of a Map
`iex> secondary_color = colors.secondary`
`iex> "yellow"`
or PatternMatching = Destructuring
`iex> %{secondary: secondary_color} = colors`
`iex> "yellow"`

Update a Value inside of a Map
`iex> colors.primary = "blue"` are failed in Elixir. You can not overwrite!
with function approach, it return a new MAP.
`iex> colors`
`iex> %{primary: "red", secondary: "yellow"}`
`iex> Map.put(colors, :primary, "BLUE")`
`iex> %{primary: "BLUE"}`
or with special pipe syntax, a new MAP is also returned, but this only works with existing properties.
`iex> colors`
`iex> %{primary: "red", secondary: "yellow"}`
`iex> new_map = %{colors | primary: "green"}`
`iex> new_map`
`iex> %{primary: "green"}`

---

Keyword Lists

Lists = [] =  Arrays and infiniy
Tuples = {} = Array with spezial index

`iex(18)> colors = [{:primary, "red"}, {:secondary, "green"}]` list with tuples
`iex(18)> [primary: "red", secondary: "green"]`
`iex(19)> colors[:primary]` in the list colors find the key of :primary and return his value
`"red"`
`iex(22)> colors = [{:primary, "yellow"}, {:primary, "blue"}]` this also works is importet for database quarys

---

Struct => short for Structure ?? like a Interface in TS ??
Define a struct with:

defmodule <mainModul>.<subModul> do
            proparty: value
  defstruct hex: nil
end

Create a struct in the REPL
`iex(3)> %Identicon.Image{}` - %ModuleName{}
`%Identicon.Image{hex: nil}`


`iex(12)> Identicon.hash_input "Georg"`
```
%Identicon.Image{
  hex: [219, 169, 10, 70, 228, 120, 137, 77, 123, 176, 243, 116, 139, 129, 226,
   39]
}
```

Give mit the first 3 values, _tail say i know there are more values but i dont care about.
`[r , g, b | _tail] = binary_list`

```
  def mirror_row(row) do
    # [145, 46, 200]
    [first, second | _tail] = row # pattern matching [145, 46]
    row ++ [second, first] # [145, 46, 200] + [46, 145]
    # [145, 46, 200, 46, 145]
  end
```

`|> Enum.map(&mirror_row/1)`
& => say input is a function
/1 => is a function with 1 arg

iex(13)> Identicon.main("example")
[
  {26, 0},
  {121, 1},
  {164, 2},
  {121, 3},
  {26, 4},
  {214, 5},
  {13, 6},
  {230, 7},
  {13, 8},
  {214, 9},
  {113, 10},
  {142, 11},
  {142, 12},
  {142, 13},
  {113, 14},
  {91, 15},
  {50, 16},
  {110, 17},
  {50, 18},
  {91, 19},
  {51, 20},
  {138, 21},
  {229, 22},
  {138, 23},
  {51, 24}
]


%Identicon.Image{
  hex: [26, 121, 164, 214, 13, 230, 113, 142, 142, 91, 50, 110, 51, 138, 229,
   51],
  color: {26, 121, 164},
  grid: [
    {26, 0},
    {121, 1},
    {164, 2},
    {121, 3},
    {26, 4},
    {214, 5},
    {13, 6},
    {230, 7},
    {13, 8},
    {214, 9},
    {113, 10},
    {142, 11},
    {142, 12},
    {142, 13},
    {113, 14},
    {91, 15},
    {50, 16},
    {110, 17},
    {50, 18},
    {91, 19},
    {51, 20},
    {138, 21},
    {229, 22},
    {138, 23},
    {51, 24}
  ]
}
