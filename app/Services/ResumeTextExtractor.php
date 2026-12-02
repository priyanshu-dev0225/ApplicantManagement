<?php

namespace App\Services;

use PhpOffice\PhpWord\IOFactory;
use Smalot\PdfParser\Config;
use Smalot\PdfParser\Parser;
use RuntimeException;

class ResumeTextExtractor
{
    
    public function extract(string $filePath): string
    {
        if (!file_exists($filePath) || !is_file($filePath)) {
            throw new RuntimeException('Resume file not found.');
        }

        if (!is_readable($filePath)) {
            throw new RuntimeException('Resume file is not readable.');
        }

        $extension = strtolower(pathinfo($filePath, PATHINFO_EXTENSION));

        if ($extension === 'pdf') {

            // Verify that the file has a PDF signature.
            $handle = fopen($filePath, 'rb');

            if ($handle === false) {
                throw new RuntimeException('Unable to open PDF resume.');
            }

            $signature = fread($handle, 5);
            fclose($handle);

            if ($signature !== '%PDF-') {
                throw new RuntimeException('Invalid or corrupted PDF file.');
            }

            $config = new Config();
            $config->setDecodeMemoryLimit(100 * 1024 * 1024);

            $parser = new Parser([], $config);

            $document = $parser->parseFile($filePath);

            $text = $document->getText();

        } elseif ($extension === 'docx') {

            // DOCX is a ZIP archive containing specific Word XML files.
            if (!class_exists(\ZipArchive::class)) {
                throw new RuntimeException(
                    'PHP Zip extension is required to process DOCX files.'
                );
            }

            $zip = new \ZipArchive();

            if ($zip->open($filePath) !== true) {
                throw new RuntimeException('Invalid or corrupted DOCX file.');
            }

            $validDocx = (
                $zip->locateName('[Content_Types].xml') !== false &&
                $zip->locateName('word/document.xml') !== false
            );

            $zip->close();

            if (!$validDocx) {
                throw new RuntimeException('Invalid DOCX document structure.');
            }

            $document = IOFactory::load($filePath);

            $text = '';

            foreach ($document->getSections() as $section) {
                $text .= $this->extractElements($section->getElements());
            }

        } elseif ($extension === 'doc') {

            throw new RuntimeException(
                'Legacy DOC format is not supported by the current PHPWord extractor. Please convert the file to DOCX or PDF.'
            );

        } else {

            throw new RuntimeException('Unsupported resume file format.');
        }

        $text = trim($text);

        if ($text === '') {
            throw new RuntimeException(
                'No readable text found in the resume. The document may be scanned or empty.'
            );
        }

        return $text;
    }


    private function extractElements(array $elements): string
    {
        $text = '';

        foreach ($elements as $element) {

            if (method_exists($element, 'getText')) {
                $value = $element->getText();

                if (is_string($value)) {
                    $text .= $value . "\n";
                }
            }

            foreach (['getElements', 'getRows', 'getCells'] as $method) {

                if (method_exists($element, $method)) {

                    $children = $element->$method();

                    if (is_iterable($children)) {
                        $text .= $this->extractElements(
                            is_array($children) ? $children : iterator_to_array($children)
                        );
                    }
                }
            }
        }

        return $text;
    }
}