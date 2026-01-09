/*
    note du dev
    ce n'est pas la même syntaxe qu'en pl/sql oracle
    pas de package donc bien s'organiser
*/

/*
    ====================================================================================================================

        newsletter

    ====================================================================================================================
*/

create or replace procedure create_newsletter_sub(in pnlsemail varchar(255), in pnlsfirstname varchar(50), in pnlslastname varchar(50) )

begin
    insert into newsletter_subscriber (nls_email, nls_first_name, nls_last_name)
    values (pnlsemail, pnlsfirstname, pnlslastname );
end;

create or replace procedure delete_newsletter_sub(in pnlsemail varchar(255))

begin
    delete from newsletter_subscriber where nls_email = pnlsemail;
end;

commit;

/*
    ====================================================================================================================

        basic

    ====================================================================================================================
*/
create or replace procedure create_new_user(
    pvolemail varchar(255),
    pvollastname varchar(50),
    pvolfirstname varchar(50),
    pvoldateofbirth date,
    pvolpassword varchar(255),
    pvolphone varchar(20),
    pvolgender int
)
begin
    insert into volunteer (vol_email, vol_last_name, vol_first_name, vol_date_of_birth, vol_password, vol_phone, gen_id)
    values (
               pvolemail,
               pvollastname,
               pvolfirstname,
               pvoldateofbirth,
               pvolpassword,
               pvolphone,
               pvolgender
           );
end;

/*
    ====================================================================================================================

        mission

    ====================================================================================================================
*/

/*
permet de créer une mission ainsi que d'y associer du materiel, des médias et des bénévoles.
la mission est créée dans l'état 'en cours' (il faut que cet état soit présent dans la table 'status' pour que la procédure fonctionne, quel que soit son id).
pmesids a la forme → [{med_id : int}]
pequid a la forme → [{equ_id : int, mis_equ_quantity : int}]
pvolunteer a la forme → [{vol_id : int, rol_id : int}]
lien vers la doc de php pour la gestion des jsons : https://www.php.net/manual/fr/book.json.php
*/

create or replace procedure create_mission(in pmisname varchar(100), in pmismaxvolunteer int, in pcatid int, in pequ json, in pmedids json, in pvolunteer json)

begin

    declare vmisid int;
    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    insert into mission (mis_name, mis_max_volunteer, sta_id, cat_id)
    values (pmisname, pmismaxvolunteer, (select s.sta_id from status s where s.sta_name = 'en cours'), pcatid );

    set vmisid = last_insert_id();

    insert into mission_equipment (mis_id, equ_id, mis_equ_quantity)
    select vmisid, pe.equ_id, pe.mis_equ_quantity
    from
        json_table(pequ,
                   '$[*]' columns(
                       equ_id int path '$.equ_id',
                       mis_equ_quantity int path '$.equ_quantity'
                       )
        ) as pe;

    update equipment e
        join json_table(pequ,
                        '$[*]' columns(
                            equ_id int path '$.equ_id',
                            mis_equ_quantity int path '$.equ_quantity'
                            )
             ) as pe
        on e.equ_id = pe.equ_id
    set e.equ_stock = e.equ_stock - pe.mis_equ_quantity
    where e.equ_id = pe.mis_equ_quantity;  -- permet d'éviter un warning de phpstorm, redondant avec la clause on

    insert into mission_media (mis_id, med_id)
    select vmisid, pm.med_id
    from
        json_table(
                pmedids,
                '$[*]' columns(
                    med_id int path '$.med_id'
                    )
        ) pm;

    insert into mission_volunteer (mis_id, vol_id, rol_id)
    select vmisid, pv.vol_id, pv.rol_id
    from
        json_table(
                pvolunteer,
                '$[*]' columns(
                    vol_id int path '$.vol_id',
                    rol_id int path '$.rol_id'
                    )
        ) pv;

    commit;

end;

/*
permet de définir une mission comme étant terminée. le materiel utilisé par la mission est restitué.
la mission doit exister et être en cours sinon une erreur sera renvoyée.
les statuts 'en cours' et 'terminé' doivent être présent dans la table 'status'.
*/

create or replace procedure validate_mission(in pmisid int)

