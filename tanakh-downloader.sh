#!/usr/bin/env bash
url="https://mechon-mamre.org/mp3/"
bookNum="0";
chapterNum="0";
shopt -s nocasematch

declare -A hebbooksArr=(
  # תורה
  [בראשית]="01"       [שמות]="02"          [ויקרא]="03"        [במדבר]="04"       [דברים]="05"

  # נביאים
  [יהושוע]="06"        [שופטים]="07"        [שמואל א]="08a"     [שמואל ב]="08b"
  [מלכים א]="09a"      [מלכים ב]="09b"      [ישעיהו]="10"       [ירמיהו]="11"       [יחזקאל]="12"
  [הושע]="13"          [יואל]="14"          [עמוס]="15"         [עובדיה]="16"       [יונה]="17"
  [מיכה]="18"          [נחום]="19"          [חבקוק]="20"        [צפניה]="21"        [חגי]="22"
  [זכריה]="23"         [מלאכי]="24"

  # כתובים
  [דברי הימים א]="25a" [דברי הימים ב]="25b" [תהילים]="26"       [איוב]="27"         [משלי]="28"
  [רות]="29"           [שיר השירים]="30"    [קהלת]="31"         [איכה]="32"         [אסתר]="33"
  [דניאל]="34"         [עזרא]="35a"         [נחמיה]="35b"
)

declare -A booksArr=(
  # Torah
  ["genesis"]="01"      ["exodus"]="02"       ["leviticus"]="03"    ["numbers"]="04"      ["deuteronomy"]="05"

  # Prophets
  ["joshua"]="06"       ["judges"]="07"       ["i samuel"]="08a"    ["ii samuel"]="08b"
  ["i kings"]="09a"     ["ii kings"]="09b"    ["isaiah"]="10"       ["jeremiah"]="11"     ["ezekiel"]="12"
  ["hosea"]="13"        ["joel"]="14"         ["amos"]="15"         ["obadiah"]="16"      ["jonah"]="17"
  ["micah"]="18"        ["nahum"]="19"        ["habakkuk"]="20"     ["zephaniah"]="21"    ["haggai"]="22"
  ["zechariah"]="23"    ["malachi"]="24"

  # Writings
  ["i chronicles"]="25a" ["ii chronicles"]="25b" ["psalms"]="26"     ["job"]="27"          ["proverbs"]="28"
  ["ruth"]="29"         ["song of songs"]="30" ["ecclesiastes"]="31" ["lamentations"]="32" ["esther"]="33"
  ["daniel"]="34"       ["ezra"]="35a"         ["nehemiah"]="35b"
)

declare -A gematria=(
  [א]=1   [ב]=2   [ג]=3   [ד]=4   [ה]=5
  [ו]=6   [ז]=7   [ח]=8   [ט]=9   [י]=10
  [כ]=20  [ל]=30  [מ]=40  [נ]=50  [ס]=60
  [ע]=70  [פ]=80  [צ]=90  [ק]=100 [ר]=200
  [ש]=300 [ת]=400
)

echo "Credits to mechon-mamre.org"

if [[ $# -gt 1 ]]; then
  book=$1
  chapter=$2
else
    read -r -p "Enter book's name (e.g Exodus/שמות): " book
    read -r -p "Enter chapter's number(e.g 10/י or ALL): " chapter
fi


if [[ "$book" == *[a-zA-Z\ ]* ]]; then
  book=$(echo "$book" | tr '[:upper:]' '[:lower:]')
  [[ -n ${booksArr[$book]} ]] && bookNum="${booksArr[$book]}" || { echo "'$book' isn't a Tanakh book."; exit 1; }
elif [[ "$book" == *[א-ת\ ]* ]]; then
  [[ -n ${hebbooksArr[$book]} ]] && bookNum="${hebbooksArr[$book]}" || { echo "'$book' isn't a Tanakh book."; exit 1; }
else
  echo "Invalid Book input!"
  exit
fi

if [[ $chapter == "all" || $chapter == "ALL" ]]; then
  for (( i = 1; i <= 150; i++ )); do
      tempurl=""
      (($i<=9)) && { name="${book}chapter0${i}.mp3"; tempurl="${url}t${bookNum}0${i}.mp3"; } || { name="${book}chapter${i}.mp3"; tempurl="${url}t${bookNum}${i}.mp3"; }
       
      echo "${url}"
  if wget --spider --server-response --timeout=10 "${tempurl}" 2>&1 | grep -q "HTTP/.* 404"; then
    echo "Finished"
    exit 0
  else
    echo "Downloading book: '${book}' chapter: '${i}"
    wget -q -O "$name" "${url}t${bookNum}${i}.mp3"
  fi
  done

elif [[ "$chapter" =~ ^-?[0-9]+$ ]]; then
  (($chapter<=9)) && { name="${book}chapter0${chapter}.mp3"; chapterNum="0$chapter"; } || { chapterNum=$chapter; name="${book}chapter${chapter}.mp3"; }


else
  # Removes standard quotes, Unicode gershayim, geresh, failed char
  chapter="${chapter//\"/}";chapter="${chapter//״/}";chapter="${chapter//׳/}";chapter=$(echo "$chapter" | tr -d '�')
  if [[ $chapter == "יה" ]]; then
    echo "Chapter doesn't exist!" >&2
    exit 1
  fi

  for (( i = 0; i < ${#chapter}; i++ )); do
    letter="${chapter:i:1}"
    value="${gematria[$letter]}"
    if [[ -n "$value" ]]; then
      (( chapterNum += value ))
    else      
      echo "Chapter doesn't exist!" >&2
      exit 1
    fi
  done
  (($chapterNum<=9)) && chapterNum="0$chapterNum"
  name="${book}chapter${chapter}.mp3"
fi

url="${url}t${bookNum}${chapterNum}.mp3"
wget --spider "$url" > /dev/null 2>&1 && wget -q -O "$name" "$url" || { echo "Mechon-mamre is down or chapter/book doesn't exist."; exit 1; }
echo "Download Finished"
exit 0
