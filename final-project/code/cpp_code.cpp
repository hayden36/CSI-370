extern "C" void asmMain();

char _displayCell(unsigned char);
extern "C" void displayMessage(char*);

#include <iostream>
#include <iomanip>
#include <cctype>
#include <string>
using namespace std;

extern "C" int askForSquareNumber(char* player) { // kept as char* to only get the single byte of the player's team
	int choice = -1;
	do {
		cout << "Player " << *player << " enter number (1-9): ";
	} while (!(cin >> choice) || choice < 1 || choice > 9);

	return (choice - 1);
}

extern "C" void clearScreen() {
	cout << string(100, '\n');
}

extern "C" void displayBoard(char* boardState) {
	cout.width(5);
	cout << "+---+---+---+" << endl;
	cout << "| " << _displayCell(boardState[0]) << " | " << _displayCell(boardState[1]) << " | " << _displayCell(boardState[2]) << " | " << endl;
	cout << "+---+---+---+" << endl;
	cout << "| " << _displayCell(boardState[3]) << " | " << _displayCell(boardState[4]) << " | " << _displayCell(boardState[5]) << " | " << endl;
	cout << "+---+---+---+" << endl;
	cout << "| " << _displayCell(boardState[6]) << " | " << _displayCell(boardState[7]) << " | " << _displayCell(boardState[8]) << " | " << endl;
	cout << "+---+---+---+" << endl;
}

char _displayCell(unsigned char index) {
	return index == NULL ? 0x20 : index;
}

extern "C" void displayMessage(char* msg) {
	cout << msg << endl;
	return;
}

extern "C" void displayPlayerWinMessage(char* player) {
	cout << "Player " << *player << " has won!" << endl;
	return;
}

int main() {
	asmMain();
	return 0;
}