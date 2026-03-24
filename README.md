# Phrack issues as pdfs

Since I want to read the phrack iusses, I thought it's a nice iddea to migrate them to pdf first.

## Requirements

You need to have the following installed:
- pandoc
- pdf-engine weasyprint

## Run

Navigate to the folder you want to store the files. Execute the download script (scripts/download_phrack.sh). This will create a folder per issue. In this folder, execute the transform script (scripts/transform_txt_pdf.sh). It will create a folder pdf containing a pdf for every issue.

## Story 

I actually thought this should be quite straight forward. First I downloaded all issues as txt files, for which I used the script from [shekkbuilder](https://gist.github.com/shekkbuilder/50647f4666a6caa62d97507b7988a4c9) (it's stored undo scipts/download_phrack.sh). Then I though I convert all files of an issue in a pdf file using pandoc. 

But it turned out that it's actually not that easy and I ran into a couple of issues.

First of all, the naming of the files (1.txt, 2.txt, ...) had to be taken into account, otherwise it would use 10.txt before 2.txt. So I had to sort them first with sort -v.

I also wanted to preserve the ascii art and not letting the "pdf-engine" decide. I tried to solve that by inserting a code block around the whole file content. Not completely sure if I like how it works though, therefore I added a flag -k (keep original format). :)

On top of that I want to have sections per files and a table of content in the begging. This also should have been quite easy, just add a section per file and let pandoc create the table of content with the flag `-toc`. But the pdf engine I used first, wkhtmltopdf, seems to have a bug that the links to sections within the same document are not generated properly. So I had to switch to python3-weasyprint.

Then it turned out that sommme txt files (e.g. in Phrack13) contain `---` and `------, which pandocs inteprets as text format. It acutally simply couldn't finish that file, so the script would simply hang. 

At that point I was fed up and let copilot fix it (shame on me, I know). Basically I gave up. I don't think it will convert all files, but it also doesn't matter. Phrack42 is already 295 pages long and I don't like the pdf form anyway that much. So I don't think I will read it as pdf and can stop here...

