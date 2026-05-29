module Main exposing (main)

import Browser
import Html exposing (button, div)
import Html.Attributes exposing (class)
import Html.Events as Events
import Ui.Button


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
        [ button [ Events.onClick Increment, class "btn btn-soft btn-primary" ] [ Html.text "+" ]
        , div [ class "text-4xl font-bold" ] [ Html.text (String.fromInt model) ]
        , button [ Events.onClick Decrement, class "btn" ] [ Html.text "-" ]
        , Ui.Button.button
            { label = "Custom Button"
            , onClick = Increment
            , color = Just Ui.Button.Primary
            , style = Just Ui.Button.Default
            , size = Just Ui.Button.Xl
            }
        ]
