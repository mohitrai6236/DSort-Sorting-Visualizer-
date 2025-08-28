import std.stdio;
import std.algorithm;

void bubbleSort(int[] arr) {
    writeln("Bubble Sort steps:");
    bool swapped;
    do {
        swapped = false;
        for (int i = 0; i < arr.length - 1; i++) {
            if (arr[i] > arr[i + 1]) {
                swap(arr[i], arr[i + 1]);
                writeln(arr);
                swapped = true;
            }
        }
    } while (swapped);
}

void quickSort(int[] arr, int left, int right) {
    if (left >= right) return;
    int pivot = arr[(left + right) / 2];
    int i = left, j = right;
    while (i <= j) {
        while (arr[i] < pivot) i++;
        while (arr[j] > pivot) j--;
        if (i <= j) {
            swap(arr[i], arr[j]);
            i++;
            j--;
            writeln(arr);
        }
    }
    if (left < j) quickSort(arr, left, j);
    if (i < right) quickSort(arr, i, right);
}

void main() {
    int[] arr = [10, 5, 2, 8, 7];
    writeln("Original: ", arr);

    auto arr1 = arr.dup;
    bubbleSort(arr1);

    auto arr2 = arr.dup;
    writeln("Quick Sort steps:");
    quickSort(arr2, 0, arr2.length - 1);
}
