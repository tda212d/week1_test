class Recipe {
    String imgLabel; // Label for the image
    String imageUrl; // URL of the image

    Recipe(this.imageUrl,this.imgLabel );

    static List<Recipe> samples =
    [
      Recipe('assets/images/2358.jpeg', 'Thai-style fishcakes with sweet and sour cucumber pickle'),
      Recipe('assets/images/2768.jpeg', 'Thai-style corn cakes with pickled cucumbers'),
      Recipe('assets/images/200304_Olive_PadThai-ebe0f22-scaled.jpeg', 'Pad Thai'),
      Recipe('assets/images/Vegan-jackfruit-massaman-curry-V2-29c66ff-scaled.jpeg', 'Jackfruit massaman curry'),
    ];
    
}