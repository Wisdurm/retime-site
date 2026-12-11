{-# LANGUAGE OverloadedStrings #-}
module Main where

import Network.HTTP.Types.Status
import Network.HTTP.Types.Method
import Network.HTTP.Types.Header
import Network.Wai
import Network.Wai.Handler.Warp (run)
import Data.Text.Encoding
import qualified Data.Text as T
import qualified Data.Text.IO as T
import qualified Data.ByteString as B
import qualified Data.ByteString.Lazy as BL
import System.Directory
import System.FilePath
import CMark

port :: Int
port = 1234

templateString :: T.Text
templateString = "{{Content}}"

templateFile :: FilePath
templateFile = "main.html"

-- Safe because only using my own files
getMime :: T.Text -> B.ByteString
getMime file = case T.takeWhileEnd (/='.') file of
                 "js" -> "application/javascript"
                 "svg" -> "image/svg+xml"
                 _ -> "kissa"

unknownPath :: Response
unknownPath = responseLBS status404 [] "404 Unknown path"

getFile :: [T.Text] -> IO (Response)
getFile pinfo = do
  let path = foldl (\p r -> p </> (T.unpack r)) "files/" pinfo
  b <- doesFileExist path
  if b then do
    file <- T.readFile path
    template <- T.readFile templateFile -- TODO: Cache
    let (f,s') = T.breakOn templateString template
        s = T.drop (T.length templateString) s'
        content = BL.fromStrict . encodeUtf8 $
                  ( f `T.append`
                    (commonmarkToHtml []  file)
                    `T.append` s )
    pure (responseLBS status200 [] content)
    else pure unknownPath

app :: Application
app req res
  | requestMethod req == methodGet =
    case pathInfo req of
      ["static", file] ->
        res (responseFile status200 [(hContentType, getMime file)]
             ("static/"++(T.unpack file)) Nothing)
      [] -> getFile ["index.md"] >>= res
      _ -> getFile (pathInfo req) >>= res
  | otherwise = res unknownPath

main :: IO ()
main = do
  run port app
