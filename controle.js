//----------- La fonction «espace» retourne le nombre d’espace dans une chaine ch passé en paramètre.  -----
function espace(ch) {
  let nbEsp = 0;
  for (let i = 0; i < ch.length; i++) {
    if (ch[i] == " ") {
      nbEsp++;
    }
  }
  return nbEsp;
}
function DateS() {
  d = new Date();
  j = d.getDate();
  m = d.getMonth() + 1;
  a = d.getFullYear();
  ch = "on est le" + j + "/" + m + "/" + a;
  gg = document.getElementById("outDate");
  gg.innerHTML = ch;
  gg.style.color = "red";
}
function verif_1() {
  ff = true;
  document.getElementById("dep").value;
  if (
    !(
      alpha(dep) ||
      dep != 0 ||
      dep < 31 ||
      dep[0] == dep[0].toUpperCase() ||
      espace(dep) < 2
    )
  ) {
    ff = false;
  }
  document.getElementById("des").value;
  if ((des = dep)) {
    ff = false;
  }
  document.getElementById("date").value;
  if (!(date >= new Date())) {
    ff = false;
  }
}
function valeur() {
  document.getElementById("out").value = document.getElementById("range").value;
}
function active() {
  document.getElementById("nbp").disabled = false;
}
function alpha(ch) {
  i = 0;
  test = true;
  ch = ch.toUpperCase();
  while (test && i < ch.length) {
    if ((ch[i] >= "A" && ch[i] <= "Z") || ch[i] == " ") {
      i++;
    } else {
      test = false;
    }
  }
  return test;
}
