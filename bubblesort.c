#include<stdio.h>

void bubblesort(int *arr, int len){
    int temp;
    for(int i = 0; i < len - 1; i++){
        for(int j = 0; j < len - 1 - i; j++){
            if(arr[j] > arr[j+1]){
                temp = arr[j];
                arr[j] = arr[j+1];
                arr[j+1] = temp;
            }
        }
    }
    for(int i = 0; i < len; i++){
        printf("%d\t", arr[i]);
    }
}
int main(){

    int arr[6] = {1,2,23,21,3,123};
    int len = sizeof(arr)/sizeof(arr[0]);
    bubblesort(arr, len);
}