#!/usr/bin/env python3
# License: GPLv3
# Credits: Felipe Facundes

"""
This Python script provides a graphical user interface for extracting various compressed file formats using PyQt6. 
Users can select a file to extract and choose whether to extract it in the current directory or a specified folder, 
with the option to create a new folder if desired. The script executes the appropriate extraction command based on 
the file extension and displays the output in a dedicated window. It also logs the extraction results to a text file 
and notifies the user of success or errors during the process.

Dependencies:
1. PyQt6 (third-party, install via pip)
2. subprocess (native, no installation needed)
3. os (native, no installation needed)
4. sys (native, no installation needed)

Installation of Dependencies:
- To install the third-party dependency, run the following command:

  pip install PyQt6
"""

import sys
import os
import subprocess
from archive_tools import extract_command, run_streaming
from PyQt6.QtWidgets import QApplication, QFileDialog, QMessageBox, QInputDialog, QVBoxLayout, QWidget, QTextEdit

class OutputWindow(QWidget):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("Extraction Output")
        self.layout = QVBoxLayout()
        self.text_edit = QTextEdit()
        self.text_edit.setReadOnly(True)
        self.layout.addWidget(self.text_edit)
        self.setLayout(self.layout)

    def append_output(self, text):
        self.text_edit.append(text)

def extract(file, folder, output_window):
    argv, stdout_path = extract_command(file, folder)
    if argv is None:
        QMessageBox.critical(None, "Error", "Unsupported file extension!")
        return
    returncode, output = run_streaming(argv, output_window,
                                       stdout_path=stdout_path)
    with open(os.path.join(folder, "extraction_output.txt"), "w") as log:
        log.write(output)
    if returncode == 0:
        QMessageBox.information(None, "Success", "File extracted successfully!")
    else:
        QMessageBox.critical(None, "Error", "An error occurred during extraction!")

def extract_dialog():
    while True:
        file, _ = QFileDialog.getOpenFileName(None, "Choose a compressed file", "", "")
        if not file:
            sys.exit(0)

        folder = os.path.dirname(file)
        option, _ = QInputDialog.getItem(None, "Choose an option", "Option", ["Extract here", "Extract to a folder"])

        if option == "Extract here":
            if folder == "":
                folder = os.getcwd()  # Set the current directory as the extraction folder if the file does not contain an absolute path

            output_window = OutputWindow()
            output_window.show()

            extract(file, folder, output_window)
        elif option == "Extract to a folder":
            answer = QMessageBox.question(None, "Create new folder?", "Do you want to create a new folder to extract the file?",
                                          QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No)

            if answer == QMessageBox.StandardButton.Yes:
                folder, _ = QFileDialog.getSaveFileName(None, "Choose the name and location of the new folder", "", "")
                os.makedirs(folder, exist_ok=True)
            else:
                folder = QFileDialog.getExistingDirectory(None, "Choose an existing folder", "")

            output_window = OutputWindow()
            output_window.show()

            extract(file, folder, output_window)

        answer = QMessageBox.question(None, "Extract Another File", "Do you want to extract another file?",
                                      QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No)
        if answer == QMessageBox.StandardButton.No:
            sys.exit(0)

def main():
    app = QApplication(sys.argv)
    extract_dialog()
    sys.exit(app.exec())

if __name__ == "__main__":
    main()
