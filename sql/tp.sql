#------------------------------------------------------------
#        Script MySQL.
#------------------------------------------------------------


#------------------------------------------------------------
# Table: salarie
#------------------------------------------------------------

CREATE TABLE salarie(
        numsal         int (11) Auto_increment  NOT NULL ,
        nomsal         Varchar (25) ,
        prenomsal      Varchar (25) ,
        date_embauche  Date ,
        genre          Varchar (25) ,
        date_naissance Date ,
        num_poste      Int ,
        PRIMARY KEY (numsal )
)ENGINE=InnoDB;


#------------------------------------------------------------
# Table: competences
#------------------------------------------------------------

CREATE TABLE competences(
        id_competence  int (11) Auto_increment  NOT NULL ,
        int_competence Varchar (25) ,
        code_niv       Int ,
        PRIMARY KEY (id_competence )
)ENGINE=InnoDB;


#------------------------------------------------------------
# Table: poste
#------------------------------------------------------------

CREATE TABLE poste(
        desigposte Varchar (25) ,
        num_poste  int (11) Auto_increment  NOT NULL ,
        PRIMARY KEY (num_poste )
)ENGINE=InnoDB;


#------------------------------------------------------------
# Table: niveau_comp
#------------------------------------------------------------

CREATE TABLE niveau_comp(
        code_niv int (11) Auto_increment  NOT NULL ,
        designiv Varchar (25) ,
        PRIMARY KEY (code_niv )
)ENGINE=InnoDB;


#------------------------------------------------------------
# Table: posseder
#------------------------------------------------------------

CREATE TABLE posseder(
        numsal        Int NOT NULL ,
        id_competence Int NOT NULL ,
        PRIMARY KEY (numsal ,id_competence )
)ENGINE=InnoDB;

ALTER TABLE salarie ADD CONSTRAINT FK_salarie_num_poste FOREIGN KEY (num_poste) REFERENCES poste(num_poste);
ALTER TABLE competences ADD CONSTRAINT FK_competences_code_niv FOREIGN KEY (code_niv) REFERENCES niveau_comp(code_niv);
ALTER TABLE posseder ADD CONSTRAINT FK_posseder_numsal FOREIGN KEY (numsal) REFERENCES salarie(numsal);
ALTER TABLE posseder ADD CONSTRAINT FK_posseder_id_competence FOREIGN KEY (id_competence) REFERENCES competences(id_competence);
