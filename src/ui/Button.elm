module Ui.Button exposing (Button, Color(..), Size(..), Style(..), button)

import Html exposing (Html, text)
import Html.Attributes exposing (class)
import Html.Events


type alias Button msg =
    { label : String
    , onClick : msg
    , color : Maybe Color
    , style : Maybe Style
    , size : Maybe Size
    }


type Color
    = Neutral
    | Primary
    | Secondary
    | Accent
    | Info
    | Success
    | Warning
    | Error


type Style
    = Default
    | Outline
    | Soft
    | Dash
    | Ghost
    | Link


type Size
    = Xs
    | Sm
    | Md
    | Lg
    | Xl


colorToClass : Color -> String
colorToClass color =
    case color of
        Neutral ->
            "btn-neutral"

        Primary ->
            "btn-primary"

        Secondary ->
            "btn-secondary"

        Accent ->
            "btn-accent"

        Info ->
            "btn-info"

        Success ->
            "btn-success"

        Warning ->
            "btn-warning"

        Error ->
            "btn-error"


styleToClass : Style -> String
styleToClass style =
    case style of
        Default ->
            ""

        Outline ->
            "btn-outline"

        Soft ->
            "btn-soft"

        Dash ->
            "btn-dash"

        Ghost ->
            "btn-ghost"

        Link ->
            "btn-link"


sizeToClass : Size -> String
sizeToClass size =
    case size of
        Xs ->
            "btn-xs"

        Sm ->
            "btn-sm"

        Md ->
            "btn-md"

        Lg ->
            "btn-lg"

        Xl ->
            "btn-xl"


button : Button msg -> Html msg
button cfg =
    let
        classes =
            "btn"
                :: (cfg.color |> Maybe.map (colorToClass >> List.singleton) |> Maybe.withDefault [])
                ++ (cfg.style |> Maybe.map (styleToClass >> List.singleton) |> Maybe.withDefault [])
                ++ (cfg.size |> Maybe.map (sizeToClass >> List.singleton) |> Maybe.withDefault [])
    in
    Html.button
        [ Html.Events.onClick cfg.onClick
        , class (String.join " " classes)
        ]
        [ text cfg.label ]
