import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final String title;

  const HomePage({super.key, required this.title});

  @override
  State<HomePage> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage>{
  bool isOn = true;

  Map<String, bool>groceries = {
    "Banane": false,
    "Oeufs": false,
    "Pates": false,
    "Beurre": false,
    "Poulet": false,
    "Mayonnaise": false,
    "Céréales": false,
    "Quinoa": false,
    "Café": false,
    "Ail": false,
    "Persil": false,
    "Courgettes": false,
    "Pain": false,
    "Pizza": false,
    "Poisson": false,
    "Patates": false,
    "Frites": false,
    "Fromage": false,
  };
  Map<String, bool>fruits = {
    "Banane": false,
    "Pomme": false,
    "Orange": false,
    "Clémentine": false,
    "Prune": false,
    "Poire": false,
    "Meulon": false,
    "Abricot": false,
    "Nectarine": false,
    "Cerise": false,
};
  Map<String, bool>legumes = {
    "Patate": false,
    "Choux_fleur": false,
    "Carotte": false,
    "Courgette": false,
    "Harico": false,
    "Comconbre": false,
    "Tomata": false,
    "Lentille": false,
    "Petit_poid": false,
    "Flageolet": false,
    "Mais": false,
    "Poireaux": false,
    "Artichaut": false,
  };
  Map<String, bool>fromages = {
    "Chèvres": false,
    "Bleu": false,
    "Emental": false,
    "Camenber": false,
    "Comté": false,
    "Brie": false,
    "Vache_qui_rie": false,
    "Roquefort": false,
    "Laguiole": false,
    "Mimollette": false,
    "Abondance": false,
    "Beaufort": false,
    "Beurre": false,
    "Lait": false,
    "Crèmes_dessert": false,
  };
  Map<String, bool>viandes = {
    "Cote_de_porc": false,
    "Chipolata": false,
    "Rouelle": false,
    "Jambon": false,
    "Merguez": false,
    "Cuisse_de_poulet": false,
    "Gigot": false,
    "Boudin": false,
    "Roti": false,
    "Steak_haché": false,
    "Poulet": false,
    "Nuggets": false,
    "Saucisson": false,
    "Burger": false,
  };
  Map<String, bool>poissons = {
    "Cabilleau": false,
    "Saumon": false,
    "Maquereaux": false,
    "Sardine": false,
    "Colin": false,
    "Rouget": false,
    "Calmard": false,
    "Moules": false,
    "Anchois": false,
    "Anguille": false,
    "Crabe": false,
    "Homard": false,
    "Crevette": false,
    "Raie": false,
    "Truite": false,
  };
  Map<String, bool>autres = {
    "Pain": false,
    "Biscotte": false,
    "Petit_dej": false,
    "Gateaux": false,
    "Chocolat": false,
    "Mayo": false,
    "Moutarde": false,
    "Pate": false,
    "Riz": false,
    "Semoule": false,
    "Huile": false,
    "Vinaigre": false,
    "Boite_titi": false,
    "Savon": false,
    "Dentifrice": false,
    "Liquide_vaisselle": false,
    "P_Q": false,
    "Essui_tout": false,
    "Ménage": false,
    "Boissons": false,
    "Pizza": false,
    "Frite": false,
  };


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mes courses:",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.scrim,
      ),
      backgroundColor: isOn ? Colors.white54 : Colors.blueGrey.shade500,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Switch(
                    value: isOn,
                    onChanged: (newBool) {
                      setState(() {
                        isOn = newBool;
                      });
                    },
                  activeColor: Colors.white70,
                  activeTrackColor: Colors.black54,
                  inactiveThumbColor: Colors.black,
                  inactiveTrackColor: Colors.white70,
                ),
              ],
            ),
            Divider(
              color: Colors.indigo,
              height: 40,
              thickness: 4,
            ),
            Text("Les légumes: ",
              style: TextStyle(
                  color: Colors.teal.shade100,
                  fontSize: 30,
                  fontWeight: FontWeight.bold
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: legumes.keys.map((key) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(key,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                      ),
                    ),
                    Text(legumes[key]! ? "Dans le Panier" : "A acheter",
                      style: TextStyle(
                        color: Colors.amber.shade600,
                        fontSize: 19,
                      ),
                    ),
                    Checkbox(
                      activeColor: Colors.red,
                      value: legumes[key],
                      onChanged: (b) {
                        setState(() {
                          legumes[key] = b ?? false ;
                          b = isOn;
                        });
                      },
                    ),
                  ],
                );
              }).toList(),
            ),
            Divider(
              color: Colors.indigo,
              height: 40,
              thickness: 4,
            ),
            Text("Les fruits: ",
              style: TextStyle(
                color: Colors.teal.shade100,
                fontSize: 30,
                fontWeight: FontWeight.bold
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: fruits.keys.map((key) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(key,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                      ),
                    ),
                    Text(fruits[key]! ? "Dans le Panier" : "A acheter",
                      style: TextStyle(
                        color: Colors.amber.shade600,
                        fontSize: 19,
                      ),
                    ),
                    Checkbox(
                      activeColor: Colors.red,
                      value: fruits[key],
                      onChanged: (b) {
                        setState(() {
                          fruits[key] = b ?? false ;
                          b = isOn;
                        });
                      },
                    ),
                  ],
                );
              }).toList(),
            ),
      Divider(
        color: Colors.indigo,
        height: 40,
        thickness: 4,
      ),
      Text("Les fromages: ",
        style: TextStyle(
            color: Colors.teal.shade100,
            fontSize: 30,
            fontWeight: FontWeight.bold
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: fromages.keys.map((key) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(key,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                ),
              ),
              Text(fromages[key]! ? "Dans le Panier" : "A acheter",
                style: TextStyle(
                  color: Colors.amber.shade600,
                  fontSize: 19,
                ),
              ),
              Checkbox(
                activeColor: Colors.red,
                value: fromages[key],
                onChanged: (b) {
                  setState(() {
                    fromages[key] = b ?? false ;
                    b = isOn;
                  });
                },
              ),
            ],
          );
        }).toList(),
        ),
      Divider(
        color: Colors.indigo,
        height: 40,
        thickness: 4,
      ),
      Text("Les viandes: ",
        style: TextStyle(
            color: Colors.teal.shade100,
            fontSize: 30,
            fontWeight: FontWeight.bold
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: viandes.keys.map((key) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(key,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                ),
              ),
              Text(viandes[key]! ? "Dans le Panier" : "A acheter",
                style: TextStyle(
                  color: Colors.amber.shade600,
                  fontSize: 19,
                ),
              ),
              Checkbox(
                activeColor: Colors.red,
                value: viandes[key],
                onChanged: (b) {
                  setState(() {
                    viandes[key] = b ?? false ;
                    b = isOn;
                  });
                },
              ),
            ],
          );
        }).toList(),
      ),
      Divider(
        color: Colors.indigo,
        height: 40,
        thickness: 4,
      ),
      Text("Les poissons: ",
        style: TextStyle(
            color: Colors.teal.shade100,
            fontSize: 30,
            fontWeight: FontWeight.bold
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: poissons.keys.map((key) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(key,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                ),
              ),
              Text(poissons[key]! ? "Dans le Panier" : "A acheter",
                style: TextStyle(
                  color: Colors.amber.shade600,
                  fontSize: 19,
                ),
              ),
              Checkbox(
                activeColor: Colors.red,
                value: poissons[key],
                onChanged: (b) {
                  setState(() {
                    poissons[key] = b ?? false ;
                    b = isOn;
                  });
                },
              ),
            ],
          );
        }).toList(),
      ),
      Divider(
        color: Colors.indigo,
        height: 40,
        thickness: 4,
      ),
      Text("Les Autres: ",
        style: TextStyle(
            color: Colors.teal.shade100,
            fontSize: 30,
            fontWeight: FontWeight.bold
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: autres.keys.map((key) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(key,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                ),
              ),
              Text(autres[key]! ? "Dans le Panier" : "A acheter",
                style: TextStyle(
                  color: Colors.amber.shade600,
                  fontSize: 19,
                ),
              ),
              Checkbox(
                activeColor: Colors.red,
                value: autres[key],
                onChanged: (b) {
                  setState(() {
                    autres[key] = b ?? false ;
                    b = isOn;
                  });
                },
              ),
            ],
          );
        }).toList(),
      ),
            Divider(
              color: Colors.indigo,
              height: 40,
              thickness: 4,
            ),
            Center(
              child: Text("Nabucodeoneother-_-2025-_-",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                ),
              ),
            ),

      ],
      ),
      ),
    );
  }
}

