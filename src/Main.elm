module Main exposing (main)

import Browser
import Html exposing (button, div)
import Html.Attributes exposing (class)
import Html.Events as Events


main : Program () Int Msg
main =
    Browser.sandbox
        { init = 0
        , update = update
        , view = view
        }


type Msg
    = Increment
    | Decrement


update : Msg -> Int -> Int
update msg model =
    case msg of
        Increment ->
            model + 1

        Decrement ->
            model - 1


view : Int -> Html.Html Msg
view model =
    div [ class "flex flex-col items-center justify-center min-h-screen gap-4" ]
        [ button [ Events.onClick Increment, class "px-4 py-2 bg-blue-500 text-white rounded" ] [ Html.text "+" ]
        , div [ class "text-4xl font-bold" ] [ Html.text (String.fromInt model) ]
        , button [ Events.onClick Decrement, class "px-4 py-2 bg-red-500 text-white rounded" ] [ Html.text "-" ]
        ]