begin

    declare vmisstatus varchar(30);
    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    set vmisstatus = (select s.sta_name from mission m inner join status s on m.sta_id = s.sta_id where m.mis_id = pmisid);

    if vmisstatus is null then
        signal sqlstate '45000' set message_text = 'la mission n''existe pas';
    end if;

    if vmisstatus != 'en cours' then
        signal sqlstate '45000' set message_text = 'la mission n''est pas en cours';
    end if;

    update mission
    set sta_id = (select s.sta_id from status s where s.sta_name = 'terminé')
    where mis_id = pmisid;

    update equipment e
        join mission_equipment me on e.equ_id = me.equ_id
    set e.equ_stock = e.equ_stock + me.mis_equ_quantity
    where me.mis_id = pmisid;

    commit;

end;

/*
permet de définir une mission comme étant annulée. le materiel utilisé par la mission est restitué.
la mission doit exister et être en cours sinon une erreur sera renvoyée.
les statuts 'en cours' et 'annulé' doivent être présent dans la table 'status'.
*/

create or replace procedure cancel_mission(in pmisid int)

begin

    declare vmisstatus varchar(30);
    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    set vmisstatus = (select s.sta_name from mission m inner join status s on m.sta_id = s.sta_id where m.mis_id = pmisid);

    if vmisstatus is null then
        signal sqlstate '45000' set message_text = 'la mission n''existe pas';
    end if;

    if vmisstatus != 'en cours' then
        signal sqlstate '45000' set message_text = 'la mission n''est pas en cours';
    end if;

    update mission
    set sta_id = (select s.sta_id from status s where s.sta_name = 'annulé')
    where mis_id = pmisid;

    update equipment e
        join mission_equipment me on e.equ_id = me.equ_id
    set e.equ_stock = e.equ_stock + me.mis_equ_quantity
    where me.mis_id = pmisid;

    commit;

end;

/*
permet de mettre à jour une mission. tous les paramètres sont obligatoires, mais en mettre un à
null permet de ne pas changer la colonne concernée.
ne permets pas de changer le materiel, les medias ou les bénévoles associés.
*/

