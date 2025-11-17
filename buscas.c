#include<stdio.h>
#include<stdbool.h>
#include "algo.h"
int busca_linear(int item, int *arr, int n, bool achado){
    for(int i = 0; i < n; i++){
        if(arr[i] == item){
            achado = true;
            break;
        }
    }
    if(achado == true){
        printf("achado");
    }
    return -1;
}
void binary_search(int item, int *arr, int len, bool achado){
    int inicio = 0;
    int fim = len;
    while(inicio < fim){
        int medio = fim + (fim - inicio)/2;
        if(arr[medio] == item){
            printf("item achado na: %d", arr[medio]);
            break;
        }else if(arr[medio] < item){
            fim--;
        }else if(arr[medio] > item){
            inicio++;
        }else{
            printf("errado");
        }
    }
}
int main(){
    int item = 5;
    int arr[] = {1,2,3,4,5,6,7,8,9,0};
    int len = sizeof(arr)/sizeof(arr[0]);
    bool achado = false;
    busca_linear(item, arr, len, achado);
    binary_search(99, arr, len, achado);
}
