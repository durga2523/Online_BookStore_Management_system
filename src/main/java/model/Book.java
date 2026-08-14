package model;

public class Book {
    private int bookId;
    private String title;
    private String author;
    private String category;
    private String description;
    private String imageUrl;
    private double price;

    public Book() {}

    public Book(int bookId, String title, String author, String category,
                String description, String imageUrl, double price) {
        this.bookId = bookId;
        this.title = title;
        this.author = author;
        this.category = category;
        this.description = description;
        this.imageUrl = imageUrl;
        this.price = price;
    }

  
    public int getBookId() { 
    	return bookId; 
    	}
    public void setBookId(int bookId) { 
    	this.bookId = bookId; 
    	}
    public String getTitle() { 
    	return title; 
    	}
    public void setTitle(String title) {
    	this.title = title;
    	}
    public String getAuthor() { 
    	return author; 
    	}
    public void setAuthor(String author) { 
    	this.author = author; 
    	}
    public String getCategory() { 
    	return category; 
    	}
    public void setCategory(String category) { 
    	this.category = category; 
    	}
    public String getDescription() { 
    	return description; 
    	}
    public void setDescription(String description) {
    	this.description = description; 
    	}
    public String getImageUrl() {
    	return imageUrl; 
    	}
    public void setImageUrl(String imageUrl) {
    	this.imageUrl = imageUrl; 
    	}
    public double getPrice() {
    	return price; 
    	}
    public void setPrice(double price) { 
    	this.price = price; 
    	}
}