create or replace procedure update_mission(in pmisid int, in pmisname varchar(100), in pmiscreatedat datetime, in pmismaxvolunteer int, in pstaid int, in pcatid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    update mission
    set
        mis_name = coalesce(pmisname, mis_name),
        mis_created_at = coalesce(pmiscreatedat, mis_created_at),
        mis_max_volunteer = coalesce(pmismaxvolunteer, mis_max_volunteer),
        sta_id = coalesce(pstaid, sta_id),
        cat_id = coalesce(pcatid, cat_id)
    where mis_id = pmisid;

    commit;

end;

/*
permet d'ajouter, de modifier ou supprimer l'association entre un materiel et une mission.
la quantité ne peut pas être négative.
une quantité null ou de 0 supprime l'association.
*/

create or replace procedure update_mission_materiel(in pmisid int, in pequid int, in pmiseququantity int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    if pmiseququantity < 0 then
        signal sqlstate '45000' set message_text = 'la quantité ne peut pas être négative';
    end if;

    if pmiseququantity = 0 or pmiseququantity is null then
        update equipment
        set equ_stock = equ_stock + coalesce((select mis_equ_quantity from mission_equipment where equ_id = pequid and mis_id = pmisid), 0)
        where equ_id = pequid;
        delete from mission_equipment where mis_id = pmisid and equ_id = pequid;
    end if;

    if pequid <> 0 then

        update equipment set equ_stock = equ_stock + (select mis_equ_quantity from mission_equipment where equ_id = pequid and mis_id = pmisid) - pmiseququantity where equ_id = pequid;

        insert into mission_equipment (mis_id, equ_id, mis_equ_quantity)
        values (pmisid, pequid, pmiseququantity)
        on duplicate key update mis_equ_quantity = coalesce(pmiseququantity, mis_equ_quantity);


    end if;

    commit;

end;

/*
permet d'associer un média à une mission.
*/

create or replace procedure add_mission_media(in pmisid int, in pmedid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    insert ignore into mission_media (mis_id, med_id) values (pmisid, pmedid);

    commit;

end;

/*
permet de dissocier un média d'une mission.
*/

create or replace procedure remove_mission_media(in pmisid int, in pmedid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    delete from mission_media where mis_id = pmisid and med_id = pmedid;

    commit;

end;

/*
permet d'ajouter, de modifier ou supprimer l'association entre un bénévole et une mission.
mettre la date ou le rôle à null permet de ne pas les modifier
un rôle inférieur ou égal à 0 supprime l'association.
*/

create or replace procedure update_mission_participants(in pmisid int, in pvolid int, in pmisvoldate date, in prolid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    if prolid <= 0 then
        delete from mission_volunteer where mis_id = pmisid and vol_id = pvolid;
    end if;

    if prolid > 0 then
        insert into mission_volunteer (mis_id, vol_id, mis_vol_date, rol_id)
        values (pmisid, pvolid, coalesce(pmisvoldate, now()), prolid)
        on duplicate key update mis_vol_date = coalesce(pmisvoldate, mis_vol_date), rol_id = coalesce(prolid, rol_id);
    end if;

    commit;

end;

/*
    ====================================================================================================================

        événement

    ====================================================================================================================
*/

/*
permet de créer un évènement ainsi que d'y associer des missions, et des bénévoles.
l'évènement est créé dans l'état 'en cours' (il faut que cet état soit présent dans la table 'status' pour que la procédure fonctionne, quel que soit son id).
pmisids a la forme → [{mis_id : int}]
pvolunteer a la forme → [{vol_id : int, rol_id : int}]
lien vers la doc de php pour la gestion des jsons : https://www.php.net/manual/fr/book.json.php
*/

create or replace procedure create_event(in pevtname varchar(100), in pevtdate date, in pevpid int, in pmisids json, in pvolunteer json)

begin

    declare vevtid int;

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    if pevtdate < now() then
        signal sqlstate '45000' set message_text = 'la date d''un évènement ne peut pas être dans le passé';
    end if;

    insert into event (evt_name, evt_date, sta_id, evp_id)
    values (pevtname, pevtdate, (select s.sta_id from status s where s.sta_name = 'en cours'), pevpid );

    set vevtid = last_insert_id();

    insert into event_mission (evt_id, mis_id)
    select vevtid, pm.mis_id
    from
        json_table(
                pmisids,
                '$[*]' columns(
                    mis_id int path '$.mis_id'
                    )
        ) pm;

    insert into event_volunteer (evt_id, vol_id, rol_id)
    select vevtid, pv.vol_id, pv.rol_id
    from
        json_table(
                pvolunteer,
                '$[*]' columns(
                    vol_id int path '$.vol_id',
                    rol_id int path '$.rol_id'
                    )
        ) pv;

    commit;

end;

/*
permet de définir un évènement comme étant terminé.
l'évènement doit exister et être en cours sinon une erreur sera renvoyée.
les statuts 'en cours' et 'terminé' doivent être présent dans la table 'status'.
*/

create or replace procedure validate_event(in pevtid int)

begin

    declare vevtstatus varchar(30);
    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    set vevtstatus = (select s.sta_name from event e inner join status s on e.sta_id = s.sta_id where e.evt_id = pevtid);

    if vevtstatus is null then
        signal sqlstate '45000' set message_text = 'l''évènement n''existe pas';
    end if;

    if vevtstatus != 'en cours' then
        signal sqlstate '45000' set message_text = 'l''évènement n''est pas en cours';
    end if;

    update event
    set sta_id = (select s.sta_id from status s where s.sta_name = 'terminé')
    where evt_id = pevtid;

    commit;

end;

/*
permet de définir un évènement comme étant annulé.
l'évènement doit exister et être en cours sinon une erreur sera renvoyée.
les statuts 'en cours' et 'annulé' doivent être présent dans la table 'status'.
*/

create or replace procedure cancel_event(in pevtid int)

begin

    declare vevtstatus varchar(30);
    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    set vevtstatus = (select s.sta_name from event e inner join status s on e.sta_id = s.sta_id where e.evt_id = pevtid);

    if vevtstatus is null then
        signal sqlstate '45000' set message_text = 'l''évènement n''existe pas';
    end if;

    if vevtstatus != 'en cours' then
        signal sqlstate '45000' set message_text = 'l''évènement n''est pas en cours';
    end if;

    update event
    set sta_id = (select s.sta_id from status s where s.sta_name = 'annulé')
    where evt_id = pevtid;

    commit;

end;



/*
permet de mettre à jour un évènement. tous les paramètres sont obligatoires, mais en mettre un à
null permet de ne pas changer la colonne concernée.
ne permets pas de changer les missions ou les bénévoles associés.
*/

create or replace procedure update_event(in pevtid int, in pevtname varchar(100), in pevtdate date, in pstaid int, in pevpid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    update event
    set
        evt_name = coalesce(pevtname, evt_name),
        evt_date = coalesce(pevtdate, evt_date),
        sta_id = coalesce(pstaid, sta_id),
        evp_id = coalesce(pevpid, evp_id)
    where evt_id = pevtid;

    commit;

end;

/*
permet d'associer une mission à un évènement.
*/

create or replace procedure add_event_mission(in pevtid int, in pmisid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    insert ignore into event_mission (evt_id, mis_id) values (pevtid, pmisid);

    commit;

end;

/*
permet de dissocier une mission d'un évènement.
*/

create or replace procedure remove_event_mission(in pevtid int, in pmisid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    delete from event_mission where evt_id = pevtid and mis_id = pmisid;

    commit;

end;

/*
permet d'ajouter, de modifier ou supprimer l'association entre un bénévole et un évènement.
mettre la date ou le rôle à null permet de ne pas les modifier
un rôle inférieur ou égal à 0 supprime l'association.
*/

create or replace procedure update_event_participants(in pevtid int, in pvolid int, in pevtvoldate date, in prolid int)

begin

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    if prolid <= 0 then
        delete from event_volunteer where evt_id = pevtid and vol_id = pvolid;
    end if;

    if prolid > 0 then
        insert into event_volunteer (evt_id, vol_id, evt_vol_date, rol_id)
        values (pevtid, pvolid, coalesce(pevtvoldate, now()), prolid)
        on duplicate key update evt_vol_date = coalesce(pevtvoldate, evt_vol_date), rol_id = coalesce(prolid, rol_id);
    end if;

    commit;

end;

/*
    ====================================================================================================================

        donation

    ====================================================================================================================
*/

/*
permet de créer une donation en normalisant les noms (trim+lower+nullif), vérifiant/créant l'organisme si nécessaire,
vérifiant/créant l'acteur_externe (particulier ou organisme), en signalant une erreur si les deux noms sont vides,
et en insérant la donation dans une transaction atomique.
*/

create or replace procedure create_donation(
    in pdonamount int,
    in pdondate date,
    in pdondescription text,
    in pthpname varchar(100),
    in porgname varchar(100)
)

begin
    declare vthpname varchar(100);
    declare vorgname varchar(100);
    declare vorgid int;
    declare vthpid int;

    declare exit handler for sqlexception
        begin
            rollback;
            resignal;
        end;

    start transaction;

    -- normalisation : trim + lower ; convertir chaîne vide en null
    set vthpname = nullif(lower(trim(pthpname)), '');
    set vorgname = nullif(lower(trim(porgname)), '');

    -- validation métier
    if vthpname is null or vorgname is null then
        signal sqlstate '45000' set message_text = 'un nom d\'acteur ou d\'organisme doit être fourni';
    end if;

    if pdonamount is null or pdonamount <= 0 then
        signal sqlstate '45000' set message_text = 'le montant doit être supérieur à 0';
    end if;

    -- si organisme fourni : rechercher ou créer l'organisme, puis rechercher/créer un acteur_externe lié
    if vorgname is not null then
        select org_id into vorgid
        from organization
        where lower(trim(org_name)) = vorgname
        limit 1;

        if vorgid is null then
            insert into organization (org_name) values (porgname);
            set vorgid = last_insert_id();
        end if;

        select thp_id into vthpid
        from third_party
        where org_id = vorgid and (thp_name is null or thp_name = '')
        limit 1;

        if vthpid is null then
            insert into third_party (thp_name, org_id) values (null, vorgid);
            set vthpid = last_insert_id();
        end if;

    else
        -- particulier : rechercher ou créer un acteur_externe sans organisme
        select thp_id into vthpid
        from third_party
        where lower(trim(thp_name)) = vthpname and org_id is null
        limit 1;

        if vthpname is null then
            insert into third_party (thp_name, org_id) values (pthpname, null);
            set vthpid = last_insert_id();
        end if;
    end if;

    -- insertion de la donation
    insert into donation (don_amount, don_date, don_description, thp_id)
    values (pdonamount, pdondate, pdondescription, vthpid);

    commit;

end;
