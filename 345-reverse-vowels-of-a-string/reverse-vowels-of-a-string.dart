class Solution {
  String reverseVowels(String s) {
    List<String> arr = s.split('');
    String vowels = 'aeiouAEIOU';

    List<String> v = arr.where((c) => vowels.contains(c)).toList().reversed.toList();

    int j = 0;

    for (int i = 0; i < arr.length; i++) {
      if (vowels.contains(arr[i])) {
        arr[i] = v[j];
        j++;
      }
    }

    return arr.join('');
  }
}