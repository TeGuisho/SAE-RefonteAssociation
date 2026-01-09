
-- permet d'utiliser n'importe quel characters dans un varchar, emojis compris.
alter database nomdebase -- à remplacer par le nom que vous avez donné à votre base
    character set utf8mb4
    collate utf8mb4_unicode_ci;

create table country (
                         ctr_id int not null auto_increment primary key,
                         ctr_name varchar(100) unique
);

create table city (
                      cty_id int not null auto_increment primary key,
                      cty_name varchar(100),
                      cty_postal_code char(5) unique,

    -- //foreign

                      ctr_id int,

                      foreign key (ctr_id) references country(ctr_id) on delete set null
);

create table address (
                         adr_id int not null auto_increment primary key,
                         adr_name varchar(512),
    -- // foreign
                         cty_id int not null,
                         foreign key (cty_id) references city(cty_id)
);

create table profession (
                            prf_id int not null  auto_increment primary key,
                            prf_name varchar(100) unique
);

create table diet (
                      die_id int not null auto_increment primary key,
                      die_name varchar(75) unique
);

create table gender (
                        gen_id int not null auto_increment primary key,
                        gen_name varchar(20) not null unique
);

create table volunteer (
                           vol_id int auto_increment not null primary key,
                           vol_email varchar(255) not null unique,
                           vol_last_name varchar(50),
                           vol_first_name varchar(50),
                           vol_date_of_birth date,
                           vol_active bool default true,
                           vol_password varchar(255) not null,
                           vol_phone varchar(20) unique,
                           vol_created_at datetime default current_timestamp,
                           vol_updated_at datetime default current_timestamp on update current_timestamp,

    -- // foreign

                           adr_id int,
                           prf_id int,
                           gen_id int not null,

                           foreign key (adr_id) references address(adr_id) on delete set null,
                           foreign key (prf_id) references profession(prf_id) on delete set null,
                           foreign key (gen_id) references gender(gen_id)
);

create trigger trg_volunteer_check_date_of_birth_insert
    before insert on volunteer
    for each row
begin
    if new.vol_date_of_birth >= current_timestamp then
        signal sqlstate '45000'
            set message_text = 'date of birth must be in the past';
    end if;
end;

create trigger trg_volunteer_check_date_of_birth_update
    before update on volunteer
    for each row
begin
    if new.vol_date_of_birth >= current_timestamp then
        signal sqlstate '45000'
            set message_text = 'date of birth must be in the past';
    end if;
end;

create table volunteer_diet (
                                vol_id int not null,
                                die_id int not null,

                                primary key (vol_id, die_id),
                                foreign key (die_id) references diet(die_id) on delete cascade,
                                foreign key (vol_id) references volunteer(vol_id) on delete cascade
);



-- position : trésorier, président, animateur...
create table fage_position (
                               pos_id int auto_increment not null primary key,
                               pos_name varchar(50) unique,
                               pos_description text
);

-- association
create table volunteer_position (
                                    vol_id int not null,
                                    pos_id int not null,

                                    primary key (vol_id, pos_id),
                                    foreign key (vol_id) references volunteer(vol_id) on delete cascade ,
                                    foreign key (pos_id) references fage_position(pos_id)
);

create table skill (
                       skl_id int not null auto_increment primary key,
                       skl_name varchar(75) unique
);

-- association
create table volunteer_skill (
                                 vol_id int not null,
                                 skl_id int not null,

                                 primary key (vol_id, skl_id),
                                 foreign key (vol_id) references volunteer(vol_id) on delete cascade,
                                 foreign key (skl_id) references skill(skl_id) on delete cascade
);

/*
 =====================================================================================================================

      information mission

 =====================================================================================================================
*/

create table project (
                         prj_id int not null auto_increment primary key,
                         prj_name varchar(50),
                         prj_delivery_date date ,
                         prj_created_at datetime default current_timestamp,

                         constraint chk_project_creation_date_valid check(prj_delivery_date is null or prj_created_at <= prj_delivery_date)
);

create table status (
                        sta_id int not null auto_increment primary key,
                        sta_name varchar(30) unique
);

create table category (
                          cat_id int not null auto_increment primary key,
                          cat_name varchar(30) unique,
                          cat_description text
);

create table mission(
                        mis_id int not null auto_increment primary key,
                        mis_name varchar(100) not null,
                        mis_created_at datetime default current_timestamp,
                        mis_max_volunteer int,

    -- // foreign

                        sta_id int not null,
                        cat_id int,

                        foreign key (cat_id) references category(cat_id),
                        foreign key (sta_id) references status(sta_id)
);

create table project_mission (
                                 prj_id int not null,
                                 mis_id int not null,

    -- // foreign

                                 foreign key (prj_id) references project(prj_id),
                                 foreign key (mis_id) references mission(mis_id)
);

create table equipment_type (
                                eqt_id int not null auto_increment primary key,
                                eqt_name varchar(75)
);

create table equipment_brand(
                                eqb_id int not null auto_increment primary key,
                                eqb_name varchar(75) unique,
                                eqb_description text
);

create table equipment (
                           equ_id int not null auto_increment primary key,
                           equ_name varchar(75),
                           equ_stock int,

    -- // foreign

                           eqt_id int,
                           eqb_id int,

                           foreign key (eqb_id) references equipment_brand(eqb_id),
                           foreign key (eqt_id) references equipment_type(eqt_id),

                           constraint chk_equipment_equ_stock_positive check (equ_stock >= 0)
);

