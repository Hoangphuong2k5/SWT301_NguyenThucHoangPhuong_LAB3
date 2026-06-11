package traltb.example;

interface Shape {
    void draw();
    void resize();
}

abstract class Square implements Shape {
    public void draw() {
        System.out.println("Drawing square");
    }
    
}
