#!/usr/bin/env python3
# License: GPLv3
# Credits: Felipe Facundes

"""
This Python script provides a graphical user interface (GUI) for extracting and compressing files using the PyQt6 library. 
It allows users to manage various compressed file formats easily, offering options for password protection and different compression types.

Key Features:
1. File Extraction: Supports a wide range of formats including tar, zip, rar, and more, with the ability to handle password-protected files.
2. File Compression: Users can compress files and folders into formats such as zip, 7z, and tar, with options for password protection.
3. Graphical User Interface: Utilizes PyQt6 to create an interactive GUI for file selection, password input, and displaying output messages.
4. Real-time Output Display: The output of extraction and compression processes is shown in a dedicated output window, allowing users 
   to monitor progress and results.
5. Error Handling: Provides user feedback through message boxes for unsupported file types, successful operations, and errors during 
   extraction or compression.

This script is a comprehensive tool for users needing to manage compressed files efficiently while providing a user-friendly and interactive experience.

Dependencies:
1. 'PyQt6' - Third-party library for creating the GUI (install via pip).
2. 'subprocess' - Native library for running shell commands (no installation needed).
3. 'os' - Native library for interacting with the operating system (no installation needed).
4. 'sys' - Native library for system-specific parameters and functions (no installation needed).

Installation of Dependencies:
- Install 'PyQt6' using pip:

  pip install PyQt6
"""

import sys
import os
import subprocess
from PyQt6.QtWidgets import QApplication, QFileDialog, QMessageBox, QInputDialog, QVBoxLayout, QWidget, QTextEdit, QLineEdit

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

def extract(file, folder, output_window, password=None):
    # argv lists only, never a shell string: file names and passwords
    # are data, not code (see archive_tools.py).
    argv, stdout_path = extract_command(file, folder, password)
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

def compress_file(file, output_window, compression_type):
    commands, cleanup = compress_file_commands(file, compression_type)
    if commands is None:
        QMessageBox.critical(None, "Error", "Invalid compression type!")
        return
    returncode, output = 0, ""
    for argv in commands:
        returncode, chunk = run_streaming(argv, output_window)
        output += chunk
        if returncode != 0:
            break
    for path in cleanup:
        if os.path.exists(path):
            os.remove(path)
    folder = os.path.dirname(os.path.abspath(file))
    with open(os.path.join(folder, "compression_output.txt"), "w") as log:
        log.write(output)
    if returncode == 0:
        QMessageBox.information(None, "Success", "File compressed successfully!")
    else:
        QMessageBox.critical(None, "Error", "An error occurred during compression!")

def compress_folder(folder, output_window, compression_type):
    commands, cwd, cleanup = compress_folder_commands(folder, compression_type)
    if commands is None:
        QMessageBox.critical(None, "Error", "Invalid compression type!")
        return
    returncode, output = 0, ""
    for argv in commands:
        returncode, chunk = run_streaming(argv, output_window, cwd=cwd)
        output += chunk
        if returncode != 0:
            break
    for path in cleanup:
        if os.path.exists(path):
            os.remove(path)
    with open(os.path.join(folder, "compression_output.txt"), "w") as log:
        log.write(output)
    if returncode == 0:
        QMessageBox.information(None, "Success", "Folder compressed successfully!")
    else:
        QMessageBox.critical(None, "Error", "An error occurred during compression!")

def compress_dialog():
    compression_type, _ = QInputDialog.getItem(None, "Choose a compression type", "Compression Type", ["zip", "zst", "7z", "rar", "tar.gz", "tar.xz", "tar.zst", "tar"])
    option, _ = QInputDialog.getItem(None, "Choose an option", "Option", ["Compress file", "Compress folder"])

    if option == "Compress file":
        file, _ = QFileDialog.getOpenFileName(None, "Choose a file to compress", "", "")
        if not file:
            sys.exit(0)

        output_window = OutputWindow()
        output_window.show()

        compress_file(file, output_window, compression_type)
    elif option == "Compress folder":
        folder = QFileDialog.getExistingDirectory(None, "Choose a folder to compress", "")
        if not folder:
            sys.exit(0)

        output_window = OutputWindow()
        output_window.show()

        compress_folder(folder, output_window, compression_type)

def extract_dialog():
    while True:
        options = [
            "Extract here",
            "Extract to a folder",
            "Create a compressed file"
        ]
        option, _ = QInputDialog.getItem(None, "Choose an option", "Option", options)

        if option == "Extract here":
            file, _ = QFileDialog.getOpenFileName(None, "Choose a compressed file", "", "")
            if not file:
                sys.exit(0)

            folder = os.path.dirname(file)
            output_window = OutputWindow()
            output_window.show()

            password, ok = QInputDialog.getText(None, "Enter Password", "Please enter the password:", QLineEdit.EchoMode.Password)
            if not ok:
                sys.exit(0)

            password = password.strip()

            extract(file, folder, output_window, password)
        elif option == "Extract to a folder":
            file, _ = QFileDialog.getOpenFileName(None, "Choose a compressed file", "", "")
            if not file:
                sys.exit(0)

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
        elif option == "Create a compressed file":
            compress_dialog()

        answer = QMessageBox.question(None, "Continue", "Do you want to continue?",
                                      QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No)
        if answer == QMessageBox.StandardButton.No:
            sys.exit(0)

def main():
    app = QApplication(sys.argv)
    extract_dialog()
    sys.exit(app.exec())

if __name__ == "__main__":
    main()
