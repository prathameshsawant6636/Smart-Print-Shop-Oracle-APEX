create or replace package ps_auth as
  procedure register_shop(p_shop_name varchar2, p_owner_name varchar2,
                          p_email varchar2, p_phone varchar2, p_password varchar2);
  function login(p_username varchar2, p_password varchar2) return boolean;
  procedure post_login;
end ps_auth;
/

create or replace package body ps_auth as

  function hash_pw(p_password varchar2, p_salt varchar2) return varchar2 is
    v_hash varchar2(64);
  begin
    for i in 1..5000 loop
      select rawtohex(standard_hash(v_hash || p_salt || p_password, 'SHA256'))
        into v_hash from dual;
    end loop;
    return v_hash;
  end;

  procedure register_shop(p_shop_name varchar2, p_owner_name varchar2,
                          p_email varchar2, p_phone varchar2, p_password varchar2) is
    v_salt   varchar2(64) := rawtohex(sys_guid());
    v_pwhash varchar2(64);
    v_id     number;
  begin
    if p_password is null or length(p_password) < 8 then
      raise_application_error(-20001, 'Password must be at least 8 characters long');
    end if;
    v_pwhash := hash_pw(p_password, v_salt);
    insert into ps_shops (shop_name, owner_name, email, phone,
                          password_salt, password_hash)
    values (p_shop_name, p_owner_name, lower(trim(p_email)), p_phone,
            v_salt, v_pwhash)
    returning shop_id into v_id;
    insert into ps_rates (shop_id, service_name, rate) values (v_id, 'B/W single side', 2);
    insert into ps_rates (shop_id, service_name, rate) values (v_id, 'Colour single side', 10);
  exception
    when dup_val_on_index then
      raise_application_error(-20002, 'An account with this email already exists');
  end;

  function login(p_username varchar2, p_password varchar2) return boolean is
    v_salt ps_shops.password_salt%type;
    v_hash ps_shops.password_hash%type;
  begin
    select password_salt, password_hash into v_salt, v_hash
      from ps_shops where email = lower(trim(p_username));
    return hash_pw(p_password, v_salt) = v_hash;