create table mission_equipment (
                                   mis_id int not null,
                                   equ_id int not null,
                                   mis_equ_quantity int not null,

                                   primary key (mis_id, equ_id),
                                   foreign key (mis_id) references mission(mis_id),
                                   foreign key (equ_id) references equipment(equ_id)
);

create table media_type (
                            met_id int not null auto_increment primary key,
                            met_name varchar(75) unique
);

create table media (
                       med_id int not null auto_increment primary key,
                       med_name varchar(255),
                       med_path varchar(2048),

    -- // foreign

                       met_id int not null,

                       foreign key (met_id) references media_type(met_id)
);

create table mission_media(
                              mis_id int not null,
                              med_id int not null,

                              primary key (mis_id, med_id),
                              foreign key (mis_id) references mission(mis_id),
                              foreign key (med_id) references media(med_id)
);

create table event_type (
                            evp_id int not null auto_increment primary key,
                            evp_name varchar(75) unique
);

create table event (
                       evt_id int not null auto_increment primary key,
                       evt_name varchar(100) not null,
                       evt_date date,

    -- // foreign

                       sta_id int not null,
                       evp_id int,

                       foreign key (sta_id) references status(sta_id),
                       foreign key (evp_id) references event_type(evp_id)
);


create table subvention(
                           sub_id int not null auto_increment primary key,
                           sub_amount int check ( sub_amount > 0 ),
                           sub_start_date date not null,
                           sub_end_date date, -- null si la subvention est un virement unique
                           sub_description text
);

create table mission_subvention(
                                   sub_id int not null,
                                   mis_id int not null,

                                   primary key (mis_id, sub_id),
                                   foreign key (mis_id) references mission(mis_id),
                                   foreign key (sub_id) references subvention(sub_id)
);

create table event_mission(
                              evt_id int not null,
                              mis_id int not null,

                              primary key (evt_id, mis_id),
                              foreign key (mis_id) references mission(mis_id),
                              foreign key (evt_id) references event(evt_id)
);

create table operation_role (
                                rol_id int not null auto_increment primary key,
                                rol_name varchar(75) unique
);

create table mission_volunteer (
                                   mis_id int not null,
                                   vol_id int not null,
                                   mis_vol_date date default current_timestamp,

                                   rol_id int not null,

                                   primary key (mis_id, vol_id),
                                   foreign key (mis_id) references mission(mis_id) on delete cascade,
                                   foreign key (vol_id) references volunteer(vol_id) on delete cascade,
                                   foreign key (rol_id) references operation_role(rol_id)
);

create table event_volunteer (
                                 evt_id int not null,
                                 vol_id int not null,
                                 evt_vol_date date default current_timestamp,

                                 rol_id int not null,

                                 primary key (evt_id, vol_id),
                                 foreign key (evt_id) references event(evt_id) on delete cascade,
                                 foreign key (vol_id) references volunteer(vol_id) on delete cascade,
                                 foreign key (rol_id) references operation_role(rol_id)

);

create table organization(
                             org_id int not null auto_increment primary key,
                             org_name varchar(100)
);

create table third_party (
                             thp_id int not null auto_increment primary key,
                             thp_name varchar(100),

    -- // foreign

                             org_id int,

                             foreign key (org_id) references organization(org_id)
);

create table donation(
                         don_id int not null auto_increment primary key,
                         don_amount int check ( don_amount > 0 ),
                         don_date date,
                         don_description text,

    -- // foreign

                         thp_id int not null,

                         foreign key (thp_id) references third_party(thp_id)
);


/*
 =====================================================================================================================

      rédacteur

 =====================================================================================================================
*/

create table page_category (
                               pgc_id int not null auto_increment primary key,
                               pgc_name varchar(75) not null
);

create table tag (
                     tag_id int not null primary key auto_increment,
                     tag_name varchar(50) unique not null
);

create table page (
                      pag_id int not null primary key auto_increment,
                      pag_name varchar(100),
                      pag_created_at datetime default current_timestamp,
                      pag_updated_at datetime default current_timestamp on update current_timestamp,

                      pgc_id int not null,

                      foreign key (pgc_id) references page_category(pgc_id)
);

create table page_tag(
                         pag_id int not null,
                         tag_id int not null,

                         primary key (pag_id, tag_id),
                         foreign key (pag_id) references page(pag_id),
                         foreign key (tag_id) references tag(tag_id)
);

create table author (
                        vol_id int not null,
                        pag_id int not null,

                        primary key (vol_id, pag_id),
                        foreign key (vol_id) references volunteer(vol_id),
                        foreign key (pag_id) references page(pag_id)
);



/*
 =====================================================================================================================

      formulaire de contact

 =====================================================================================================================
*/

create table contact_object (
                                con_id int not null primary key auto_increment,
                                con_name varchar (150) unique
);

create table contact_form (
                              cof_id int not null auto_increment primary key,
                              cof_content text,

    -- // foreign

                              con_id int not null,

                              foreign key (con_id) references contact_object(con_id)
);

/*
 =====================================================================================================================

      newsletter

 =====================================================================================================================
*/

create table newsletter_subscriber (
                                       nls_email varchar(255) not null primary key,
                                       nls_last_name varchar(50),
                                       nls_first_name varchar(50),
                                       nls_created_at datetime not null default current_timestamp
);

create table trace (
                       trc_id int not null primary key auto_increment,
                       trc_event_name varchar(100),
                       trc_table_name varchar(64),
                       trc_description text,
                       trc_date_trigger datetime default current_timestamp
);

commit;
