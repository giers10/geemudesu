String gameID = "giers";

public void setup() {
  size(400, 240);
  initGamepad();
  saveStates(gameID);
  loadSave(gameID);
}

float ellipsex, ellipsey;

public void draw() {
  getUserInput();
  background(255);
  ellipsex+=LSTICK.x;
  ellipsey-=LSTICK.y;
  circle(width/2+ellipsex,height/2+ellipsey,10);
}


void loadSave(String gid){
  byte[] savedStates = loadBytes(dataPath("") + "/saves/" + gid + ".sav");
}

void saveStates(String gid){
  byte[] savebytes = new byte[1];
  saveBytes(dataPath("") + "/saves/" + gid + ".sav", savebytes);
}
